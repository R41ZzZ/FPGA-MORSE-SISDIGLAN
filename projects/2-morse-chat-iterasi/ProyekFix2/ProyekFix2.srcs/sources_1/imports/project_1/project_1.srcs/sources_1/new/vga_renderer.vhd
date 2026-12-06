-- vga_renderer.vhd (FINAL FIXED VERSION - CLEAN, SYNTHESIZABLE)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity vga_renderer is
  generic (
    H_VISIBLE    : integer := 640;
    V_VISIBLE    : integer := 480;
    H_FRONT      : integer := 16;
    H_SYNC       : integer := 96;
    H_BACK       : integer := 48;
    V_FRONT      : integer := 10;
    V_SYNC       : integer := 2;
    V_BACK       : integer := 33;

    CHAR_W       : integer := 8;
    CHAR_H       : integer := 8;

    COLUMNS      : integer := 80; 
    ROWS         : integer := 60;

    MAX_LINES    : integer := 16;
    LINE_LEN     : integer := 64;

    LINE_ADDR_W  : integer := 4;
    COL_ADDR_W   : integer := 6
  );
  port(
    clk_pix   : in  std_logic;
    resetn    : in  std_logic;

    hsync     : out std_logic;
    vsync     : out std_logic;
    red       : out std_logic_vector(3 downto 0);
    green     : out std_logic_vector(3 downto 0);
    blue      : out std_logic_vector(3 downto 0);

    line_addr : out std_logic_vector(LINE_ADDR_W-1 downto 0);
    col_addr  : out std_logic_vector(COL_ADDR_W-1 downto 0);

    char_in   : in  std_logic_vector(7 downto 0);
    user_in   : in  std_logic
  );
end entity;

architecture rtl of vga_renderer is

  constant H_TOTAL : integer := H_VISIBLE + H_FRONT + H_SYNC + H_BACK;
  constant V_TOTAL : integer := V_VISIBLE + V_FRONT + V_SYNC + V_BACK;

  signal h_count : integer range 0 to H_TOTAL-1 := 0;
  signal v_count : integer range 0 to V_TOTAL-1 := 0;

  signal visible : std_logic := '0';
  signal pix_x   : integer := 0;
  signal pix_y   : integer := 0;

  signal cell_x  : integer := 0;
  signal cell_y  : integer := 0;

  signal row_in_char : integer := 0;
  signal col_in_char : integer := 0;

  signal font_bitmap : std_logic_vector(7 downto 0);

  function to_slv(val : integer; width : integer) return std_logic_vector is
  begin
    return std_logic_vector(to_unsigned(val, width));
  end function;

  constant COLOR_BG : std_logic_vector(3 downto 0) := "0000";
  constant COLOR_TEXT : std_logic_vector(3 downto 0) := "1111";

  constant BUB_A_R : std_logic_vector(3 downto 0) := "0011";
  constant BUB_A_G : std_logic_vector(3 downto 0) := "1011";
  constant BUB_A_B : std_logic_vector(3 downto 0) := "1111";

  constant BUB_B_R : std_logic_vector(3 downto 0) := "1010";
  constant BUB_B_G : std_logic_vector(3 downto 0) := "1010";
  constant BUB_B_B : std_logic_vector(3 downto 0) := "1010";

begin

  font_inst: entity work.font8x8
    port map(chr => char_in, row => row_in_char, bitmap => font_bitmap);

  process(clk_pix)
  begin
    if rising_edge(clk_pix) then
      if resetn = '0' then
        h_count <= 0;
        v_count <= 0;
      else
        if h_count = H_TOTAL-1 then
          h_count <= 0;
          if v_count = V_TOTAL-1 then
            v_count <= 0;
          else
            v_count <= v_count + 1;
          end if;
        else
          h_count <= h_count + 1;
        end if;
      end if;
    end if;
  end process;

  hsync <= '0' when (h_count >= H_VISIBLE + H_FRONT and h_count < H_VISIBLE + H_FRONT + H_SYNC) else '1';
  vsync <= '0' when (v_count >= V_VISIBLE + V_FRONT and v_count < V_VISIBLE + V_FRONT + V_SYNC) else '1';

  visible <= '1' when (h_count < H_VISIBLE and v_count < V_VISIBLE) else '0';

  pix_x <= h_count;
  pix_y <= v_count;

  process(clk_pix)
  begin
    if rising_edge(clk_pix) then
      if resetn = '0' then
        cell_x <= 0;
        cell_y <= 0;
      else
        if visible = '1' then
          cell_x <= pix_x / CHAR_W;
          cell_y <= pix_y / CHAR_H;

          col_in_char <= pix_x mod CHAR_W;
          row_in_char <= pix_y mod CHAR_H;
        end if;
      end if;
    end if;
  end process;

  line_addr <= to_slv(cell_y, LINE_ADDR_W);
  col_addr  <= to_slv(cell_x, COL_ADDR_W);

  process(clk_pix)
    variable bit_index : integer;
    variable font_bit  : std_logic := '0';
  begin
    if rising_edge(clk_pix) then
      if visible = '1' then
        bit_index := 7 - col_in_char;
        if bit_index >= 0 and bit_index <= 7 then
          font_bit := font_bitmap(bit_index);
        else
          font_bit := '0';
        end if;

        if char_in /= x"20" then
          if user_in = '0' then
            red   <= BUB_A_R;
            green <= BUB_A_G;
            blue  <= BUB_A_B;
          else
            red   <= BUB_B_R;
            green <= BUB_B_G;
            blue  <= BUB_B_B;
          end if;

          if font_bit = '1' then
            red   <= COLOR_TEXT;
            green <= COLOR_TEXT;
            blue  <= COLOR_TEXT;
          end if;
        else
          if font_bit = '1' then
            red   <= COLOR_TEXT;
            green <= COLOR_TEXT;
            blue  <= COLOR_TEXT;
          else
            red   <= COLOR_BG;
            green <= COLOR_BG;
            blue  <= COLOR_BG;
          end if;
        end if;
      else
        red <= COLOR_BG;
        green <= COLOR_BG;
        blue <= COLOR_BG;
      end if;
    end if;
  end process;

end architecture;
