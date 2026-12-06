library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity morse_to_ascii is
    Port (
        clk       : in  std_logic;
        morse_in  : in  std_logic_vector(31 downto 0);
        ascii_out : out std_logic_vector(7 downto 0)
    );
end morse_to_ascii;


architecture Behavioral of morse_to_ascii is

    ----------------------------------------------------------------------
    -- REGISTER OUTPUT
    ----------------------------------------------------------------------
    signal reg_ascii : std_logic_vector(7 downto 0) := x"00";

begin

    ----------------------------------------------------------------------
    -- MAIN LOOKUP PROCESS (1 clock delay)
    ----------------------------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then

            -- Default (invalid / not matching)
            reg_ascii <= x"00";

            ------------------------------------------------------------------
            -- MORSE PATTERN MATCHING
            -- (DOT = 01, DASH = 10), packed from LSB upward
            ------------------------------------------------------------------
            case morse_in is

                -- A: .- = 01 10  = 0x00000009
                when x"00000009" => reg_ascii <= x"41";  -- A

                -- B: -... = 10 01 01 01 = 0x56
                when x"00000056" => reg_ascii <= x"42";  -- B

                -- C: -.-. = 10 01 10 01 = 0x66
                when x"00000066" => reg_ascii <= x"43";  -- C

                -- D: -.. = 10 01 01 = 0x16
                when x"00000016" => reg_ascii <= x"44";  -- D

                -- E: . = 01 = 0x01
                when x"00000001" => reg_ascii <= x"45";  -- E

                -- F: ..-. = 01 01 10 01 = 0x65
                when x"00000065" => reg_ascii <= x"46";  -- F

                -- G: --. = 10 10 01 = 0x1A
                when x"0000001A" => reg_ascii <= x"47";  -- G

                -- H: .... = 01 01 01 01 = 0x55
                when x"00000055" => reg_ascii <= x"48";  -- H

                -- I: .. = 01 01 = 0x05
                when x"00000005" => reg_ascii <= x"49";  -- I

                -- J: .--- = 01 10 10 10 = 0xA9
                when x"000000A9" => reg_ascii <= x"4A";  -- J

                -- K: -.- = 10 01 10 = 0x26
                when x"00000026" => reg_ascii <= x"4B";  -- K

                -- L: .-.. = 01 10 01 01 = 0x59
                when x"00000059" => reg_ascii <= x"4C";  -- L

                -- M: -- = 10 10 = 0x0A
                when x"0000000A" => reg_ascii <= x"4D";  -- M

                -- N: -. = 10 01 = 0x06
                when x"00000006" => reg_ascii <= x"4E";  -- N

                -- O: --- = 10 10 10 = 0x2A
                when x"0000002A" => reg_ascii <= x"4F";  -- O

                -- P: .--. = 01 10 10 01 = 0x69
                when x"00000069" => reg_ascii <= x"50";  -- P

                -- Q: --.- = 10 10 01 10 = 0x9A
                when x"0000009A" => reg_ascii <= x"51";  -- Q

                -- R: .-. = 01 10 01 = 0x19
                when x"00000019" => reg_ascii <= x"52";  -- R

                -- S: ... = 01 01 01 = 0x15
                when x"00000015" => reg_ascii <= x"53";  -- S

                -- T: - = 10 = 0x02
                when x"00000002" => reg_ascii <= x"54";  -- T

                -- U: ..- = 01 01 10 = 0x25
                when x"00000025" => reg_ascii <= x"55";  -- U

                -- V: ...- = 01 01 01 10 = 0x95
                when x"00000095" => reg_ascii <= x"56";  -- V

                -- W: .-- = 01 10 10 = 0x29
                when x"00000029" => reg_ascii <= x"57";  -- W

                -- X: -..- = 10 01 01 10 = 0x96
                when x"00000096" => reg_ascii <= x"58";  -- X

                -- Y: -.-- = 10 01 10 10 = 0xA6
                when x"000000A6" => reg_ascii <= x"59";  -- Y

                -- Z: --.. = 10 10 01 01 = 0x5A
                when x"0000005A" => reg_ascii <= x"5A";  -- Z

                ------------------------------------------------------------------
                -- default → invalid
                ------------------------------------------------------------------
                when others =>
                    reg_ascii <= x"00";

            end case;

        end if;
    end process;

    ascii_out <= reg_ascii;

end Behavioral;