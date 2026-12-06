----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 09:26:38
-- Design Name: 
-- Module Name: char_buffer - Behavioral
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

entity char_buffer is
    generic (
        SIZE : integer := 256
    );
    port(
        clk      : in  std_logic;
        resetn   : in  std_logic;
        write_en : in  std_logic;
        data_in  : in  std_logic_vector(7 downto 0);
        read_en  : in  std_logic;
        data_out : out std_logic_vector(7 downto 0);
        empty    : out std_logic;
        full     : out std_logic
    );
end entity;

architecture rtl of char_buffer is
    type ram_type is array(0 to SIZE-1) of std_logic_vector(7 downto 0);
    signal ram : ram_type := (others=>(others=>'0'));
    signal wr_ptr : integer range 0 to SIZE-1 := 0;
    signal rd_ptr : integer range 0 to SIZE-1 := 0;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if resetn='0' then
                wr_ptr <= 0;
                rd_ptr <= 0;

            else
                if write_en='1' and full='0' then
                    ram(wr_ptr) <= data_in;
                    wr_ptr <= (wr_ptr + 1) mod SIZE;
                end if;

                if read_en='1' and empty='0' then
                    data_out <= ram(rd_ptr);
                    rd_ptr <= (rd_ptr + 1) mod SIZE;
                end if;
            end if;
        end if;
    end process;

    empty <= '1' when wr_ptr = rd_ptr else '0';
    full  <= '1' when ((wr_ptr + 1) mod SIZE) = rd_ptr else '0';
end architecture;

