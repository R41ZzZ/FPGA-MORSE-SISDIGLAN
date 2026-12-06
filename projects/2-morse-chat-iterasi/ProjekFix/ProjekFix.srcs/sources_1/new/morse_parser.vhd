library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity morse_parser is
    Port (
        clk         : in  std_logic;
        reset       : in  std_logic;

        ascii_in    : in  std_logic_vector(7 downto 0);
        new_char_in : in  std_logic;

        morse_out       : out std_logic_vector(31 downto 0);
        letter_done     : out std_logic;
        word_space_done : out std_logic;
        enter_done      : out std_logic
    );
end morse_parser;


architecture Behavioral of morse_parser is

    ----------------------------------------------------------------------
    -- Morse buffer internal
    -- Dot  = 01
    -- Dash = 10
    ----------------------------------------------------------------------
    signal buffer_morse : std_logic_vector(31 downto 0) := (others => '0');
    signal buffer_ptr   : integer range 0 to 31 := 0;

    ----------------------------------------------------------------------
    -- Output registers (pulse)
    ----------------------------------------------------------------------
    signal pulse_letter_done : std_logic := '0';
    signal pulse_word_done   : std_logic := '0';
    signal pulse_enter_done  : std_logic := '0';

    ----------------------------------------------------------------------
    -- 1x space / 2x space detection
    ----------------------------------------------------------------------
    signal last_was_space : std_logic := '0';

    ----------------------------------------------------------------------
    -- ASCII constants
    ----------------------------------------------------------------------
    constant ASCII_DOT   : std_logic_vector(7 downto 0) := x"2E"; -- .
    constant ASCII_DASH  : std_logic_vector(7 downto 0) := x"2D"; -- -
    constant ASCII_SPACE : std_logic_vector(7 downto 0) := x"20"; -- space
    constant ASCII_ENTER : std_logic_vector(7 downto 0) := x"0D"; -- enter

    ----------------------------------------------------------------------
    -- Output buffer (registered)
    ----------------------------------------------------------------------
    signal morse_reg_out : std_logic_vector(31 downto 0) := (others => '0');

begin

    ----------------------------------------------------------------------
    -- MAIN LOGIC
    ----------------------------------------------------------------------
    process(clk, reset)
    begin
        if reset = '1' then
            buffer_morse    <= (others => '0');
            buffer_ptr      <= 0;

            pulse_letter_done <= '0';
            pulse_word_done   <= '0';
            pulse_enter_done  <= '0';

            morse_reg_out   <= (others => '0');
            last_was_space  <= '0';

        elsif rising_edge(clk) then

            -- Clear pulses
            pulse_letter_done <= '0';
            pulse_word_done   <= '0';
            pulse_enter_done  <= '0';

            --------------------------------------------------------------
            -- Only react to new characters
            --------------------------------------------------------------
            if new_char_in = '1' then

                ----------------------------------------------------------
                -- DOT "."
                ----------------------------------------------------------
                if ascii_in = ASCII_DOT then
                    if buffer_ptr <= 29 then
                        buffer_morse(buffer_ptr+1 downto buffer_ptr) <= "01";
                        buffer_ptr <= buffer_ptr + 2;
                    end if;
                    last_was_space <= '0';

                ----------------------------------------------------------
                -- DASH "-"
                ----------------------------------------------------------
                elsif ascii_in = ASCII_DASH then
                    if buffer_ptr <= 29 then
                        buffer_morse(buffer_ptr+1 downto buffer_ptr) <= "10";
                        buffer_ptr <= buffer_ptr + 2;
                    end if;
                    last_was_space <= '0';

                ----------------------------------------------------------
                -- SPACE (1x = letter, 2x = word)
                ----------------------------------------------------------
                elsif ascii_in = ASCII_SPACE then

                    if last_was_space = '1' then
                        --------------------------------------------------
                        -- DOUBLE SPACE: word separator
                        --------------------------------------------------
                        pulse_word_done <= '1';
                        last_was_space  <= '0';     -- reset flag

                    else
                        --------------------------------------------------
                        -- SINGLE SPACE: letter done
                        --------------------------------------------------
                        pulse_letter_done <= '1';
                        morse_reg_out     <= buffer_morse;

                        buffer_morse <= (others => '0');
                        buffer_ptr   <= 0;

                        last_was_space <= '1';
                    end if;

                ----------------------------------------------------------
                -- ENTER: push last letter + push enter
                ----------------------------------------------------------
                elsif ascii_in = ASCII_ENTER then

                    if buffer_ptr > 0 then
                        pulse_letter_done <= '1';
                        morse_reg_out     <= buffer_morse;
                    end if;

                    pulse_enter_done <= '1';

                    buffer_morse <= (others => '0');
                    buffer_ptr   <= 0;

                    last_was_space <= '0';

                ----------------------------------------------------------
                -- OTHER KEYS (ignore)
                ----------------------------------------------------------
                else
                    last_was_space <= '0';
                end if;

            end if; -- new_char_in

        end if;
    end process;


    ----------------------------------------------------------------------
    -- Connect outputs
    ----------------------------------------------------------------------
    morse_out       <= morse_reg_out;
    letter_done     <= pulse_letter_done;
    word_space_done <= pulse_word_done;
    enter_done      <= pulse_enter_done;

end Behavioral;