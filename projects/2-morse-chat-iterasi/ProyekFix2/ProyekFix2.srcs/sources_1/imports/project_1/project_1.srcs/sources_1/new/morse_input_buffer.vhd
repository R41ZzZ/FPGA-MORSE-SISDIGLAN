----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 09:26:38
-- Design Name: 
-- Module Name: morse_input_buffer - Behavioral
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

entity morse_input_buffer is
    port(
        clk      : in  std_logic;
        resetn   : in  std_logic;
        in_dot   : in  std_logic;   -- from scan_to_ascii
        in_dash  : in  std_logic;
        clear    : in  std_logic;   -- asserted when ENTER is pressed
        out_data : out std_logic_vector(7 downto 0); -- binary pattern
        out_len  : out integer range 0 to 7
    );
end entity;

architecture rtl of morse_input_buffer is
    signal buff  : std_logic_vector(7 downto 0) := (others=>'0');
    signal len   : integer range 0 to 7 := 0;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if resetn = '0' then
                buff <= (others=>'0');
                len  <= 0;

            elsif clear = '1' then
                buff <= (others=>'0');
                len  <= 0;

            else
                if in_dot = '1' and len < 7 then
                    buff(len) <= '0';
                    len <= len + 1;
                elsif in_dash = '1' and len < 7 then
                    buff(len) <= '1';
                    len <= len + 1;
                end if;
            end if;
        end if;
    end process;

    out_data <= buff;
    out_len  <= len;
end architecture;

