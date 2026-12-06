library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah MODUL KAMUS (Langkah 3)
-- PERBAIKAN: Modul ini diubah menjadi SINKRON (diberi clock)
-- untuk memperbaiki pelanggaran timing (critical path) 
-- antara morse_parser -> morse_to_ascii -> chat_controller.

entity morse_to_ascii is
    Port (
        clk       : in  std_logic; -- Ditambahkan CLOCK
        morse_in  : in  std_logic_vector(31 downto 0);
        ascii_out : out std_logic_vector(7 downto 0)
    );
end morse_to_ascii;

architecture Behavioral of morse_to_ascii is

    -- Kita menggunakan sinyal internal untuk output yang aman
    signal internal_ascii_out : std_logic_vector(7 downto 0) := x"00";

begin

    -- Proses ini sekarang SINKRON (memakai clock)
    -- Ia akan menghitung nilai ASCII baru setiap kali 'morse_in' berubah,
    -- tapi HANYA akan mengeluarkan hasil di siklus clock berikutnya.
    process (clk)
    begin
        if rising_edge(clk) then
        
            -- Default output adalah "NULL" (x"00")
            internal_ascii_out <= x"00";
        
            -- Kita cek 'morse_in' berdasarkan encoding dari parser:
            -- Dot = "01", Dash = "10" (diisi dari LSB)
            case morse_in is
                -- A (.-) = "1001"
                when x"00000009" => internal_ascii_out <= x"41"; -- A
                -- B (-...) = "01010110"
                when x"00000056" => internal_ascii_out <= x"42"; -- B
                -- C (-.-.) = "01100110"
                when x"00000066" => internal_ascii_out <= x"43"; -- C
                -- D (-..) = "010110"
                when x"00000016" => internal_ascii_out <= x"44"; -- D
                -- E (.) = "01"
                when x"00000001" => internal_ascii_out <= x"45"; -- E
                -- F (..-.) = "01100101"
                when x"00000065" => internal_ascii_out <= x"46"; -- F
                -- G (--) = "011010"
                when x"0000001A" => internal_ascii_out <= x"47"; -- G
                -- H (....) = "01010101"
                when x"00000055" => internal_ascii_out <= x"48"; -- H
                -- I (..) = "0101"
                when x"00000005" => internal_ascii_out <= x"49"; -- I
                -- J (.---) = "10101001"
                when x"000000A9" => internal_ascii_out <= x"4A"; -- J
                -- K (-.-) = "100110"
                when x"00000026" => internal_ascii_out <= x"4B"; -- K
                -- L (.-..) = "01011001"
                when x"00000059" => internal_ascii_out <= x"4C"; -- L
                -- M (--) = "1010"
                when x"0000000A" => internal_ascii_out <= x"4D"; -- M
                -- N (-.) = "0110"
                when x"00000006" => internal_ascii_out <= x"4E"; -- N
                -- O (---) = "101010"
                when x"0000002A" => internal_ascii_out <= x"4F"; -- O
                -- P (.--.) = "01101001"
                when x"00000069" => internal_ascii_out <= x"50"; -- P
                -- Q (--.-) = "10011010"
                when x"0000009A" => internal_ascii_out <= x"51"; -- Q
                -- R (.-.) = "011001"
                when x"00000019" => internal_ascii_out <= x"52"; -- R
                -- S (...) = "010101"
                when x"00000015" => internal_ascii_out <= x"53"; -- S
                -- T (-) = "10"
                when x"00000002" => internal_ascii_out <= x"54"; -- T
                -- U (..-) = "100101"
                when x"00000025" => internal_ascii_out <= x"55"; -- U
                -- V (...-) = "10010101"
                when x"00000095" => internal_ascii_out <= x"56"; -- V
                -- W (.--) = "101001"
                when x"00000029" => internal_ascii_out <= x"57"; -- W
                -- X (-..-) = "10010110"
                when x"00000096" => internal_ascii_out <= x"58"; -- X
                -- Y (-.--) = "10100110"
                when x"000000A6" => internal_ascii_out <= x"59"; -- Y
                -- Z (--..) = "01011010"
                when x"0000005A" => internal_ascii_out <= x"5A"; -- Z
                
                -- Input morse tidak valid
                when others => internal_ascii_out <= x"00"; -- NULL
            end case;
        end if;
    end process;
    
    -- Hubungkan sinyal internal yang ter-register ke port output
    ascii_out <= internal_ascii_out;

end Behavioral;