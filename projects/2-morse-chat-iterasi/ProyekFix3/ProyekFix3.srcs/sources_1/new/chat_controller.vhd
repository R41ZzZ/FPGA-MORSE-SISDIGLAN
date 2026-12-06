library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- VERSI REFAKTOR:
-- 1. Menghapus line_buffer internal.
-- 2. Menambahkan port untuk mengontrol BRAM eksternal (chat_line_bram).
-- 3. Mengubah FSM untuk menangani penundaan baca BRAM (latency 1 siklus).

entity chat_controller is
    generic (
        BRAM_DEPTH : integer := 8192;
        BRAM_WIDTH : integer := 41;
        ADDR_WIDTH : integer := 13;
        -- Konstanta baru untuk alamat BRAM 64-entri
        LINE_BRAM_ADDR_WIDTH : integer := 6
    );
    Port (
        clk     : in  std_logic;
        reset   : in  std_logic;
        f2_pressed : in  std_logic;
        tab_pressed: in  std_logic;
        letter_done     : in  std_logic;
        word_space_done : in  std_logic;
        enter_done      : in  std_logic;
        morse_data_in   : in  std_logic_vector(31 downto 0);
        ascii_data_in   : in  std_logic_vector(7 downto 0);
        
        mode_sel : out std_logic;
        user_sel : out std_logic;
        
        -- Port ke Memori Utama (shared_memory)
        mem_w_en   : out std_logic;
        mem_w_addr : out std_logic_vector(ADDR_WIDTH-1 downto 0);
        mem_w_data : out std_logic_vector(BRAM_WIDTH-1 downto 0);
        
        -- Port BARU ke BRAM Line Buffer (chat_line_bram)
        chat_line_w_en     : out std_logic;
        chat_line_w_addr   : out std_logic_vector(LINE_BRAM_ADDR_WIDTH-1 downto 0);
        chat_line_w_data_in: out std_logic_vector(BRAM_WIDTH-1 downto 0);
        chat_line_r_addr   : out std_logic_vector(LINE_BRAM_ADDR_WIDTH-1 downto 0);
        chat_line_data_out : in  std_logic_vector(BRAM_WIDTH-1 downto 0)
    );
end chat_controller;

architecture Behavioral of chat_controller is

    constant LINE_BUFFER_SIZE : integer := 64; -- (dari 2^6)
    
    signal line_buffer_ptr : integer range 0 to LINE_BUFFER_SIZE := 0; 
    signal mode_state, user_sel_internal : std_logic := '0';
    signal bram_write_ptr : integer range 0 to BRAM_DEPTH-1 := 0;
    
    -- FSM Diperbarui dengan state baru untuk penundaan BRAM
    type state_t is (
        STATE_BUFFERING, 
        S_WAIT_ASCII, 
        S_WAIT_ASCII_BEFORE_ENTER, 
        S_SUBMIT_READ_ADDR,  -- State BARU: Mengirim alamat baca ke BRAM
        S_SUBMIT_WRITE_MEM   -- State BARU: Menerima data & menulis ke Memori Utama
    );
    signal state : state_t := STATE_BUFFERING;
    
    signal submit_counter : integer range 0 to LINE_BUFFER_SIZE := 0;
    
    -- Sinyal internal (sekarang ke port)
    signal internal_mem_w_en   : std_logic;
    signal internal_mem_w_addr : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal internal_mem_w_data : std_logic_vector(BRAM_WIDTH-1 downto 0);
    
    signal internal_line_w_en   : std_logic;
    signal internal_line_w_addr : std_logic_vector(LINE_BRAM_ADDR_WIDTH-1 downto 0);
    signal internal_line_w_data : std_logic_vector(BRAM_WIDTH-1 downto 0);
    signal internal_line_r_addr : std_logic_vector(LINE_BRAM_ADDR_WIDTH-1 downto 0);
    
    signal temp_morse_data : std_logic_vector(31 downto 0);
    
    constant ASCII_EOL : std_logic_vector(7 downto 0) := x"0A";
    constant MORSE_NULL: std_logic_vector(31 downto 0) := (others => '0');

