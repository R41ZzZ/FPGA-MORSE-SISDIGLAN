----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.11.2025 09:51:04
-- Design Name: 
-- Module Name: ps2_receiver_tb - Behavioral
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

entity ps2_receiver_tb is
end;

architecture tb of ps2_receiver_tb is

  signal clk        : std_logic := '0';
  signal resetn     : std_logic := '0';
  signal ps2_clk    : std_logic := '1';
  signal ps2_data   : std_logic := '1';
  signal data_out   : std_logic_vector(7 downto 0);
  signal data_ready : std_logic;

  constant T : time := 20 ns;

  -- procedure untuk mengirim satu scan-code PS/2
  procedure send_ps2_scancode(signal ps2_clk, ps2_data : out std_logic;
                              code : in std_logic_vector(7 downto 0)) is
    variable p : std_logic := '1';  -- parity
  begin
    -- hitung parity (odd parity)
    for i in 0 to 7 loop
      p := p xor code(i);
    end loop;

    -- start bit
    ps2_data <= '0';
    wait for T;
    ps2_clk <= '0'; wait for T; ps2_clk <= '1'; wait for T;

    -- 8 data bit
    for i in 0 to 7 loop
      ps2_data <= code(i);
      ps2_clk <= '0'; wait for T;
      ps2_clk <= '1'; wait for T;
    end loop;

    -- parity
    ps2_data <= not p;
    ps2_clk <= '0'; wait for T;
    ps2_clk <= '1'; wait for T;

    -- stop bit
    ps2_data <= '1';
    ps2_clk <= '0'; wait for T;
    ps2_clk <= '1'; wait for T;
  end procedure;

begin
  clk <= not clk after 10 ns;

  UUT: entity work.ps2_receiver
    port map(
      clk        => clk,
      resetn     => resetn,
      ps2_clk    => ps2_clk,
      ps2_data   => ps2_data,
      data_out   => data_out,
      data_ready => data_ready
    );

  process
  begin
    resetn <= '0'; wait for 50 ns;
    resetn <= '1'; wait for 50 ns;

    -- kirim scan code 0x1C (huruf 'A')
    send_ps2_scancode(ps2_clk, ps2_data, x"1C");
    wait for 100 ns;

    -- kirim scan code 0x32 (huruf 'B')
    send_ps2_scancode(ps2_clk, ps2_data, x"32");
    wait;

  end process;

end architecture;
