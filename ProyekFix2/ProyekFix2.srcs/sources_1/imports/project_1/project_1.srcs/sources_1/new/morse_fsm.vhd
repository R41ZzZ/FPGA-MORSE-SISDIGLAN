library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity morse_fsm is
    port(
        clk          : in  std_logic;
        resetn       : in  std_logic;

        in_ascii     : in  std_logic_vector(7 downto 0); -- from scan_to_ascii
        in_valid     : in  std_logic;

        -- outputs
        out_char       : out std_logic_vector(7 downto 0);  -- encoded Morse index (to morse_table)
        out_char_valid : out std_logic;

        user_toggle    : out std_logic;   -- TAB → ganti user
        mode_toggle    : out std_logic    -- F2 → ganti mode tampilan
    );
end entity;


architecture behavioral of morse_fsm is

    -- register internal
    signal current_pattern : std_logic_vector(7 downto 0) := (others => '0');
    signal current_len     : integer range 0 to 7 := 0;

    signal ascii_reg       : std_logic_vector(7 downto 0) := (others => '0');
    signal valid_reg       : std_logic := '0';

begin

    --------------------------------------------------------------------
    -- Output assignment
    --------------------------------------------------------------------
    out_char       <= ascii_reg;
    out_char_valid <= valid_reg;

    --------------------------------------------------------------------
    -- FSM Process
    --------------------------------------------------------------------
    process(clk)
        variable key_enc : std_logic_vector(7 downto 0);  -- deklarasi variable BENAR
    begin
        if rising_edge(clk) then

            -- default outputs
            valid_reg   <= '0';
            user_toggle <= '0';
            mode_toggle <= '0';

            ----------------------------------------------------------------
            -- RESET
            ----------------------------------------------------------------
            if resetn = '0' then
                current_pattern <= (others => '0');
                current_len     <= 0;
                ascii_reg       <= (others => '0');
                valid_reg       <= '0';
            
            ----------------------------------------------------------------
            -- MAIN FSM
            ----------------------------------------------------------------
            elsif in_valid = '1' then

                case in_ascii is

                    ----------------------------------------------------------------
                    -- DOT (.)
                    ----------------------------------------------------------------
                    when x"2E" =>     -- '.' = ASCII 0x2E
                        if current_len < 7 then
                            current_pattern(current_len) <= '0';  -- DOT = 0
                            current_len <= current_len + 1;
                        end if;

                    ----------------------------------------------------------------
                    -- DASH (-)
                    ----------------------------------------------------------------
                    when x"2D" =>    -- '-' = ASCII 0x2D
                        if current_len < 7 then
                            current_pattern(current_len) <= '1';  -- DASH = 1
                            current_len <= current_len + 1;
                        end if;

                    ---------------------------------------------------------------
                    -- SPACE → Jeda antar simbol (tidak mereset huruf)
                    ----------------------------------------------------------------
                    when x"20" =>    -- space
                        null;

                    ----------------------------------------------------------------
                    -- ENTER → Submit kode Morse
                    ----------------------------------------------------------------
                    when x"0D" =>    -- ENTER (CR)
                        
                        -- Buat encoding untuk morse_table:
                        -- [7:5] = length (3 bit)
                        -- [4:0] = pattern bit
                        key_enc := std_logic_vector(to_unsigned(current_len, 3)) &
                                   current_pattern(4 downto 0);

                        ascii_reg <= key_enc;
                        valid_reg <= '1';

                        -- reset buffer Morse
                        current_len     <= 0;
                        current_pattern <= (others => '0');

                    ----------------------------------------------------------------
                    -- TAB → Ganti user A/B
                    ----------------------------------------------------------------
                    when x"09" =>    -- ASCII TAB
                        user_toggle <= '1';

                    ----------------------------------------------------------------
                    -- F2 → Toggle mode (Morse/Alphabet)
                    ----------------------------------------------------------------
                    when x"F2" =>    -- custom code untuk F2
                        mode_toggle <= '1';

                    ----------------------------------------------------------------
                    -- DEFAULT
                    ----------------------------------------------------------------
                    when others =>
                        null;

                end case;

            end if;
        end if;
    end process;

end architecture;

