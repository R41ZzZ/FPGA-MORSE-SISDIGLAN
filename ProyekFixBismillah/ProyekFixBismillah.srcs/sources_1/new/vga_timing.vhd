library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity vga_timing is
  Port (
    clk_100mhz : in  STD_LOGIC; -- Input clock utama
    reset      : in  STD_LOGIC;
    
    -- Output Timing
    clk_25mhz  : out STD_LOGIC; -- Clock untuk piksel
    h_sync     : out STD_LOGIC; -- Sinyal Horizontal Sync
    v_sync     : out STD_LOGIC; -- Sinyal Vertical Sync
    video_on   : out STD_LOGIC; -- '1' jika kita di dalam area gambar (640x480)
    
    -- Output Koordinat
    pixel_x    : out INTEGER range 0 to 800-1; -- Counter horizontal (termasuk blanking)
    pixel_y    : out INTEGER range 0 to 525-1  -- Counter vertical (termasuk blanking)
  );
end vga_timing;

architecture Behavioral of vga_timing is

  -- Konstanta Timing untuk 640x480 @ 60 Hz (Pixel Clock 25MHz)
  constant C_H_VISIBLE : integer := 640;
  constant C_H_FRONT   : integer := 16;
  constant C_H_SYNC    : integer := 96;
  constant C_H_BACK    : integer := 48;
  constant C_H_TOTAL   : integer := C_H_VISIBLE + C_H_FRONT + C_H_SYNC + C_H_BACK; -- 800
  
  constant C_V_VISIBLE : integer := 480;
  constant C_V_FRONT   : integer := 10;
  constant C_V_SYNC    : integer := 2;
  constant C_V_BACK    : integer := 33;
  constant C_V_TOTAL   : integer := C_V_VISIBLE + C_V_FRONT + C_V_SYNC + C_V_BACK; -- 525

  -- Sinyal internal untuk counter
  signal h_count : integer range 0 to C_H_TOTAL - 1 := 0;
  signal v_count : integer range 0 to C_V_TOTAL - 1 := 0;
  
  -- Sinyal untuk pixel clock 25MHz (100MHz / 4)
  signal div_cnt       : unsigned(1 downto 0) := "00";
  signal s_clk_25mhz   : STD_LOGIC := '0'; -- Sinyal clock 25MHz internal
  signal prev_clk_bit : STD_LOGIC := '0'; -- PERBAIKAN: Sinyal untuk deteksi tepi

begin

  -- Proses 1: Clock Divider (100MHz -> 25MHz)
  process(clk_100mhz, reset)
  begin
    if reset = '1' then
      div_cnt <= "00";
      s_clk_25mhz <= '0';
      prev_clk_bit <= '0'; -- PERBAIKAN: Reset sinyal deteksi
    elsif rising_edge(clk_100mhz) then
      div_cnt <= div_cnt + 1;
      s_clk_25mhz <= div_cnt(1); 
      prev_clk_bit <= div_cnt(1); -- PERBAIKAN: Simpan nilai bit clock sebelumnya
    end if;
  end process;
  
  -- Berikan output clock piksel
  clk_25mhz <= s_clk_25mhz;

  -- Proses 2: Counter Horizontal dan Vertikal
  process(clk_100mhz, reset)
  begin
    if reset = '1' then
      h_count <= 0;
      v_count <= 0;
    elsif rising_edge(clk_100mhz) then
      
      -- PERBAIKAN: Deteksi tepi naik dari clock 25MHz
      if div_cnt(1) = '1' and prev_clk_bit = '0' then 
        
        -- Counter Horizontal (piksel per baris)
        if h_count = C_H_TOTAL - 1 then
          h_count <= 0;
          -- Counter Vertikal (baris per frame)
          if v_count = C_V_TOTAL - 1 then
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

  -- Proses 3: Logika Kombinasional untuk Sinyal Output
  h_sync <= '0' when (h_count >= C_H_VISIBLE + C_H_FRONT) and (h_count < C_H_VISIBLE + C_H_FRONT + C_H_SYNC)
            else '1';
            
  -- PERBAIKAN: Typo C_V_VISIBLE ganda dihilangkan
  v_sync <= '0' when (v_count >= C_V_VISIBLE + C_V_FRONT) and (v_count < C_V_VISIBLE + C_V_FRONT + C_V_SYNC)
            else '1';
            
  video_on <= '1' when (h_count < C_H_VISIBLE) and (v_count < C_V_VISIBLE)
              else '0';

  -- Berikan output counter untuk modul lain
  pixel_x <= h_count;
  pixel_y <= v_count;

end Behavioral;