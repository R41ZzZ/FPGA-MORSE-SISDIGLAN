library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Menggunakan nama entitas 'scancode_to_ascii' agar sesuai dengan nama file Anda
entity scancode_to_ascii is
    Port ( 
        scancode  : in  STD_LOGIC_VECTOR (7 downto 0); -- Scancode dari ps2_driver
        ascii_out : out STD_LOGIC_VECTOR (7 downto 0); -- ASCII yang sesuai
        is_char   : out STD_LOGIC -- '1' jika ini karakter yg bisa dicetak
    );
end scancode_to_ascii;

architecture Behavioral of scancode_to_ascii is
begin
    -- Ini adalah logika kombinasional (combinatorial logic)
    -- Ia tidak butuh clock
    process(scancode)
    begin
        -- Nilai default
        is_char <= '0';   -- Default: bukan karakter yang bisa dicetak
        ascii_out <= x"00"; -- Default: NULL

        -- Tabel konversi (LUT) besar menggunakan 'case statement'
        -- Ini hanya menangani 'make code' (tombol ditekan), bukan 'break code' (tombol dilepas)
        -- Ini juga tidak menangani tombol 'Shift' (hanya huruf kecil -> diubah jadi besar)
        case scancode is
            -- Angka 1-9, 0
            when x"16" => ascii_out <= x"31"; is_char <= '1'; -- 1
            when x"1E" => ascii_out <= x"32"; is_char <= '1'; -- 2
            when x"26" => ascii_out <= x"33"; is_char <= '1'; -- 3
            when x"25" => ascii_out <= x"34"; is_char <= '1'; -- 4
            when x"2E" => ascii_out <= x"35"; is_char <= '1'; -- 5
            when x"36" => ascii_out <= x"36"; is_char <= '1'; -- 6
            when x"3D" => ascii_out <= x"37"; is_char <= '1'; -- 7
            when x"3E" => ascii_out <= x"38"; is_char <= '1'; -- 8
            when x"46" => ascii_out <= x"39"; is_char <= '1'; -- 9
            when x"45" => ascii_out <= x"30"; is_char <= '1'; -- 0

            -- Huruf (Baris atas QWERTY...)
            when x"15" => ascii_out <= x"51"; is_char <= '1'; -- Q
            when x"1D" => ascii_out <= x"57"; is_char <= '1'; -- W
            when x"24" => ascii_out <= x"45"; is_char <= '1'; -- E
            when x"2D" => ascii_out <= x"52"; is_char <= '1'; -- R
            when x"2C" => ascii_out <= x"54"; is_char <= '1'; -- T
            when x"35" => ascii_out <= x"59"; is_char <= '1'; -- Y
            when x"3C" => ascii_out <= x"55"; is_char <= '1'; -- U
            when x"43" => ascii_out <= x"49"; is_char <= '1'; -- I
            when x"44" => ascii_out <= x"4F"; is_char <= '1'; -- O
            when x"4D" => ascii_out <= x"50"; is_char <= '1'; -- P

            -- Huruf (Baris tengah ASDF...)
            when x"1C" => ascii_out <= x"41"; is_char <= '1'; -- A
            when x"1B" => ascii_out <= x"53"; is_char <= '1'; -- S
            when x"23" => ascii_out <= x"44"; is_char <= '1'; -- D
            when x"2B" => ascii_out <= x"46"; is_char <= '1'; -- F
            when x"34" => ascii_out <= x"47"; is_char <= '1'; -- G
            when x"33" => ascii_out <= x"48"; is_char <= '1'; -- H
            when x"3B" => ascii_out <= x"4A"; is_char <= '1'; -- J
            when x"42" => ascii_out <= x"4B"; is_char <= '1'; -- K
            when x"4B" => ascii_out <= x"4C"; is_char <= '1'; -- L

            -- Huruf (Baris bawah ZXCV...)
            when x"1A" => ascii_out <= x"5A"; is_char <= '1'; -- Z
            when x"22" => ascii_out <= x"58"; is_char <= '1'; -- X
            when x"21" => ascii_out <= x"43"; is_char <= '1'; -- C
            when x"2A" => ascii_out <= x"56"; is_char <= '1'; -- V
            when x"32" => ascii_out <= x"42"; is_char <= '1'; -- B
            when x"31" => ascii_out <= x"4E"; is_char <= '1'; -- N
            when x"3A" => ascii_out <= x"4D"; is_char <= '1'; -- M
            
            -- Tombol Kontrol
            when x"29" => ascii_out <= x"20"; is_char <= '1'; -- Spasi (ASCII 0x20)
            when x"5A" => ascii_out <= x"0A"; is_char <= '1'; -- Enter (ASCII 0x0A, Line Feed)
            when x"66" => ascii_out <= x"08"; is_char <= '1'; -- Backspace (ASCII 0x08)
            
            -- Abaikan semua tombol lain (seperti F1, Shift, Ctrl, Alt, F0, dll)
            when others => null;
        end case;
    end process;
end Behavioral;