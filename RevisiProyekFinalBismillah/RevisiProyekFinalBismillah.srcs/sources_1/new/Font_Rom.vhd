library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Font_Rom is
    Port (
        clk : in STD_LOGIC;
        char_code : in STD_LOGIC_VECTOR(7 downto 0);
        row_addr : in STD_LOGIC_VECTOR(2 downto 0);
        row_data : out STD_LOGIC_VECTOR(7 downto 0)
    );
end Font_Rom;

architecture Behavioral of Font_Rom is
begin
    process(clk)
    begin
        if rising_edge(clk) then
            -- DEFAULT KOSONG (Hitam) - Perbaikan Masalah Kotak Putih
            row_data <= x"00"; 
            
            case char_code is
                -- ALPHABET A-Z
                when x"41" => case row_addr is when "000"=>row_data<=x"18"; when "001"=>row_data<=x"24"; when "010"=>row_data<=x"42"; when "011"=>row_data<=x"42"; when "100"=>row_data<=x"7E"; when "101"=>row_data<=x"42"; when "110"=>row_data<=x"42"; when others=>row_data<=x"00"; end case; -- A
                when x"42" => case row_addr is when "000"=>row_data<=x"7C"; when "001"=>row_data<=x"22"; when "010"=>row_data<=x"22"; when "011"=>row_data<=x"3C"; when "100"=>row_data<=x"22"; when "101"=>row_data<=x"22"; when "110"=>row_data<=x"7C"; when others=>row_data<=x"00"; end case; -- B
                when x"43" => case row_addr is when "000"=>row_data<=x"3C"; when "001"=>row_data<=x"42"; when "010"=>row_data<=x"40"; when "011"=>row_data<=x"40"; when "100"=>row_data<=x"40"; when "101"=>row_data<=x"42"; when "110"=>row_data<=x"3C"; when others=>row_data<=x"00"; end case; -- C
                when x"44" => case row_addr is when "000"=>row_data<=x"78"; when "001"=>row_data<=x"24"; when "010"=>row_data<=x"22"; when "011"=>row_data<=x"22"; when "100"=>row_data<=x"22"; when "101"=>row_data<=x"24"; when "110"=>row_data<=x"78"; when others=>row_data<=x"00"; end case; -- D
                when x"45" => case row_addr is when "000"=>row_data<=x"7E"; when "001"=>row_data<=x"40"; when "010"=>row_data<=x"40"; when "011"=>row_data<=x"78"; when "100"=>row_data<=x"40"; when "101"=>row_data<=x"40"; when "110"=>row_data<=x"7E"; when others=>row_data<=x"00"; end case; -- E
                when x"46" => case row_addr is when "000"=>row_data<=x"7E"; when "001"=>row_data<=x"40"; when "010"=>row_data<=x"40"; when "011"=>row_data<=x"78"; when "100"=>row_data<=x"40"; when "101"=>row_data<=x"40"; when "110"=>row_data<=x"40"; when others=>row_data<=x"00"; end case; -- F
                when x"47" => case row_addr is when "000"=>row_data<=x"3C"; when "001"=>row_data<=x"42"; when "010"=>row_data<=x"40"; when "011"=>row_data<=x"4E"; when "100"=>row_data<=x"42"; when "101"=>row_data<=x"42"; when "110"=>row_data<=x"3C"; when others=>row_data<=x"00"; end case; -- G
                when x"48" => case row_addr is when "000"=>row_data<=x"42"; when "001"=>row_data<=x"42"; when "010"=>row_data<=x"42"; when "011"=>row_data<=x"7E"; when "100"=>row_data<=x"42"; when "101"=>row_data<=x"42"; when "110"=>row_data<=x"42"; when others=>row_data<=x"00"; end case; -- H
                when x"49" => case row_addr is when "000"=>row_data<=x"38"; when "001"=>row_data<=x"18"; when "010"=>row_data<=x"18"; when "011"=>row_data<=x"18"; when "100"=>row_data<=x"18"; when "101"=>row_data<=x"18"; when "110"=>row_data<=x"38"; when others=>row_data<=x"00"; end case; -- I
                when x"4A" => case row_addr is when "000"=>row_data<=x"04"; when "001"=>row_data<=x"04"; when "010"=>row_data<=x"04"; when "011"=>row_data<=x"04"; when "100"=>row_data<=x"04"; when "101"=>row_data<=x"44"; when "110"=>row_data<=x"38"; when others=>row_data<=x"00"; end case; -- J
                when x"4B" => case row_addr is when "000"=>row_data<=x"44"; when "001"=>row_data<=x"48"; when "010"=>row_data<=x"50"; when "011"=>row_data<=x"60"; when "100"=>row_data<=x"50"; when "101"=>row_data<=x"48"; when "110"=>row_data<=x"44"; when others=>row_data<=x"00"; end case; -- K
                when x"4C" => case row_addr is when "000"=>row_data<=x"40"; when "001"=>row_data<=x"40"; when "010"=>row_data<=x"40"; when "011"=>row_data<=x"40"; when "100"=>row_data<=x"40"; when "101"=>row_data<=x"40"; when "110"=>row_data<=x"7E"; when others=>row_data<=x"00"; end case; -- L
                when x"4D" => case row_addr is when "000"=>row_data<=x"44"; when "001"=>row_data<=x"6C"; when "010"=>row_data<=x"54"; when "011"=>row_data<=x"44"; when "100"=>row_data<=x"44"; when "101"=>row_data<=x"44"; when "110"=>row_data<=x"44"; when others=>row_data<=x"00"; end case; -- M
                when x"4E" => case row_addr is when "000"=>row_data<=x"44"; when "001"=>row_data<=x"62"; when "010"=>row_data<=x"52"; when "011"=>row_data<=x"4A"; when "100"=>row_data<=x"46"; when "101"=>row_data<=x"42"; when "110"=>row_data<=x"42"; when others=>row_data<=x"00"; end case; -- N
                when x"4F" => case row_addr is when "000"=>row_data<=x"38"; when "001"=>row_data<=x"44"; when "010"=>row_data<=x"44"; when "011"=>row_data<=x"44"; when "100"=>row_data<=x"44"; when "101"=>row_data<=x"44"; when "110"=>row_data<=x"38"; when others=>row_data<=x"00"; end case; -- O
                when x"50" => case row_addr is when "000"=>row_data<=x"7C"; when "001"=>row_data<=x"42"; when "010"=>row_data<=x"42"; when "011"=>row_data<=x"7C"; when "100"=>row_data<=x"40"; when "101"=>row_data<=x"40"; when "110"=>row_data<=x"40"; when others=>row_data<=x"00"; end case; -- P
                when x"51" => case row_addr is when "000"=>row_data<=x"38"; when "001"=>row_data<=x"44"; when "010"=>row_data<=x"44"; when "011"=>row_data<=x"44"; when "100"=>row_data<=x"54"; when "101"=>row_data<=x"48"; when "110"=>row_data<=x"34"; when others=>row_data<=x"00"; end case; -- Q
                when x"52" => case row_addr is when "000"=>row_data<=x"78"; when "001"=>row_data<=x"44"; when "010"=>row_data<=x"44"; when "011"=>row_data<=x"78"; when "100"=>row_data<=x"50"; when "101"=>row_data<=x"48"; when "110"=>row_data<=x"44"; when others=>row_data<=x"00"; end case; -- R
                when x"53" => case row_addr is when "000"=>row_data<=x"3C"; when "001"=>row_data<=x"40"; when "010"=>row_data<=x"40"; when "011"=>row_data<=x"3C"; when "100"=>row_data<=x"02"; when "101"=>row_data<=x"02"; when "110"=>row_data<=x"7C"; when others=>row_data<=x"00"; end case; -- S
                when x"54" => case row_addr is when "000"=>row_data<=x"7E"; when "001"=>row_data<=x"18"; when "010"=>row_data<=x"18"; when "011"=>row_data<=x"18"; when "100"=>row_data<=x"18"; when "101"=>row_data<=x"18"; when "110"=>row_data<=x"18"; when others=>row_data<=x"00"; end case; -- T
                when x"55" => case row_addr is when "000"=>row_data<=x"44"; when "001"=>row_data<=x"44"; when "010"=>row_data<=x"44"; when "011"=>row_data<=x"44"; when "100"=>row_data<=x"44"; when "101"=>row_data<=x"44"; when "110"=>row_data<=x"38"; when others=>row_data<=x"00"; end case; -- U
                when x"56" => case row_addr is when "000"=>row_data<=x"44"; when "001"=>row_data<=x"44"; when "010"=>row_data<=x"44"; when "011"=>row_data<=x"44"; when "100"=>row_data<=x"44"; when "101"=>row_data<=x"28"; when "110"=>row_data<=x"10"; when others=>row_data<=x"00"; end case; -- V
                when x"57" => case row_addr is when "000"=>row_data<=x"44"; when "001"=>row_data<=x"44"; when "010"=>row_data<=x"44"; when "011"=>row_data<=x"54"; when "100"=>row_data<=x"54"; when "101"=>row_data<=x"54"; when "110"=>row_data<=x"28"; when others=>row_data<=x"00"; end case; -- W
                when x"58" => case row_addr is when "000"=>row_data<=x"44"; when "001"=>row_data<=x"44"; when "010"=>row_data<=x"28"; when "011"=>row_data<=x"10"; when "100"=>row_data<=x"28"; when "101"=>row_data<=x"44"; when "110"=>row_data<=x"44"; when others=>row_data<=x"00"; end case; -- X
                when x"59" => case row_addr is when "000"=>row_data<=x"44"; when "001"=>row_data<=x"44"; when "010"=>row_data<=x"44"; when "011"=>row_data<=x"28"; when "100"=>row_data<=x"10"; when "101"=>row_data<=x"10"; when "110"=>row_data<=x"10"; when others=>row_data<=x"00"; end case; -- Y
                when x"5A" => case row_addr is when "000"=>row_data<=x"7C"; when "001"=>row_data<=x"04"; when "010"=>row_data<=x"08"; when "011"=>row_data<=x"10"; when "100"=>row_data<=x"20"; when "101"=>row_data<=x"40"; when "110"=>row_data<=x"7C"; when others=>row_data<=x"00"; end case; -- Z
                
                -- SIMBOL TAMBAHAN
                when x"20" => row_data <= x"00"; -- SPASI
                when x"2E" => if row_addr="110" then row_data<=x"18"; else row_data<=x"00"; end if; -- TITIK
                when x"2D" => if row_addr="011" then row_data<=x"7E"; else row_data<=x"00"; end if; -- GARIS
                when others => row_data <= x"00"; -- SAFETY DEFAULT
            end case;
        end if;
    end process;
end Behavioral;