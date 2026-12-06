library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ascii_to_morse_rom is
Port (
    ascii_in : in std_logic_vector(7 downto 0);
    morse_str_out : out std_logic_vector(63 downto 0) -- 8 karakter * 8-bit
);
end ascii_to_morse_rom;

architecture Behavioral of ascii_to_morse_rom is
    -- ASCII untuk ' ' (Spasi), '.' (Titik), '-' (Garis)
    constant ASCII_SP : std_logic_vector(7 downto 0) := x"20";
    constant ASCII_DT : std_logic_vector(7 downto 0) := x"2E";
    constant ASCII_DS : std_logic_vector(7 downto 0) := x"2D";
    
    -- PERBAIKAN: Ini adalah sintaks yang benar untuk mengisi 64-bit
    constant ALL_SPACES : std_logic_vector(63 downto 0) := 
        ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP &
        ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;

begin
    -- Proses kombinasional untuk membaca ROM
    process(ascii_in)
    begin
        case ascii_in is
            -- A: .-
            when x"41" => morse_str_out <= ASCII_DT & ASCII_DS & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- B: -...
            when x"42" => morse_str_out <= ASCII_DS & ASCII_DT & ASCII_DT & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- C: -.-.
            when x"43" => morse_str_out <= ASCII_DS & ASCII_DT & ASCII_DS & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- D: -..
            when x"44" => morse_str_out <= ASCII_DS & ASCII_DT & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- E: .
            when x"45" => morse_str_out <= ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- F: ..-.
            when x"46" => morse_str_out <= ASCII_DT & ASCII_DT & ASCII_DS & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- G: --.
            when x"47" => morse_str_out <= ASCII_DS & ASCII_DS & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- H: ....
            when x"48" => morse_str_out <= ASCII_DT & ASCII_DT & ASCII_DT & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- I: ..
            when x"49" => morse_str_out <= ASCII_DT & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- J: .---
            when x"4A" => morse_str_out <= ASCII_DT & ASCII_DS & ASCII_DS & ASCII_DS & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- K: -.-
            when x"4B" => morse_str_out <= ASCII_DS & ASCII_DT & ASCII_DS & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- L: .-..
            when x"4C" => morse_str_out <= ASCII_DT & ASCII_DS & ASCII_DT & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- M: --
            when x"4D" => morse_str_out <= ASCII_DS & ASCII_DS & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- N: -.
            when x"4E" => morse_str_out <= ASCII_DS & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- O: ---
            when x"4F" => morse_str_out <= ASCII_DS & ASCII_DS & ASCII_DS & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- P: .--.
            when x"50" => morse_str_out <= ASCII_DT & ASCII_DS & ASCII_DS & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- Q: --.-
            when x"51" => morse_str_out <= ASCII_DS & ASCII_DS & ASCII_DT & ASCII_DS & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- R: .-.
            when x"52" => morse_str_out <= ASCII_DT & ASCII_DS & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- S: ...
            when x"53" => morse_str_out <= ASCII_DT & ASCII_DT & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- T: -
            when x"54" => morse_str_out <= ASCII_DS & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- U: ..-
            when x"55" => morse_str_out <= ASCII_DT & ASCII_DT & ASCII_DS & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- V: ...-
            when x"56" => morse_str_out <= ASCII_DT & ASCII_DT & ASCII_DT & ASCII_DS & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- W: .--
            when x"57" => morse_str_out <= ASCII_DT & ASCII_DS & ASCII_DS & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- X: -..-
            when x"58" => morse_str_out <= ASCII_DS & ASCII_DT & ASCII_DT & ASCII_DS & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- Y: -.--
            when x"59" => morse_str_out <= ASCII_DS & ASCII_DT & ASCII_DS & ASCII_DS & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            -- Z: --..
            when x"5A" => morse_str_out <= ASCII_DS & ASCII_DS & ASCII_DT & ASCII_DT & ASCII_SP & ASCII_SP & ASCII_SP & ASCII_SP;
            
            -- Default (Spasi)
            when others => morse_str_out <= ALL_SPACES;
        end case;
    end process;
end Behavioral;