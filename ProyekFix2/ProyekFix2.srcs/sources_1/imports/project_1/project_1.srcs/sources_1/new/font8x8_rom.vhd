----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 09:26:38
-- Design Name: 
-- Module Name: font8x8_rom - Behavioral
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
entity font8x8 is
  port (
    chr : in std_logic_vector(7 downto 0);
    row : in integer range 0 to 7;
    bitmap : out std_logic_vector(7 downto 0)
  );
end entity;

architecture rom of font8x8 is
begin
  process(chr, row)
  begin
    bitmap <= (others=>'0');
    if chr = x"20" then -- space
      bitmap <= x"00";
    elsif chr = x"41" then -- 'A'
      case row is
        when 0 => bitmap <= "00011000";
        when 1 => bitmap <= "00100100";
        when 2 => bitmap <= "01000010";
        when 3 => bitmap <= "01000010";
        when 4 => bitmap <= "01111110";
        when 5 => bitmap <= "01000010";
        when 6 => bitmap <= "01000010";
        when 7 => bitmap <= "01000010";
        when others => bitmap <= (others=>'0');
      end case;
    elsif chr = x"42" then -- 'B' (example)
      case row is
        when 0 => bitmap <= "01111100";
        when 1 => bitmap <= "01000010";
        when 2 => bitmap <= "01000010";
        when 3 => bitmap <= "01111100";
        when 4 => bitmap <= "01000010";
        when 5 => bitmap <= "01000010";
        when 6 => bitmap <= "01000010";
        when 7 => bitmap <= "01111100";
        when others => bitmap <= (others=>'0');
      end case;
    end if;
  end process;
end rom;
