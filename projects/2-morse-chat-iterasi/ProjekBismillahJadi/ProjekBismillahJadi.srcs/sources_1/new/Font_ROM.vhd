library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Font_ROM is
    Port (
        clk      : in  STD_LOGIC;
        ascii    : in  STD_LOGIC_VECTOR (7 downto 0);
        row      : in  STD_LOGIC_VECTOR (2 downto 0);
        col      : in  STD_LOGIC_VECTOR (2 downto 0);
        pixel    : out STD_LOGIC
    );
end Font_ROM;

architecture Behavioral of Font_ROM is
    signal rom_data : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
begin
    process(clk)
    begin
        if rising_edge(clk) then
            rom_data <= X"00"; -- Default Kosong
            
            case ascii is
                -- === ANGKA 0-9 ===
                when X"30" => -- 0
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"42"; when "100"=>rom_data<=X"42"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"3C"; when others=>rom_data<=X"00"; end case;
                when X"31" => -- 1
                    if row="110" then rom_data<=X"3E"; elsif row="001" then rom_data<=X"18"; else rom_data<=X"10"; end if;
                when X"32" => -- 2
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"02"; when "011"=>rom_data<=X"04"; when "100"=>rom_data<=X"08"; when "101"=>rom_data<=X"10"; when "110"=>rom_data<=X"7E"; when others=>rom_data<=X"00"; end case;
                when X"33" => -- 3
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"02"; when "011"=>rom_data<=X"1C"; when "100"=>rom_data<=X"02"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"3C"; when others=>rom_data<=X"00"; end case;
                when X"34" => -- 4
                    case row is when "000"=>rom_data<=X"08"; when "001"=>rom_data<=X"18"; when "010"=>rom_data<=X"28"; when "011"=>rom_data<=X"48"; when "100"=>rom_data<=X"FE"; when "101"=>rom_data<=X"08"; when "110"=>rom_data<=X"08"; when others=>rom_data<=X"00"; end case;
                when X"35" => -- 5
                    case row is when "000"=>rom_data<=X"7E"; when "001"=>rom_data<=X"40"; when "010"=>rom_data<=X"7C"; when "011"=>rom_data<=X"02"; when "100"=>rom_data<=X"02"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"3C"; when others=>rom_data<=X"00"; end case;
                when X"36" => -- 6
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"40"; when "010"=>rom_data<=X"7C"; when "011"=>rom_data<=X"42"; when "100"=>rom_data<=X"42"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"3C"; when others=>rom_data<=X"00"; end case;
                when X"37" => -- 7
                    case row is when "000"=>rom_data<=X"7E"; when "001"=>rom_data<=X"02"; when "010"=>rom_data<=X"04"; when "011"=>rom_data<=X"08"; when "100"=>rom_data<=X"10"; when "101"=>rom_data<=X"10"; when "110"=>rom_data<=X"10"; when others=>rom_data<=X"00"; end case;
                when X"38" => -- 8
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"3C"; when "100"=>rom_data<=X"42"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"3C"; when others=>rom_data<=X"00"; end case;
                when X"39" => -- 9
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"3E"; when "100"=>rom_data<=X"02"; when "101"=>rom_data<=X"02"; when "110"=>rom_data<=X"3C"; when others=>rom_data<=X"00"; end case;

                -- === HURUF A-Z (KAPITAL) ===
                when X"41" => -- A
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"66"; when "010"=>rom_data<=X"66"; when "011"=>rom_data<=X"7E"; when "100"=>rom_data<=X"66"; when "101"=>rom_data<=X"66"; when "110"=>rom_data<=X"66"; when others=>rom_data<=X"00"; end case;
                when X"42" => -- B
                    case row is when "000"=>rom_data<=X"7C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"7C"; when "100"=>rom_data<=X"42"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"7C"; when others=>rom_data<=X"00"; end case;
                when X"43" => -- C
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"40"; when "011"=>rom_data<=X"40"; when "100"=>rom_data<=X"40"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"3C"; when others=>rom_data<=X"00"; end case;
                when X"44" => -- D
                    case row is when "000"=>rom_data<=X"78"; when "001"=>rom_data<=X"44"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"42"; when "100"=>rom_data<=X"42"; when "101"=>rom_data<=X"44"; when "110"=>rom_data<=X"78"; when others=>rom_data<=X"00"; end case;
                when X"45" => -- E
                    case row is when "000"=>rom_data<=X"7E"; when "001"=>rom_data<=X"40"; when "010"=>rom_data<=X"40"; when "011"=>rom_data<=X"7C"; when "100"=>rom_data<=X"40"; when "101"=>rom_data<=X"40"; when "110"=>rom_data<=X"7E"; when others=>rom_data<=X"00"; end case;
                when X"46" => -- F
                    case row is when "000"=>rom_data<=X"7E"; when "001"=>rom_data<=X"40"; when "010"=>rom_data<=X"40"; when "011"=>rom_data<=X"7C"; when "100"=>rom_data<=X"40"; when "101"=>rom_data<=X"40"; when "110"=>rom_data<=X"40"; when others=>rom_data<=X"00"; end case;
                when X"47" => -- G
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"40"; when "011"=>rom_data<=X"5C"; when "100"=>rom_data<=X"42"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"3C"; when others=>rom_data<=X"00"; end case;
                when X"48" => -- H
                    case row is when "000"=>rom_data<=X"42"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"7E"; when "100"=>rom_data<=X"42"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"42"; when others=>rom_data<=X"00"; end case;
                when X"49" => -- I
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"18"; when "010"=>rom_data<=X"18"; when "011"=>rom_data<=X"18"; when "100"=>rom_data<=X"18"; when "101"=>rom_data<=X"18"; when "110"=>rom_data<=X"3C"; when others=>rom_data<=X"00"; end case;
                when X"4A" => -- J
                    case row is when "000"=>rom_data<=X"06"; when "001"=>rom_data<=X"04"; when "010"=>rom_data<=X"04"; when "011"=>rom_data<=X"04"; when "100"=>rom_data<=X"04"; when "101"=>rom_data<=X"44"; when "110"=>rom_data<=X"38"; when others=>rom_data<=X"00"; end case;
                when X"4B" => -- K
                    case row is when "000"=>rom_data<=X"44"; when "001"=>rom_data<=X"48"; when "010"=>rom_data<=X"50"; when "011"=>rom_data<=X"60"; when "100"=>rom_data<=X"50"; when "101"=>rom_data<=X"48"; when "110"=>rom_data<=X"44"; when others=>rom_data<=X"00"; end case;
                when X"4C" => -- L
                    case row is when "000"=>rom_data<=X"40"; when "001"=>rom_data<=X"40"; when "010"=>rom_data<=X"40"; when "011"=>rom_data<=X"40"; when "100"=>rom_data<=X"40"; when "101"=>rom_data<=X"40"; when "110"=>rom_data<=X"7E"; when others=>rom_data<=X"00"; end case;
                when X"4D" => -- M
                    case row is when "000"=>rom_data<=X"42"; when "001"=>rom_data<=X"66"; when "010"=>rom_data<=X"5A"; when "011"=>rom_data<=X"42"; when "100"=>rom_data<=X"42"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"42"; when others=>rom_data<=X"00"; end case;
                when X"4E" => -- N
                    case row is when "000"=>rom_data<=X"42"; when "001"=>rom_data<=X"62"; when "010"=>rom_data<=X"52"; when "011"=>rom_data<=X"4A"; when "100"=>rom_data<=X"46"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"42"; when others=>rom_data<=X"00"; end case;
                when X"4F" => -- O
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"42"; when "100"=>rom_data<=X"42"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"3C"; when others=>rom_data<=X"00"; end case;
                when X"50" => -- P
                    case row is when "000"=>rom_data<=X"7C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"7C"; when "100"=>rom_data<=X"40"; when "101"=>rom_data<=X"40"; when "110"=>rom_data<=X"40"; when others=>rom_data<=X"00"; end case;
                when X"51" => -- Q
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"42"; when "100"=>rom_data<=X"4A"; when "101"=>rom_data<=X"44"; when "110"=>rom_data<=X"3A"; when others=>rom_data<=X"00"; end case;
                when X"52" => -- R
                    case row is when "000"=>rom_data<=X"7C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"7C"; when "100"=>rom_data<=X"48"; when "101"=>rom_data<=X"44"; when "110"=>rom_data<=X"42"; when others=>rom_data<=X"00"; end case;
                when X"53" => -- S
                    case row is when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"40"; when "011"=>rom_data<=X"3C"; when "100"=>rom_data<=X"02"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"3C"; when others=>rom_data<=X"00"; end case;
                when X"54" => -- T
                    case row is when "000"=>rom_data<=X"FE"; when "001"=>rom_data<=X"10"; when "010"=>rom_data<=X"10"; when "011"=>rom_data<=X"10"; when "100"=>rom_data<=X"10"; when "101"=>rom_data<=X"10"; when "110"=>rom_data<=X"10"; when others=>rom_data<=X"00"; end case;
                when X"55" => -- U
                    case row is when "000"=>rom_data<=X"42"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"42"; when "100"=>rom_data<=X"42"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"3C"; when others=>rom_data<=X"00"; end case;
                when X"56" => -- V
                    case row is when "000"=>rom_data<=X"42"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"42"; when "100"=>rom_data<=X"42"; when "101"=>rom_data<=X"24"; when "110"=>rom_data<=X"18"; when others=>rom_data<=X"00"; end case;
                when X"57" => -- W
                    case row is when "000"=>rom_data<=X"42"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"42"; when "011"=>rom_data<=X"42"; when "100"=>rom_data<=X"5A"; when "101"=>rom_data<=X"66"; when "110"=>rom_data<=X"42"; when others=>rom_data<=X"00"; end case;
                when X"58" => -- X
                    case row is when "000"=>rom_data<=X"42"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"24"; when "011"=>rom_data<=X"18"; when "100"=>rom_data<=X"24"; when "101"=>rom_data<=X"42"; when "110"=>rom_data<=X"42"; when others=>rom_data<=X"00"; end case;
                when X"59" => -- Y
                    case row is when "000"=>rom_data<=X"82"; when "001"=>rom_data<=X"44"; when "010"=>rom_data<=X"28"; when "011"=>rom_data<=X"10"; when "100"=>rom_data<=X"10"; when "101"=>rom_data<=X"10"; when "110"=>rom_data<=X"10"; when others=>rom_data<=X"00"; end case;
                when X"5A" => -- Z
                    case row is when "000"=>rom_data<=X"7E"; when "001"=>rom_data<=X"04"; when "010"=>rom_data<=X"08"; when "011"=>rom_data<=X"10"; when "100"=>rom_data<=X"20"; when "101"=>rom_data<=X"40"; when "110"=>rom_data<=X"7E"; when others=>rom_data<=X"00"; end case;

                -- === SIMBOL ===
                when X"28" => -- (
                    case row is 
                        when "001"=>rom_data<=X"0C"; when "010"=>rom_data<=X"18"; when "011"=>rom_data<=X"30"; 
                        when "100"=>rom_data<=X"30"; when "101"=>rom_data<=X"18"; when "110"=>rom_data<=X"0C"; 
                        when others=>rom_data<=X"00"; 
                    end case;

                when X"29" => -- )
                    case row is 
                        when "001"=>rom_data<=X"30"; when "010"=>rom_data<=X"18"; when "011"=>rom_data<=X"0C"; 
                        when "100"=>rom_data<=X"0C"; when "101"=>rom_data<=X"18"; when "110"=>rom_data<=X"30"; 
                        when others=>rom_data<=X"00"; 
                    end case;
                
                when X"3A" => -- :
                    if row="010" or row="100" then rom_data<=X"18"; else rom_data<=X"00"; end if; 

                when X"3F" => -- ?
                    case row is 
                        when "000"=>rom_data<=X"3C"; when "001"=>rom_data<=X"42"; when "010"=>rom_data<=X"04"; 
                        when "011"=>rom_data<=X"08"; when "100"=>rom_data<=X"10"; when "101"=>rom_data<=X"00"; 
                        when "110"=>rom_data<=X"10"; when others=>rom_data<=X"00"; 
                    end case;
                
                when X"2E" => -- .
                    if row="110" then rom_data<=X"18"; else rom_data<=X"00"; end if;
                
                when X"2D" => -- -
                    if row="011" then rom_data<=X"7E"; else rom_data<=X"00"; end if;
                    
                when X"20" => -- Spasi
                    rom_data <= X"00";

                when others => 
                    rom_data <= X"FF"; 
            end case;
        end if;
    end process;
    pixel <= rom_data(7 - to_integer(unsigned(col)));
end Behavioral;