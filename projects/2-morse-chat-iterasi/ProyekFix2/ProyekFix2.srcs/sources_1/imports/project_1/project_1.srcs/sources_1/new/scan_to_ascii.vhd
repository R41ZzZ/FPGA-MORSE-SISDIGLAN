library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity scan_to_ascii is
  port (
    scan_code : in  std_logic_vector(7 downto 0);
    make      : in  std_logic; -- 1 for make (press), 0 for break (release)
    ascii_out : out std_logic_vector(7 downto 0);
    valid     : out std_logic
  );
end entity;

architecture rtl of scan_to_ascii is
begin
  process(scan_code, make)
  begin
    ascii_out <= x"00";
    valid <= '0';
    if make = '1' then
      case scan_code is
        -- letters (PS/2 Set 2 / as in the ppt mapping). 
        -- Example values (adjust to exact scan set in your PS2 slides):
        when x"1C" => ascii_out <= x"61"; valid <= '1'; -- 'a' (make for A in many sets)
        when x"32" => ascii_out <= x"62"; valid <= '1'; -- 'b'
        when x"21" => ascii_out <= x"63"; valid <= '1'; -- 'c'
        -- ... lengkapkan A..Z mapping sesuai ps2 pdf
        -- Special keys:
        when x"49" => ascii_out <= x"2E"; valid <= '1'; -- '.' key (dot)
        when x"4E" => ascii_out <= x"2D"; valid <= '1'; -- '-' key (dash)
        when x"0D" => ascii_out <= x"09"; valid <= '1'; -- TAB -> ASCII 0x09
        when x"06" => ascii_out <= x"F2"; valid <= '1'; -- F2 -> special code 0xF2
        when x"5A" => ascii_out <= x"0D"; valid <= '1'; -- ENTER -> CR
        when x"29" => ascii_out <= x"20"; valid <= '1'; -- SPACE
        when others => null;
      end case;
    end if;
  end process;
end rtl;