begin

    process (clk, reset)
    begin
        if reset = '1' then
            mode_state <= '0';
            user_sel_internal <= '0';
            line_buffer_ptr <= 0;
            state <= STATE_BUFFERING;
            submit_counter <= 0;
            internal_mem_w_en <= '0';
            bram_write_ptr <= 0;
            temp_morse_data <= (others => '0');
            
            internal_line_w_en <= '0';
            internal_line_w_addr <= (others => '0');
            internal_line_w_data <= (others => '0');
            internal_line_r_addr <= (others => '0');
            
        elsif rising_edge(clk) then
        
            -- Default: jangan menulis ke memori manapun
            internal_mem_w_en <= '0';
            internal_line_w_en <= '0';
            
            -- Selalu siapkan alamat baca (tidak masalah, BRAM baca di-register)
            internal_line_r_addr <= std_logic_vector(to_unsigned(submit_counter, LINE_BRAM_ADDR_WIDTH));
            
            if f2_pressed = '1' then
                mode_state <= not mode_state;
            end if;
            if tab_pressed = '1' then
                user_sel_internal <= not user_sel_internal;
            end if;
            
            case state is
            
                when STATE_BUFFERING =>
                    if letter_done = '1' and line_buffer_ptr < LINE_BUFFER_SIZE then
                        temp_morse_data <= morse_data_in;
                        state <= S_WAIT_ASCII;
                    
                    elsif word_space_done = '1' and line_buffer_ptr < LINE_BUFFER_SIZE then
                        -- Tulis (Spasi) ke chat_line_bram
                        internal_line_w_en <= '1';
                        internal_line_w_addr <= std_logic_vector(to_unsigned(line_buffer_ptr, LINE_BRAM_ADDR_WIDTH));
                        internal_line_w_data <= user_sel_internal & (31 downto 0 => '0') & x"20";
                        line_buffer_ptr <= line_buffer_ptr + 1;
                    
                    elsif enter_done = '1' then
                        if morse_data_in /= MORSE_NULL then
                            temp_morse_data <= morse_data_in;
                            state <= S_WAIT_ASCII_BEFORE_ENTER;
                        else
                            if line_buffer_ptr < LINE_BUFFER_SIZE then
                                -- Tulis (EOL) ke chat_line_bram
                                internal_line_w_en <= '1';
                                internal_line_w_addr <= std_logic_vector(to_unsigned(line_buffer_ptr, LINE_BRAM_ADDR_WIDTH));
                                internal_line_w_data <= user_sel_internal & (31 downto 0 => '0') & ASCII_EOL;
                                line_buffer_ptr <= line_buffer_ptr + 1;
                            end if;
                            state <= S_SUBMIT_READ_ADDR; -- Mulai proses submit
                            submit_counter <= 0; 
                        end if;
                    end if;
                
                when S_WAIT_ASCII =>
                    -- Tulis (Karakter) ke chat_line_bram
                    internal_line_w_en <= '1';
                    internal_line_w_addr <= std_logic_vector(to_unsigned(line_buffer_ptr, LINE_BRAM_ADDR_WIDTH));
                    internal_line_w_data <= user_sel_internal & temp_morse_data & ascii_data_in;
                    line_buffer_ptr <= line_buffer_ptr + 1;
                    state <= STATE_BUFFERING; 
                
                when S_WAIT_ASCII_BEFORE_ENTER =>
                    -- Tulis (Karakter terakhir) ke chat_line_bram
                    internal_line_w_en <= '1';
                    internal_line_w_addr <= std_logic_vector(to_unsigned(line_buffer_ptr, LINE_BRAM_ADDR_WIDTH));
                    internal_line_w_data <= user_sel_internal & temp_morse_data & ascii_data_in;
                    line_buffer_ptr <= line_buffer_ptr + 1;
                    
                    if line_buffer_ptr + 1 < LINE_BUFFER_SIZE then
                        -- Tulis (EOL) ke chat_line_bram
                        internal_line_w_en <= '1';
                        internal_line_w_addr <= std_logic_vector(to_unsigned(line_buffer_ptr + 1, LINE_BRAM_ADDR_WIDTH));
                        internal_line_w_data <= user_sel_internal & (31 downto 0 => '0') & ASCII_EOL;
                        line_buffer_ptr <= line_buffer_ptr + 2;
                    else
                        line_buffer_ptr <= line_buffer_ptr + 1;
                    end if;
                    
                    state <= S_SUBMIT_READ_ADDR; -- Mulai proses submit
                    submit_counter <= 0; 
                
                -- LOGIKA SUBMIT BARU (2-State)
                when S_SUBMIT_READ_ADDR =>
                    -- Pada siklus ini, kita mengatur 'internal_line_r_addr'.
                    -- (Ini sudah dilakukan di logika default di atas)
                    -- Data akan siap di siklus berikutnya.
                    state <= S_SUBMIT_WRITE_MEM;
                
                when S_SUBMIT_WRITE_MEM =>
                    -- Data dari BRAM (chat_line_data_out) sudah siap SEKARANG
                    if submit_counter < line_buffer_ptr then
                        -- Tulis data dari BRAM ke Memori Utama
                        internal_mem_w_en <= '1';
                        internal_mem_w_addr <= std_logic_vector(to_unsigned(bram_write_ptr, ADDR_WIDTH));
                        internal_mem_w_data <= chat_line_data_out; -- Gunakan data dari input BRAM
                        
                        submit_counter <= submit_counter + 1;
                        bram_write_ptr <= (bram_write_ptr + 1) mod BRAM_DEPTH;
                        state <= S_SUBMIT_READ_ADDR; -- Kembali untuk membaca alamat berikutnya
                        
                    else
                        -- Selesai submit
                        state <= STATE_BUFFERING; 
                        line_buffer_ptr <= 0;   
                    end if;
            
            end case;
        end if;
    end process;

    -- Hubungkan sinyal internal ke port output
    mem_w_en   <= internal_mem_w_en;
    mem_w_addr <= internal_mem_w_addr;
    mem_w_data <= internal_mem_w_data;
    
    chat_line_w_en      <= internal_line_w_en;
    chat_line_w_addr    <= internal_line_w_addr;
    chat_line_w_data_in <= internal_line_w_data;
    chat_line_r_addr    <= internal_line_r_addr;
    
    mode_sel <= mode_state;
    user_sel <= user_sel_internal;

end Behavioral;