library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah FILE BARU (Kamus Balik)
-- Mengubah 1 karakter ASCII (misal: 'A') menjadi string 8-karakter
-- yang mewakili kode Morse-nya (misal: ".-      ")
-- Panjang maksimum morse adalah 8 (contoh: '...--... ' untuk $ )

entity ascii_to_morse_rom is
    Port ( 
        ascii_in  : in  std_logic_vector(7 downto 0);
        -- Output adalah string 8 karakter (8 char * 8 bit/char = 64 bit)
        morse_str_out : out std_logic_vector(63 downto 0)
    );
end ascii_to_morse_rom;

architecture Behavioral of ascii_to_morse_rom is
    -- Tipe data untuk menyimpan 8 karakter ASCII
    type T_MORSE_STRING is array (0 to 7) of std_logic_vector(7 downto 0);
    signal s_morse_string : T_MORSE_STRING;
begin

    -- Proses kombinasional (ROM)
    process(ascii_in)
        -- Inisialisasi string 8-char ke spasi
        variable v_str : T_MORSE_STRING := (others => x"20"); -- x"20" = ASCII spasi
    begin
        -- Reset ke spasi
        v_str := (others => x"20");

        case ascii_in is
            when x"41" => v_str(0) := x"2E"; v_str(1) := x"2D"; -- A (.-)
            when x"42" => v_str(0) := x"2D"; v_str(1) := x"2E"; v_str(2) := x"2E"; v_str(3) := x"2E"; -- B (-...)
            when x"43" => v_str(0) := x"2D"; v_str(1) := x"2E"; v_str(2) := x"2D"; v_str(3) := x"2E"; -- C (-.-.)
            when x"44" => v_str(0) := x"2D"; v_str(1) := x"2E"; v_str(2) := x"2E"; -- D (-..)
            when x"45" => v_str(0) := x"2E"; -- E (.)
            when x"46" => v_str(0) := x"2E"; v_str(1) := x"2E"; v_str(2) := x"2D"; v_str(3) := x"2E"; -- F (..-.)
            when x"47" => v_str(0) := x"2D"; v_str(1) := x"2D"; v_str(2) := x"2E"; -- G (--.)
            when x"48" => v_str(0) := x"2E"; v_str(1) := x"2E"; v_str(2) := x"2E"; v_str(3) := x"2E"; -- H (....)
            when x"49" => v_str(0) := x"2E"; v_str(1) := x"2E"; -- I (..)
            when x"4A" => v_str(0) := x"2E"; v_str(1) := x"2D"; v_str(2) := x"2D"; v_str(3) := x"2D"; -- J (.---)
            when x"4B" => v_str(0) := x"2D"; v_str(1) := x"2E"; v_str(2) := x"2D"; -- K (-.-)
            when x"4C" => v_str(0) := x"2E"; v_str(1) := x"2D"; v_str(2) := x"2E"; v_str(3) := x"2E"; -- L (.-..)
            when x"4D" => v_str(0) := x"2D"; v_str(1) := x"2D"; -- M (--)
            when x"4E" => v_str(0) := x"2D"; v_str(1) := x"2E"; -- N (-.)
            when x"4F" => v_str(0) := x"2D"; v_str(1) := x"2D"; v_str(2) := x"2D"; -- O (---)
            when x"50" => v_str(0) := x"2E"; v_str(1) := x"2D"; v_str(2) := x"2D"; v_str(3) := x"2E"; -- P (.--.)
            when x"51" => v_str(0) := x"2D"; v_str(1) := x"2D"; v_str(2) := x"2E"; v_str(3) := x"2D"; -- Q (--.-)
            when x"52" => v_str(0) := x"2E"; v_str(1) := x"2D"; v_str(2) := x"2E"; -- R (.-.)
            when x"53" => v_str(0) := x"2E"; v_str(1) := x"2E"; v_str(2) := x"2E"; -- S (...)
            when x"54" => v_str(0) := x"2D"; -- T (-)
            when x"55" => v_str(0) := x"2E"; v_str(1) := x"2E"; v_str(2) := x"2D"; -- U (..-)
            when x"56" => v_str(0) := x"2E"; v_str(1) := x"2E"; v_str(2) := x"2E"; v_str(3) := x"2D"; -- V (...-)
            when x"57" => v_str(0) := x"2E"; v_str(1) := x"2D"; v_str(2) := x"2D"; -- W (.--)
            when x"58" => v_str(0) := x"2D"; v_str(1) := x"2E"; v_str(2) := x"2E"; v_str(3) := x"2D"; -- X (-..-)
            when x"59" => v_str(0) := x"2D"; v_str(1) := x"2E"; v_str(2) := x"2D"; v_str(3) := x"2D"; -- Y (-.--)
            when x"5A" => v_str(0) := x"2D"; v_str(1) := x"2D"; v_str(2) := x"2E"; v_str(3) := x"2E"; -- Z (--..)
            
            when x"20" => v_str(0) := x"2F"; -- Spasi (/)
            
            when others => v_str(0) := x"3F"; -- Karakter tidak dikenal (?)
        end case;

        s_morse_string <= v_str;
    end process;
    
    -- Gabungkan 8 karakter (masing-masing 8-bit) menjadi satu output 64-bit
    morse_str_out <= s_morse_string(0) & s_morse_string(1) & s_morse_string(2) & s_morse_string(3) &
                     s_morse_string(4) & s_morse_string(5) & s_morse_string(6) & s_morse_string(7);

end Behavioral;