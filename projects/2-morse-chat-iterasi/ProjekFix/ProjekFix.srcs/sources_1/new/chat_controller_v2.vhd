library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity chat_controller is
    generic (
        BRAM_DEPTH  : integer := 8192;
        BRAM_WIDTH  : integer := 41;
        ADDR_WIDTH  : integer := 13
    );
    Port (
        clk        : in  std_logic;
        reset      : in  std_logic;

        f2_pressed : in  std_logic;
        tab_pressed: in  std_logic;

        letter_done     : in  std_logic;
        word_space_done : in  std_logic;
        enter_done      : in  std_logic;

        morse_data_in : in  std_logic_vector(31 downto 0);
        ascii_data_in : in  std_logic_vector(7 downto 0);

        mode_sel : out std_logic;
        user_sel : out std_logic;

        mem_w_en   : out std_logic;
        mem_w_addr : out std_logic_vector(ADDR_WIDTH-1 downto 0);
        mem_w_data : out std_logic_vector(BRAM_WIDTH-1 downto 0)
    );
end chat_controller;


architecture Behavioral of chat_controller is

    ----------------------------------------------------------------------
    -- CONSTANTS
    ----------------------------------------------------------------------
    constant MAX_LINE_CHAR : integer := 80;
    constant ASCII_EOL     : std_logic_vector(7 downto 0) := x"0A";
    constant ASCII_SPACE   : std_logic_vector(7 downto 0) := x"20";

    ----------------------------------------------------------------------
    -- INTERNAL STATE
    ----------------------------------------------------------------------
    signal mode_state : std_logic := '0';   -- 0=chat mode, 1=morse mode
    signal user_state : std_logic := '0';   -- 0=user A, 1=user B

    ----------------------------------------------------------------------
    -- LINE BUFFER 80 CHAR TEMP
    ----------------------------------------------------------------------
    type line_buf_t is array (0 to MAX_LINE_CHAR-1)
            of std_logic_vector(BRAM_WIDTH-1 downto 0);
    signal line_buf : line_buf_t;

    signal buf_ptr : integer range 0 to MAX_LINE_CHAR := 0;

    ----------------------------------------------------------------------
    -- BRAM WRITE POINTER
    ----------------------------------------------------------------------
    signal bram_ptr : integer range 0 to BRAM_DEPTH-1 := 0;

    ----------------------------------------------------------------------
    -- FIXED STATE MACHINE (only 2 valid states)
    ----------------------------------------------------------------------
    type st_t is (S_IDLE, S_FLUSH);
    signal state : st_t := S_IDLE;

    signal submit_count : integer range 0 to MAX_LINE_CHAR := 0;

    ----------------------------------------------------------------------
    -- OUTPUT REG
    ----------------------------------------------------------------------
    signal w_en_r   : std_logic := '0';
    signal w_addr_r : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal w_data_r : std_logic_vector(BRAM_WIDTH-1 downto 0);

begin

    ----------------------------------------------------------------------
    -- MAIN PROCESS
    ----------------------------------------------------------------------
    process(clk, reset)
    begin
        if reset = '1' then
            mode_state <= '0';
            user_state <= '0';

            buf_ptr    <= 0;
            submit_count <= 0;

            bram_ptr   <= 0;

            w_en_r   <= '0';

            state <= S_IDLE;

        elsif rising_edge(clk) then

            -- default
            w_en_r <= '0';

            ------------------------------------------------------------------
            -- Handle button events
            ------------------------------------------------------------------
            if f2_pressed = '1' then
                mode_state <= not mode_state;
            end if;

            if tab_pressed = '1' then
                user_state <= not user_state;
            end if;

            ------------------------------------------------------------------
            -- FSM
            ------------------------------------------------------------------
            case state is

                --------------------------------------------------------------
                when S_IDLE =>
                --------------------------------------------------------------
                    -- A letter finished: push (user, morse, ascii)
                    if letter_done = '1' then
                        if buf_ptr < MAX_LINE_CHAR then
                            line_buf(buf_ptr) <= user_state & morse_data_in & ascii_data_in;
                            buf_ptr <= buf_ptr + 1;
                        end if;

                    -- a word-space (double space)
                    elsif word_space_done = '1' then
                        if buf_ptr < MAX_LINE_CHAR then
                            line_buf(buf_ptr) <= user_state & (31 downto 0 => '0') & ASCII_SPACE;
                            buf_ptr <= buf_ptr + 1;
                        end if;

                    -- Enter → finalize line & flush to BRAM
                    elsif enter_done = '1' then
                        -- append EOL
                        if buf_ptr < MAX_LINE_CHAR then
                            line_buf(buf_ptr) <= user_state & (31 downto 0 => '0') & ASCII_EOL;
                            buf_ptr <= buf_ptr + 1;
                        end if;

                        submit_count <= 0;
                        state <= S_FLUSH;
                    end if;


                --------------------------------------------------------------
                when S_FLUSH =>
                --------------------------------------------------------------
                    if submit_count < buf_ptr then

                        w_en_r <= '1';
                        w_addr_r <= std_logic_vector(to_unsigned(bram_ptr, ADDR_WIDTH));
                        w_data_r <= line_buf(submit_count);

                        bram_ptr <= (bram_ptr + 1) mod BRAM_DEPTH;

                        submit_count <= submit_count + 1;

                    else
                        -- clear buffer
                        buf_ptr <= 0;
                        state <= S_IDLE;
                    end if;

            end case;

        end if;
    end process;


    ----------------------------------------------------------------------
    -- OUTPUT MAPPING
    ----------------------------------------------------------------------
    mem_w_en   <= w_en_r;
    mem_w_addr <= w_addr_r;
    mem_w_data <= w_data_r;

    mode_sel <= mode_state;
    user_sel <= user_state;

end Behavioral;