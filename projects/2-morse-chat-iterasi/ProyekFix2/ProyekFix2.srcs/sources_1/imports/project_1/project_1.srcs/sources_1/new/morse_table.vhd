----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 09:26:38
-- Design Name: 
-- Module Name: morse_table - Behavioral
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
library IEEE; use IEEE.STD_LOGIC_1164.ALL; use IEEE.NUMERIC_STD.ALL;

entity morse_table is
  port (
    key : in std_logic_vector(7 downto 0); -- encoded length+pattern e.g. (len:3) & pattern up to 5 bits
    ascii_out : out std_logic_vector(7 downto 0)
  );
end entity;

architecture rtl of morse_table is
begin
  process(key)
  begin
    ascii_out <= x"3F"; -- '?' unknown
    case key is
      -- encoding: key(7 downto 5) = length (1..5), key(4 downto 0) = pattern with MSB first
      -- A = .- => len=2 pattern = 01 (msb-first) => key = (2<<5) | "00001" = b'0100001 = 0x21
      when x"21" => ascii_out <= x"41"; -- 'A'
      when x"12" => ascii_out <= x"42"; -- example for B ( -... ) => len=4 pattern=1000 -> encode accordingly
      -- ... lengkapkan semua A-Z (standar Morse)
      when others => ascii_out <= x"3F";
    end case;
  end process;
end rtl;

