library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah MODUL KAMUS (Langkah 3) dari PDF Anda [cite: 1520]
-- PERBAIKAN: Modul ini diubah menjadi SINKRON (diberi clock) [cite: 1521-1522]
-- Tugas: Mengubah data morse 32-bit (misal x"00000009") menjadi ASCII (misal x"41")

entity morse_to_ascii is
    Port (
        clk       : in  std_logic; -- Ditambahkan CLOCK [cite: 1525-1526]
        morse_in  : in  std_logic_vector (31 downto 0);
        ascii_out : out std_logic_vector(7 downto 0)
    );
end morse_to_ascii;

architecture Behavioral of morse_to_ascii is
    -- Sinyal internal [cite: 1530]
    signal internal_ascii_out : std_logic_vector(7 downto 0) := x"00";
begin
    -- Proses ini sekarang SINKRON [cite: 1532-1534]
    process (clk)
    begin
        if rising_edge(clk) then
            -- Default output adalah "NULL" [cite: 1537-1538]
            internal_ascii_out <= x"00";
            
            -- Cek 'morse_in' [cite: 1539-1540]
            case morse_in is
                --A (.-) = "1001"
                when x"00000009" => internal_ascii_out <= x"41"; -- A [cite: 1541-1543]
                --B (-...) = "01010110"
                when x"00000056" => internal_ascii_out <= x"42"; -- B [cite: 1544-1546]
                --C (-.-.) = "01100110"
                when x"00000066" => internal_ascii_out <= x"43"; -- C [cite: 1547-1548]
                --D (-..) = "010110"
                when x"00000016" => internal_ascii_out <= x"44"; -- D [cite: 1549]
                --E (.) = "01"
                when x"00000001" => internal_ascii_out <= x"45"; -- E [cite: 1550]
                --F (..-.) = "01100101"
                when x"00000065" => internal_ascii_out <= x"46"; -- F [cite: 1551-1552]
                --G (--) = "011010"
                when x"0000001A" => internal_ascii_out <= x"47"; -- G [cite: 1553]
                --H (....) = "01010101"
                when x"00000055" => internal_ascii_out <= x"48"; -- H [cite: 1554]
                --I (..) = "0101"
                when x"00000005" => internal_ascii_out <= x"49"; -- I [cite: 1555-1556]
                --J (.---) = "10101001"
                when x"000000A9" => internal_ascii_out <= x"4A"; -- J [cite: 1557]
                --K (-.-) = "100110"
                when x"00000026" => internal_ascii_out <= x"4B"; -- K [cite: 1558]
                --L (.-..) = "01011001"
                when x"00000059" => internal_ascii_out <= x"4C"; -- L [cite: 1559]
                --M (--) = "1010"
                when x"0000000A" => internal_ascii_out <= x"4D"; -- M [cite: 1560-1562]
                --N (-.) = "0110"
                when x"00000006" => internal_ascii_out <= x"4E"; -- N [cite: 1563-1564]
                --O (---) = "101010"
                when x"0000002A" => internal_ascii_out <= x"4F"; -- O (Perbaikan: PDF salah 4E)
                --P (.--.) = "01101001"
                when x"00000069" => internal_ascii_out <= x"50"; -- P [cite: 1566]
                --Q (--.-) = "10011010"
                when x"0000009A" => internal_ascii_out <= x"51"; -- Q [cite: 1567-1568]
                --R (.-.) = "011001"
                when x"00000019" => internal_ascii_out <= x"52"; -- R [cite: 1569]
                --S (...) = "010101"
                when x"00000015" => internal_ascii_out <= x"53"; -- S [cite: 1570-1572]
                --T (-) = "10"
                when x"00000002" => internal_ascii_out <= x"54"; -- T [cite: 1573-1574]
                --U (..-) = "100101"
                when x"00000025" => internal_ascii_out <= x"55"; -- U [cite: 1575]
                --V (...-) = "10010101"
                when x"00000095" => internal_ascii_out <= x"56"; -- V [cite: 1576]
                --W (.--) = "101001"
                when x"00000029" => internal_ascii_out <= x"57"; -- W [cite: 1577]
                --X (-..-) = "10010110"
                when x"00000096" => internal_ascii_out <= x"58"; -- X [cite: 1578-1579]
                --Y (-.--) = "10100110"
                when x"000000A6" => internal_ascii_out <= x"59"; -- Y [cite: 1580]
                --Z (--..) = "01011010"
                when x"0000005A" => internal_ascii_out <= x"5A"; -- Z [cite: 1581]
                
                when others => internal_ascii_out <= x"00"; -- NULL [cite: 1582-1583]
            end case;
        end if;
    end process;
    
    -- Hubungkan sinyal internal [cite: 1587]
    ascii_out <= internal_ascii_out;

end Behavioral;