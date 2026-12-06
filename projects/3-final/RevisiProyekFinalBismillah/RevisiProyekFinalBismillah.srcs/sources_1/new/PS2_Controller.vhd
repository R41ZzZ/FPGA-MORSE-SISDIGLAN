library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity PS2_Controller is
    Port ( 
        clk        : in STD_LOGIC;
        reset      : in STD_LOGIC;
        ps2_clk    : in STD_LOGIC;
        ps2_data   : in STD_LOGIC;
        scan_code  : out STD_LOGIC_VECTOR(7 downto 0);
        
        -- OUTPUT SINYAL VALIDASI KE FSM
        scan_code_ready   : out STD_LOGIC; -- Pulsa 1 clock saat tombol ditekan
        key_released_flag : out STD_LOGIC  -- Pulsa 1 clock saat tombol dilepas
    );
end PS2_Controller;

architecture Behavioral of PS2_Controller is
    signal ps2_clk_filter : std_logic_vector(7 downto 0) := (others => '1');
    signal ps2_clk_clean  : std_logic := '1';
    signal ps2_clk_prev   : std_logic := '1';
    
    signal shift_reg      : std_logic_vector(10 downto 0) := (others => '0');
    signal bit_count      : integer range 0 to 11 := 0;
    signal break_received : std_logic := '0';

begin
    -- FILTER CLOCK (Debounce)
    process(clk)
    begin
        if rising_edge(clk) then
            ps2_clk_filter <= ps2_clk_filter(6 downto 0) & ps2_clk;
            if ps2_clk_filter = "11111111" then ps2_clk_clean <= '1';
            elsif ps2_clk_filter = "00000000" then ps2_clk_clean <= '0';
            end if;
        end if;
    end process;

    -- PENGAMBILAN DATA
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                bit_count <= 0;
                scan_code_ready <= '0';
                key_released_flag <= '0';
                break_received <= '0';
                ps2_clk_prev <= '1';
            else
                scan_code_ready <= '0'; 
                key_released_flag <= '0';
                ps2_clk_prev <= ps2_clk_clean;

                -- Deteksi Falling Edge
                if (ps2_clk_prev = '1' and ps2_clk_clean = '0') then
                    shift_reg <= ps2_data & shift_reg(10 downto 1);
                    
                    if bit_count = 10 then
                        bit_count <= 0;
                        
                        -- Cek Break Code (F0)
                        if shift_reg(8 downto 1) = x"F0" then
                            break_received <= '1';
                        else
                            scan_code <= shift_reg(8 downto 1);
                            scan_code_ready <= '1'; -- Data Valid!
                            
                            if break_received = '1' then
                                key_released_flag <= '1'; -- Event Lepas
                                break_received <= '0';
                            end if;
                        end if;
                    else
                        bit_count <= bit_count + 1;
                    end if;
                end if;
            end if;
        end if;
    end process;
end Behavioral;