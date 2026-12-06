
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ps2_receiver is
    port (
        clk       : in  std_logic;  -- 100 MHz clock Basys3
        resetn    : in  std_logic;

        ps2_clk   : in  std_logic;  -- From Basys3 PIC
        ps2_data  : in  std_logic;

        scan_code : out std_logic_vector(7 downto 0);
        byte_ready: out std_logic   -- pulse = 1 clock
    );
end entity;

architecture rtl of ps2_receiver is

    -- Synchronize PS2 clock and data
    signal ps2c_sync0, ps2c_sync1, ps2c_sync2 : std_logic := '1';
    signal ps2d_sync0, ps2d_sync1 : std_logic := '1';

    -- Falling edge detection signal
    signal fe_ps2clk : std_logic := '0';

    -- PS/2 bit shifting
    signal bit_count  : integer range 0 to 10 := 0;
    signal shift_reg  : std_logic_vector(10 downto 0) := (others => '0');

    -- Output register
    signal scan_reg   : std_logic_vector(7 downto 0) := (others => '0');
    signal ready_reg  : std_logic := '0';

begin

    --------------------------------------------------------------------
    -- Output assignment
    --------------------------------------------------------------------
    scan_code <= scan_reg;
    byte_ready <= ready_reg;

    --------------------------------------------------------------------
    -- Synchronize PS/2 Clock & Data (avoid metastability)
    --------------------------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
            ps2c_sync0 <= ps2_clk;
            ps2c_sync1 <= ps2c_sync0;
            ps2c_sync2 <= ps2c_sync1;

            ps2d_sync0 <= ps2_data;
            ps2d_sync1 <= ps2d_sync0;
        end if;
    end process;

    --------------------------------------------------------------------
    -- Detect Falling Edge of PS2 Clock
    --------------------------------------------------------------------
    fe_ps2clk <= '1' when (ps2c_sync2 = '1' and ps2c_sync1 = '0') else '0';

    --------------------------------------------------------------------
    -- Capture PS/2 Frame on Falling Edge
    --------------------------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
            ready_reg <= '0'; -- default

            if fe_ps2clk = '1' then
                
                -- Sample ps2_data (synchronized)
                shift_reg(bit_count) <= ps2d_sync1;

                if bit_count = 10 then
                    -- A full 11-bit frame received
                    scan_reg <= shift_reg(8 downto 1); -- only DATA bits
                    ready_reg <= '1';
                    bit_count <= 0;

                else
                    bit_count <= bit_count + 1;
                end if;

            end if;

            if resetn = '0' then
                bit_count <= 0;
                shift_reg <= (others => '0');
                ready_reg <= '0';
            end if;

        end if;
    end process;

end rtl;

