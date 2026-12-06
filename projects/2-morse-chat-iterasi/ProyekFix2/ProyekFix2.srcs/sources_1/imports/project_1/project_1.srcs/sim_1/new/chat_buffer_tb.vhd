----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 09:51:04
-- Design Name: 
-- Module Name: chat_buffer_tb - Behavioral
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

entity chat_buffer_tb is
end entity;

architecture tb of chat_buffer_tb is

  constant MAX_LINES : integer := 4;
  constant LINE_LEN  : integer := 16;

  signal clk        : std_logic := '0';
  signal resetn     : std_logic := '0';

  signal write_line : std_logic := '0';
  signal user_id    : std_logic := '0';
  signal char_in    : std_logic_vector(7 downto 0) := (others=>'0');
  signal char_wr    : std_logic := '0';

  signal line_select : integer range 0 to MAX_LINES-1 := 0;
  signal col_select  : integer range 0 to LINE_LEN-1 := 0;
  signal char_out    : std_logic_vector(7 downto 0);
  signal user_out    : std_logic;

begin

  clk <= not clk after 10 ns;

  uut: entity work.chat_buffer
    generic map (
      MAX_LINES => MAX_LINES,
      LINE_LEN  => LINE_LEN
    )
    port map (
      clk        => clk,
      resetn     => resetn,
      write_line => write_line,
      user_id    => user_id,
      char_in    => char_in,
      char_wr    => char_wr,
      line_select => line_select,
      col_select  => col_select,
      char_out    => char_out,
      user_out    => user_out
    );

  process
  begin
    resetn <= '0';
    wait for 50 ns;
    resetn <= '1';

    ------------------------------------------------
    -- Write "HELLO" by User A (user_id='0')
    ------------------------------------------------
    user_id <= '0';

    char_in <= x"48"; char_wr <= '1'; wait for 20 ns; char_wr <= '0'; wait for 20 ns; -- H
    char_in <= x"45"; char_wr <= '1'; wait for 20 ns; char_wr <= '0'; wait for 20 ns; -- E
    char_in <= x"4C"; char_wr <= '1'; wait for 20 ns; char_wr <= '0'; wait for 20 ns; -- L
    char_in <= x"4C"; char_wr <= '1'; wait for 20 ns; char_wr <= '0'; wait for 20 ns; -- L
    char_in <= x"4F"; char_wr <= '1'; wait for 20 ns; char_wr <= '0'; wait for 20 ns; -- O

    write_line <= '1';
    wait for 20 ns;
    write_line <= '0';

    ------------------------------------------------
    -- Read back line 0
    ------------------------------------------------
    line_select <= 0;
    for i in 0 to 4 loop
      col_select <= i;
      wait for 20 ns;
    end loop;

    wait;
  end process;

end architecture;
