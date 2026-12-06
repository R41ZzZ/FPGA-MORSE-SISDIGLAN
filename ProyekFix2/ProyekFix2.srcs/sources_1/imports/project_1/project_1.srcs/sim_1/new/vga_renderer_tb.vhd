----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 09:51:04
-- Design Name: 
-- Module Name: vga_renderer_tb - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

entity vga_renderer_tb is
end entity;

architecture tb of vga_renderer_tb is

  signal clk_pix : std_logic := '0';
  signal resetn  : std_logic := '0';

  signal hsync, vsync : std_logic;
  signal red, green, blue : std_logic_vector(3 downto 0);

  signal line_addr : std_logic_vector(3 downto 0);
  signal col_addr  : std_logic_vector(5 downto 0);

  signal char_in : std_logic_vector(7 downto 0) := x"20";
  signal user_in : std_logic := '0';

begin

  ----------------------------------------------------------------------
  -- Clock 25 MHz (periode 40 ns)
  ----------------------------------------------------------------------
  clk_pix <= not clk_pix after 20 ns;

  ----------------------------------------------------------------------
  -- Dummy Chat Buffer (generates HELLO at line 0)
  ----------------------------------------------------------------------
  process(line_addr, col_addr)
  begin
    if line_addr = "0000" then
      case col_addr is
        when "000000" =>
          char_in <= x"48";   -- H
          user_in <= '0';

        when "000001" =>
          char_in <= x"45";   -- E
          user_in <= '0';

        when "000010" =>
          char_in <= x"4C";   -- L
          user_in <= '0';

        when "000011" =>
          char_in <= x"4C";   -- L
          user_in <= '0';

        when "000100" =>
          char_in <= x"4F";   -- O
          user_in <= '0';

        when others =>
          char_in <= x"20";   -- space
          user_in <= '0';
      end case;

    else
      char_in <= x"20";       -- space
      user_in <= '0';
    end if;
  end process;

  ----------------------------------------------------------------------
  -- VGA Renderer UUT
  ----------------------------------------------------------------------
  UUT: entity work.vga_renderer
    port map(
      clk_pix   => clk_pix,
      resetn    => resetn,
      hsync     => hsync,
      vsync     => vsync,
      red       => red,
      green     => green,
      blue      => blue,
      line_addr => line_addr,
      col_addr  => col_addr,
      char_in   => char_in,
      user_in   => user_in
    );

  ----------------------------------------------------------------------
  -- Reset + Simulation control
  ----------------------------------------------------------------------
  process
  begin
    resetn <= '0';
    wait for 200 ns;
    resetn <= '1';

    -- Simulasikan beberapa frame (2 ms)
    wait for 2 ms;

    wait;
  end process;

end architecture;
