library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah file Top-Level (Modul Utama)
-- Versi ini siap untuk UJI COBA DI LAB
-- 1. Menampilkan Test Pattern Font di VGA
-- 2. Menyalakan LED selama 0.25 detik saat tombol keyboard ditekan

entity morse_chat is
  Port (
    -- Input Global (dari file .xdc)
    clk   : in  STD_LOGIC;
    reset : in  STD_LOGIC;
    
    -- Input Pin PS/2 (dari file .xdc)
    ps2_clk  : in  STD_LOGIC;
    ps2_data : in  STD_LOGIC;
    
    -- Output LED Debug (dari file .xdc)
    led : out STD_LOGIC_VECTOR(5 downto 0);
    
    -- Output VGA (dari file .xdc)
    vga_r : out STD_LOGIC_VECTOR(3 downto 0);
    vga_g : out STD_LOGIC_VECTOR(3 downto 0);
    vga_b : out STD_LOGIC_VECTOR(3 downto 0);
    vga_hs : out STD_LOGIC;
    vga_vs : out STD_LOGIC
  );
end morse_chat;

architecture Behavioral of morse_chat is

  -- 1. Deklarasi komponen 'keyboard_parser'
  component keyboard_parser is
    Port (
      clk   : in STD_LOGIC;
      reset : in STD_LOGIC;
      ps2_clk  : in STD_LOGIC;
      ps2_data : in STD_LOGIC;
      dot_event         : out STD_LOGIC;
      dash_event        : out STD_LOGIC;
      space_event       : out STD_LOGIC;
      enter_event       : out STD_LOGIC;
      toggle_user_event : out STD_LOGIC;
      toggle_mode_event : out STD_LOGIC
    );
  end component;
  
  -- 2. Deklarasi komponen 'vga_timing'
  component vga_timing is
    Port (
      clk_100mhz : in  STD_LOGIC;
      reset      : in  STD_LOGIC;
      clk_25mhz  : out STD_LOGIC;
      h_sync     : out STD_LOGIC;
      v_sync     : out STD_LOGIC;
      video_on   : out STD_LOGIC;
      pixel_x    : out INTEGER range 0 to 799;
      pixel_y    : out INTEGER range 0 to 524
    );
  end component;
  
  -- 3. Deklarasi komponen 'font_rom' (dari IP Wizard)
  component font_rom is
    Port (
      clka : in  STD_LOGIC;
      ena  : in  STD_LOGIC; 
      addra : in  STD_LOGIC_VECTOR(10 downto 0); -- 11 bits = 2048 depth
      douta : out STD_LOGIC_VECTOR(7 downto 0)   -- 8 bits = 8 width
    );
  end component;

  -- Sinyal untuk Keyboard Parser
  signal s_dot_event         : STD_LOGIC;
  signal s_dash_event        : STD_LOGIC;
  signal s_space_event       : STD_LOGIC;
  signal s_enter_event       : STD_LOGIC;
  signal s_toggle_user_event : STD_LOGIC;
  signal s_toggle_mode_event : STD_LOGIC;

  -- Sinyal untuk VGA Timing
  signal s_clk_25mhz : STD_LOGIC;
  signal s_h_sync    : STD_LOGIC;
  signal s_v_sync    : STD_LOGIC;
  signal s_video_on  : STD_LOGIC;
  signal s_pixel_x   : INTEGER range 0 to 799;
  signal s_pixel_y   : INTEGER range 0 to 524;
  
  -- Sinyal untuk Font ROM
  signal s_font_addr : STD_LOGIC_VECTOR(10 downto 0); 
  signal s_font_data : STD_LOGIC_VECTOR(7 downto 0);
  
  -- Sinyal untuk logika render
  signal s_char_x : INTEGER range 0 to 79; -- 640 / 8 = 80 karakter
  signal s_char_y : INTEGER range 0 to 59; -- 480 / 8 = 60 karakter
  signal s_font_row : INTEGER range 0 to 7; -- baris 0-7 dari font
  signal s_ascii_char : INTEGER range 0 to 255;
  signal s_pixel_bit : INTEGER range 0 to 7; -- bit 0-7 dari data font
  signal s_pixel_on  : STD_LOGIC;
  
  signal s_vga_r : STD_LOGIC_VECTOR(3 downto 0);
  signal s_vga_g : STD_LOGIC_VECTOR(3 downto 0);
  signal s_vga_b : STD_LOGIC_VECTOR(3 downto 0);
  
  -- Sinyal untuk LED Debug Counter (PERBAIKAN)
  constant LED_TIMER_MAX : integer := 25000000; -- Counter 25_000_000 / 100MHz = 0.25 detik
  
  -- PERBAIKAN: Mendefinisikan tipe array kustom untuk led_timer
  type t_led_timer_array is array (5 downto 0) of integer range 0 to LED_TIMER_MAX;
  signal led_timer : t_led_timer_array := (others => 0);

