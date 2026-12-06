library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Clock_Divider is
    Port ( 
        clk_in  : in STD_LOGIC;  -- 100 MHz
        reset   : in STD_LOGIC;
        clk_out : out STD_LOGIC  -- 25 MHz
    );
end Clock_Divider;

architecture Behavioral of Clock_Divider is
    signal counter_2bit : unsigned(1 downto 0) := "00";
    signal clk_buf : std_logic;
begin
    -- Menggunakan BUFG (Global Clock Buffer) agar sinyal clock kuat dan serentak
    -- Tapi di VHDL murni level ini, kita pastikan transisi bersih:
    
    process(clk_in, reset)
    begin
        if reset = '1' then
            counter_2bit <= "00";
        elsif rising_edge(clk_in) then
            counter_2bit <= counter_2bit + 1;
        end if;
    end process;
    
    -- Ambil MSB (Bit ke-1). 
    -- 00 (0) -> 01 (0) -> 10 (1) -> 11 (1) -> 00 (0)...
    -- Ini menghasilkan frekuensi 25 MHz dengan duty cycle 50%
    clk_out <= counter_2bit(1); 

end Behavioral;