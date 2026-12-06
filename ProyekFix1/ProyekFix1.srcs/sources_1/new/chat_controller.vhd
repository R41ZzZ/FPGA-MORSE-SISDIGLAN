library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- PERBAIKAN FINAL (V-FIX):
-- 1. Memperbaiki bug sintaks VHDL-1993 "/= (others => '0')"
-- 2. Menambahkan state 'S_WAIT_ASCII' untuk bug "stale data"
-- 3. Menambahkan state 'S_WAIT_ASCII_BEFORE_ENTER' untuk bug prioritas Enter

entity chat_controller is
    generic (
        BRAM_DEPTH  : integer := 8192;
        BRAM_WIDTH  : integer := 41;
        ADDR_WIDTH  : integer := 13
    );
    Port (
        clk        : in  std_logic;
        reset      : in  std_logic;
        f2_pressed  : in  std_logic;
        tab_pressed : in  std_logic;
        letter_done     : in  std_logic;
        word_space_done : in  std_logic;
        enter_done      : in  std_logic;
        morse_data_in   : in  std_logic_vector(31 downto 0);
        ascii_data_in   : in  std_logic_vector(7 downto 0);
        mode_sel : out std_logic;
        user_sel : out std_logic;
        mem_w_en   : out std_logic;
        mem_w_addr : out std_logic_vector(ADDR_WIDTH-1 downto 0);
        mem_w_data : out std_logic_vector(BRAM_WIDTH-1 downto 0)
    );
end chat_controller;

architecture Behavioral of chat_controller is

    constant LINE_BUFFER_SIZE : integer := 80;
    
    type line_buffer_type is array (0 to LINE_BUFFER_SIZE-1) of std_logic_vector(BRAM_WIDTH-1 downto 0);
    signal line_buffer : line_buffer_type;
    
    signal line_buffer_ptr : integer range 0 to LINE_BUFFER_SIZE := 0; 
    
    signal mode_state, user_sel_internal : std_logic := '0';
    
    signal bram_write_ptr : integer range 0 to BRAM_DEPTH-1 := 0;
    
    type state_t is (STATE_BUFFERING, S_WAIT_ASCII, S_WAIT_ASCII_BEFORE_ENTER, STATE_SUBMITTING);
    signal state : state_t := STATE_BUFFERING;
    
    signal submit_counter : integer range 0 to LINE_BUFFER_SIZE := 0;
    
    signal internal_mem_w_en   : std_logic;
    signal internal_mem_w_addr : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal internal_mem_w_data : std_logic_vector(BRAM_WIDTH-1 downto 0);
    
    signal temp_morse_data : std_logic_vector(31 downto 0);
    
    constant ASCII_EOL : std_logic_vector(7 downto 0) := x"0A";
    
    -- === PERBAIKAN BUG SINTAKS VHDL-1993 ===
    constant MORSE_NULL : std_logic_vector(31 downto 0) := (others => '0');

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
            
        elsif rising_edge(clk) then
        
            internal_mem_w_en <= '0';
            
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
                        line_buffer(line_buffer_ptr) <= user_sel_internal & (31 downto 0 => '0') & x"20";
                        line_buffer_ptr <= line_buffer_ptr + 1;
                    
                    elsif enter_done = '1' then
                        -- === PERBAIKAN BUG PRIORITAS & SINTAKS ===
                        if morse_data_in /= MORSE_NULL then
                            temp_morse_data <= morse_data_in;
                            state <= S_WAIT_ASCII_BEFORE_ENTER;
                        else
                            if line_buffer_ptr < LINE_BUFFER_SIZE then
                               line_buffer(line_buffer_ptr) <= user_sel_internal & (31 downto 0 => '0') & ASCII_EOL;
                               line_buffer_ptr <= line_buffer_ptr + 1;
                            end if;
                            state <= STATE_SUBMITTING;
                            submit_counter <= 0; 
                        end if;
                        -- === AKHIR PERBAIKAN ===
                    end if;
                
                when S_WAIT_ASCII =>
                    line_buffer(line_buffer_ptr) <= user_sel_internal & temp_morse_data & ascii_data_in;
                    line_buffer_ptr <= line_buffer_ptr + 1;
                    state <= STATE_BUFFERING; 
                
                when S_WAIT_ASCII_BEFORE_ENTER =>
                    line_buffer(line_buffer_ptr) <= user_sel_internal & temp_morse_data & ascii_data_in;
                    line_buffer_ptr <= line_buffer_ptr + 1;
                    
                    if line_buffer_ptr + 1 < LINE_BUFFER_SIZE then
                       line_buffer(line_buffer_ptr + 1) <= user_sel_internal & (31 downto 0 => '0') & ASCII_EOL;
                       line_buffer_ptr <= line_buffer_ptr + 2;
                    else
                       line_buffer_ptr <= line_buffer_ptr + 1;
                    end if;
                    
                    state <= STATE_SUBMITTING;
                    submit_counter <= 0; 
                
                when STATE_SUBMITTING =>
                    if submit_counter < line_buffer_ptr then
                        internal_mem_w_en <= '1';
                        internal_mem_w_addr <= std_logic_vector(to_unsigned(bram_write_ptr, ADDR_WIDTH));
                        internal_mem_w_data <= line_buffer(submit_counter);
                        
                        submit_counter <= submit_counter + 1;
                        bram_write_ptr <= (bram_write_ptr + 1) mod BRAM_DEPTH;
                        
                    else
                        state <= STATE_BUFFERING; 
                        line_buffer_ptr <= 0;     
                    end if;
            
            end case;
        end if;
    end process;

    mem_w_en <= internal_mem_w_en;
    mem_w_addr <= internal_mem_w_addr;
    mem_w_data <= internal_mem_w_data;
    
    mode_sel <= mode_state;
    user_sel <= user_sel_internal;

end Behavioral;