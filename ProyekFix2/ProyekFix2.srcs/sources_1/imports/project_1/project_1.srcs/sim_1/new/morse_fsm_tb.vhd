----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 09:51:04
-- Design Name: 
-- Module Name: morse_fsm_tb - Behavioral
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

entity morse_fsm_tb is
end entity;

architecture tb of morse_fsm_tb is

  signal clk       : std_logic := '0';
  signal resetn    : std_logic := '0';
  signal dot       : std_logic := '0';
  signal dash      : std_logic := '0';
  signal space     : std_logic := '0';
  signal submit    : std_logic := '0';
  signal ascii_out : std_logic_vector(7 downto 0);
  signal valid_out : std_logic;

begin

  clk <= not clk after 10 ns;

  uut: entity work.morse_fsm
    port map (
      clk       => clk,
      resetn    => resetn,
      dot       => dot,
      dash      => dash,
      space     => space,
      submit    => submit,
      ascii_out => ascii_out,
      valid_out => valid_out
    );

  process
  begin
    --------------------------------------------------------
    -- Reset
    --------------------------------------------------------
    resetn <= '0';
    wait for 50 ns;
    resetn <= '1';
    wait for 20 ns;

    --------------------------------------------------------
    -- Test 1: Morse ".-" → huruf 'A'
    --------------------------------------------------------

    -- DOT (.)
    dot <= '1';  wait for 20 ns;
    dot <= '0';  wait for 20 ns;

    -- SPACE
    space <= '1'; wait for 20 ns;
    space <= '0'; wait for 20 ns;

    -- DASH (-)
    dash <= '1'; wait for 20 ns;
    dash <= '0'; wait for 20 ns;

    -- ENTER
    submit <= '1'; wait for 20 ns;
    submit <= '0'; wait for 100 ns;

    --------------------------------------------------------
    -- Test 2: Morse "-..." → huruf 'B'
    --------------------------------------------------------

    -- DASH
    dash <= '1'; wait for 20 ns;
    dash <= '0'; wait for 20 ns;

    -- SPACE
    space <= '1'; wait for 20 ns;
    space <= '0'; wait for 20 ns;

    -- DOT
    dot <= '1'; wait for 20 ns;
    dot <= '0'; wait for 20 ns;

    -- DOT
    dot <= '1'; wait for 20 ns;
    dot <= '0'; wait for 20 ns;

    -- DOT
    dot <= '1'; wait for 20 ns;
    dot <= '0'; wait for 20 ns;

    submit <= '1'; wait for 20 ns;
    submit <= '0';

    wait;
  end process;

end architecture;

