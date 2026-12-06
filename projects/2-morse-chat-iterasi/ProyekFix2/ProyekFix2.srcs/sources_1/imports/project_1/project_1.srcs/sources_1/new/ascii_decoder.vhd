----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 09:55:25
-- Design Name: 
-- Module Name: ascii_decoder - Behavioral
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

entity ascii_decoder is
  port (
    morse_code : in  std_logic_vector(7 downto 0); -- [7:5]=len, [4:0]=pattern (bit0 = first symbol)
    ascii_out  : out std_logic_vector(7 downto 0)  -- ASCII A-Z or '?' = 0x3F
  );
end entity;

architecture rtl of ascii_decoder is
begin
  process(morse_code)
  begin
    -- default unknown
    ascii_out <= x"3F"; -- '?'

    case morse_code is
      -- length=1
      when x"20" => ascii_out <= x"45"; -- E (.)
      when x"21" => ascii_out <= x"54"; -- T (-)

      -- length=2
      when x"40" => ascii_out <= x"49"; -- I (..)
      when x"41" => ascii_out <= x"4E"; -- N (-.)
      when x"42" => ascii_out <= x"41"; -- A (.-)
      when x"43" => ascii_out <= x"4D"; -- M (--)

      -- length=3
      when x"60" => ascii_out <= x"53"; -- S (...)
      when x"61" => ascii_out <= x"44"; -- D (-..)
      when x"62" => ascii_out <= x"52"; -- R (.-.)
      when x"63" => ascii_out <= x"47"; -- G (--.)
      when x"64" => ascii_out <= x"55"; -- U (..-)
      when x"65" => ascii_out <= x"4B"; -- K (-.-)
      when x"66" => ascii_out <= x"57"; -- W (.--)
      when x"67" => ascii_out <= x"4F"; -- O (---)

      -- length=4
      when x"80" => ascii_out <= x"48"; -- H (....)
      when x"81" => ascii_out <= x"42"; -- B (-...)
      when x"82" => ascii_out <= x"4C"; -- L (.-..)
      when x"83" => ascii_out <= x"5A"; -- Z (--..)
      when x"84" => ascii_out <= x"46"; -- F (..-.)
      when x"85" => ascii_out <= x"43"; -- C (-.-.)
      when x"86" => ascii_out <= x"50"; -- P (.--.)
      when x"88" => ascii_out <= x"56"; -- V (...-)
      when x"89" => ascii_out <= x"58"; -- X (-..-)
      when x"8B" => ascii_out <= x"51"; -- Q (--.-)
      when x"8D" => ascii_out <= x"59"; -- Y (-.--)
      when x"8E" => ascii_out <= x"4A"; -- J (.---)

      when others =>
        ascii_out <= x"3F"; -- unknown
    end case;
  end process;
end architecture;