begin

  -- 1. Instantiate (pasang) modul 'keyboard_parser'
  parser_inst : keyboard_parser
    port map (
      clk               => clk,
      reset             => reset,
      ps2_clk           => ps2_clk,
      ps2_data          => ps2_data,
      dot_event         => s_dot_event,
      dash_event        => s_dash_event,
      space_event       => s_space_event,
      enter_event       => s_enter_event,
      toggle_user_event => s_toggle_user_event,
      toggle_mode_event => s_toggle_mode_event
    );

  -- 2. Instantiate (pasang) modul 'vga_timing'
  timing_inst : vga_timing
    port map (
      clk_100mhz => clk,
      reset      => reset,
      clk_25mhz  => s_clk_25mhz,
      h_sync     => s_h_sync,
      v_sync     => s_v_sync,
      video_on   => s_video_on,
      pixel_x    => s_pixel_x,
      pixel_y    => s_pixel_y
    );
    
  -- 3. Instantiate (pasang) modul 'font_rom'
  font_inst : font_rom
    port map (
      clka  => clk, 
      ena   => '1', -- Selalu aktifkan ROM
      addra => s_font_addr,
      douta => s_font_data
    );

  -- 4. Bagian Debugging: Logika LED Timer (Kodenya sama, tapi tipenya sudah benar)
  process(clk, reset)
  begin
    if reset = '1' then
      led_timer <= (others => 0);
      led <= (others => '0');
    elsif rising_edge(clk) then
      -- Logika untuk LED 0 (dot_event)
      if s_dot_event = '1' then
        led_timer(0) <= LED_TIMER_MAX; -- Set timer
      elsif led_timer(0) > 0 then
        led_timer(0) <= led_timer(0) - 1; -- Hitung mundur
      end if;
      
      -- Logika untuk LED 1 (dash_event)
      if s_dash_event = '1' then
        led_timer(1) <= LED_TIMER_MAX;
      elsif led_timer(1) > 0 then
        led_timer(1) <= led_timer(1) - 1;
      end if;

      -- Logika untuk LED 2 (space_event)
      if s_space_event = '1' then
        led_timer(2) <= LED_TIMER_MAX;
      elsif led_timer(2) > 0 then
        led_timer(2) <= led_timer(2) - 1;
      end if;

      -- Logika untuk LED 3 (enter_event)
      if s_enter_event = '1' then
        led_timer(3) <= LED_TIMER_MAX;
      elsif led_timer(3) > 0 then
        led_timer(3) <= led_timer(3) - 1;
      end if;

      -- Logika untuk LED 4 (toggle_user_event)
      if s_toggle_user_event = '1' then
        led_timer(4) <= LED_TIMER_MAX;
      elsif led_timer(4) > 0 then
        led_timer(4) <= led_timer(4) - 1;
      end if;

      -- Logika untuk LED 5 (toggle_mode_event)
      if s_toggle_mode_event = '1' then
        led_timer(5) <= LED_TIMER_MAX;
      elsif led_timer(5) > 0 then
        led_timer(5) <= led_timer(5) - 1;
      end if;

      -- Nyalakan LED jika timer-nya masih berjalan
      for i in 0 to 5 loop
        if led_timer(i) > 0 then
          led(i) <= '1';
        else
          led(i) <= '0';
        end if;
      end loop;
      
    end if;
  end process;
  
  -- 5. Logika Render Test Pattern
  
  -- Alamat kolom karakter (0-79)
  s_char_x <= s_pixel_x / 8;
  -- Alamat baris karakter (0-59)
  s_char_y <= s_pixel_y / 8;
  -- Baris piksel di dalam karakter (0-7)
  s_font_row <= s_pixel_y mod 8;
  -- Bit piksel di dalam baris 8-bit (7-0, dari kiri ke kanan)
  s_pixel_bit <= s_pixel_x mod 8;
  
  -- TEST PATTERN: Tampilkan semua karakter
  s_ascii_char <= (s_char_y * 32 + s_char_x) mod 256;
  
  -- Hitung alamat ROM 11-bit:
  s_font_addr <= std_logic_vector(to_unsigned(s_ascii_char, 8) & to_unsigned(s_font_row, 3));
  
  -- Tentukan apakah piksel saat ini 'on' atau 'off'
  s_pixel_on <= s_font_data(7 - s_pixel_bit);
  
  -- Proses untuk mengatur output VGA
  process(s_video_on, s_pixel_on)
  begin
    if s_video_on = '1' then
      if s_pixel_on = '1' then
        s_vga_r <= (others => '1'); -- Teks (Putih)
        s_vga_g <= (others => '1');
        s_vga_b <= (others => '1'); 
      else
        s_vga_r <= (others => '0'); -- Latar (Hitam)
        s_vga_g <= (others => '0');
        s_vga_b <= (others => '0');
      end if;
    else
      s_vga_r <= "0000"; -- Area Blanking (Hitam)
      s_vga_g <= "0000";
      s_vga_b <= "0000";
    end if;
  end process;

  -- 6. Hubungkan sinyal ke Port Output Fisik
  vga_r  <= s_vga_r;
  vga_g  <= s_vga_g;
  vga_b  <= s_vga_b;
  vga_hs <= s_h_sync;
  vga_vs <= s_v_sync;

end Behavioral;