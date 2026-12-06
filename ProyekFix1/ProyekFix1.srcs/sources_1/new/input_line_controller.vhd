library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah Kontroler BARU (untuk Opsi 2)
-- Kontroler ini HANYA mengurus BRAM kotak input (input_line_bram).
-- Ia independen dari chat_controller utama.

entity input_line_controller is
    generic (
        BRAM_DEPTH : integer := 80; -- Harus sama dengan input_line_bram
        ADDR_WIDTH : integer := 7   -- Harus sama dengan input_line_bram
    );
    Port (
        clk        : in  std_logic;
        reset      : in  std_logic;
        
        -- Input dari ps2_keyboard
        new_char_in : in  std_logic;
        ascii_in    : in  std_logic_vector(7 downto 0);
        
        -- Input dari morse_parser (untuk tahu kapan harus clear)
        enter_done  : in  std_logic;
        
        -- Output ke input_line_bram (Port A)
        mem_w_en   : out std_logic;
        mem_w_addr : out std_logic_vector (ADDR_WIDTH-1 downto 0);
        mem_w_data : out std_logic_vector(7 downto 0)
    );
end input_line_controller;

architecture Behavioral of input_line_controller is
    -- ASCII yang kita pedulikan
    constant ASCII_BACKSPACE : std_logic_vector(7 downto 0) := x"08";
    constant ASCII_ENTER     : std_logic_vector(7 downto 0) := x"0D";
    constant ASCII_NULL      : std_logic_vector(7 downto 0) := x"00";

    -- Pointer untuk posisi kursor di 80 karakter
    signal char_ptr : integer range 0 to BRAM_DEPTH := 0;
    
    -- State machine untuk mengosongkan buffer
    type state_t is (IDLE, CLEARING);
    signal state : state_t := IDLE;
    signal clear_counter : integer range 0 to BRAM_DEPTH := 0;
    
    -- Sinyal internal
    signal internal_w_en   : std_logic := '0';
    signal internal_w_addr : std_logic_vector(ADDR_WIDTH-1 downto 0) := (others => '0');
    signal internal_w_data : std_logic_vector(7 downto 0) := (others => '0');

begin

    process(clk, reset)
    begin
        if reset = '1' then
            char_ptr <= 0;
            clear_counter <= 0;
            state <= IDLE;
            internal_w_en <= '0';
        
        elsif rising_edge(clk) then
            -- Default, jangan menulis
            internal_w_en <= '0';
            
            case state is
                
                when IDLE =>
                    if enter_done = '1' then
                        -- Sinyal 'Enter' diterima dari parser! Mulai hapus buffer.
                        state <= CLEARING;
                        clear_counter <= 0;
                        char_ptr <= 0; -- Reset kursor
                        
                    elsif new_char_in = '1' then
                        -- Ada tombol baru ditekan
                        if ascii_in = ASCII_BACKSPACE then
                            if char_ptr > 0 then
                                -- Mundur satu langkah
                                char_ptr <= char_ptr - 1;
                                -- Tulis NULL (kosong) di posisi kursor SEKARANG
                                internal_w_en <= '1';
                                internal_w_addr <= std_logic_vector(to_unsigned(char_ptr - 1, ADDR_WIDTH));
                                internal_w_data <= ASCII_NULL;
                            end if;
                            
                        elsif ascii_in /= ASCII_ENTER and char_ptr < BRAM_DEPTH then
                            -- Karakter valid (bukan Enter) dan buffer tidak penuh
                            -- Tulis karakter ke buffer
                            internal_w_en <= '1';
                            internal_w_addr <= std_logic_vector(to_unsigned(char_ptr, ADDR_WIDTH));
                            internal_w_data <= ascii_in;
                            -- Majukan kursor
                            char_ptr <= char_ptr + 1;
                        end if;
                    end if;
                
                when CLEARING =>
                    -- State ini mengosongkan BRAM (menulis 80x NULL)
                    internal_w_en <= '1';
                    internal_w_addr <= std_logic_vector(to_unsigned(clear_counter, ADDR_WIDTH));
                    internal_w_data <= ASCII_NULL;
                    
                    if clear_counter = BRAM_DEPTH - 1 then
                        state <= IDLE; -- Selesai menghapus
                    else
                        clear_counter <= clear_counter + 1;
                    end if;
                    
            end case;
        end if;
    end process;
    
    -- Hubungkan sinyal internal ke output
    mem_w_en   <= internal_w_en;
    mem_w_addr <= internal_w_addr;
    mem_w_data <= internal_w_data;

end Behavioral;