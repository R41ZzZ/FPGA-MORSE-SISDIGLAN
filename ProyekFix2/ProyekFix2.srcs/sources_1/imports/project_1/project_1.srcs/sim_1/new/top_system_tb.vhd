----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 09:51:04
-- Design Name: 
-- Module Name: top_system_tb - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top_system_tb is
end;

architecture tb of top_system_tb is

  signal clk100 : std_logic := '0';
  signal resetn : std_logic := '0';

  signal ps2_clk  : std_logic := '1';
  signal ps2_data : std_logic := '1';

  signal hsync, vsync : std_logic;
  signal red, green, blue : std_logic_vector(3 downto 0);

begin
  clk100 <= not clk100 after 5 ns;

  UUT: entity work.top_system
    port map(
      clk100    => clk100,
      resetn    => resetn,
      ps2_clk   => ps2_clk,
      ps2_data  => ps2_data,
      hsync     => hsync,
      vsync     => vsync,
      red       => red,
      green     => green,
      blue      => blue
    );

  process
  begin
    resetn <= '0'; wait for 100 ns;
    resetn <= '1';

    -- Anda bisa panggil procedure send_ps2_scancode (sama seperti TB ps2)
    wait for 5 ms;
    wait;
  end process;

end architecture;

