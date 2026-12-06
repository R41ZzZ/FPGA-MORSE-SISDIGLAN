library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Text_Buffer_RAM is
    Port ( 
        clk        : in STD_LOGIC;
        we         : in STD_LOGIC; 
        write_addr : in INTEGER range 0 to 255;
        data_in    : in STD_LOGIC_VECTOR(7 downto 0);
        read_addr  : in INTEGER range 0 to 255; 
        data_out   : out STD_LOGIC_VECTOR(7 downto 0) 
    );
end Text_Buffer_RAM;

architecture Behavioral of Text_Buffer_RAM is
    type ram_type is array (0 to 255) of std_logic_vector(7 downto 0);
    signal RAM : ram_type := (others => x"20"); -- Spasi
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if we = '1' then RAM(write_addr) <= data_in; end if;
            data_out <= RAM(read_addr);
        end if;
    end process;
end Behavioral;