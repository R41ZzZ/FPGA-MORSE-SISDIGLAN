----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 09:51:04
-- Design Name: 
-- Module Name: ascii_decoder_tb - Behavioral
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

entity ascii_decoder_tb is
end;

architecture tb of ascii_decoder_tb is
  signal morse_code : std_logic_vector(7 downto 0) := (others=>'0');
  signal ascii_out  : std_logic_vector(7 downto 0);

begin
  UUT: entity work.ascii_decoder
    port map(
      morse_code => morse_code,
      ascii_out  => ascii_out
    );

  process
  begin
    -- .-  → A
    morse_code <= "00000001";  -- contoh (Anda sesuaikan)
    wait for 50 ns;

    -- -... → B
    morse_code <= "00000010";
    wait for 50 ns;

    -- -.-. → C
    morse_code <= "00000011";
    wait for 50 ns;

    wait;
  end process;

end architecture;

