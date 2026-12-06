library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah modul Langkah 2: Parser Keyboard
-- Tugasnya adalah MENGGUNAKAN modul 'ps2_keyboard'
-- dan menerjemahkan 'scan_code' mentah menjadi sinyal 'event'
-- yang akan kita gunakan di logika chat kita.

entity keyboard_parser is
  Port (
    -- Input Global
    clk   : in STD_LOGIC;  -- 100MHz system clock
    reset : in STD_LOGIC;  -- Tombol reset
    
    -- Input Pin dari Board (untuk dilewatkan ke ps2_keyboard)
    ps2_clk  : in STD_LOGIC;
    ps2_data : in STD_LOGIC;
    
    -- Output Event (untuk modul logika Morse kita)
    dot_event         : out STD_LOGIC; -- Tombol '.'
    dash_event        : out STD_LOGIC; -- Tombol '-'
    space_event       : out STD_LOGIC; -- Tombol 'Spasi' (pemisah input morse)
    enter_event       : out STD_LOGIC; -- Tombol 'Enter' (kirim pesan)
    toggle_user_event : out STD_LOGIC; -- Tombol 'Tab' (ganti user A/B)
    toggle_mode_event : out STD_LOGIC  -- Tombol 'F1' (ganti mode ASCII/Morse)
  );
end keyboard_parser;

architecture Behavioral of keyboard_parser is

  -- 1. Deklarasikan Komponen (modul) ps2_keyboard yang kita buat di Langkah 1
  component ps2_keyboard is
    Port (
      clk        : in  STD_LOGIC;
      reset      : in  STD_LOGIC;
      ps2_clk    : in  STD_LOGIC;
      ps2_data   : in  STD_LOGIC;
      scan_code  : out STD_LOGIC_VECTOR(7 downto 0);
      scan_ready : out STD_LOGIC
    );
  end component;
  
  -- 2. Sinyal Internal untuk menghubungkan kedua modul
  -- (Nama diawali 's_' untuk menandakan 'signal')
  signal s_scan_code      : STD_LOGIC_VECTOR(7 downto 0);
  signal s_scan_ready     : STD_LOGIC;
  signal prev_scan_ready  : STD_LOGIC := '0'; -- Register untuk deteksi tepi

begin

  -- 3. Instantiate (pasang) modul ps2_keyboard
  -- Kita beri nama 'ps2_inst' (instance)
  ps2_inst : ps2_keyboard
    port map (
      -- Port di komponen => Sinyal di file ini
      clk        => clk,         -- Hubungkan clk ke clk
      reset      => reset,       -- Hubungkan reset ke reset
      ps2_clk    => ps2_clk,     -- Lewatkan sinyal ps2_clk dari pin
      ps2_data   => ps2_data,    -- Lewatkan sinyal ps2_data dari pin
      scan_code  => s_scan_code, -- Tangkap output scan_code ke sinyal internal
      scan_ready => s_scan_ready -- Tangkap output scan_ready ke sinyal internal
    );

  -- 4. Proses Penerjemah Scan Code
  -- Ini adalah inti dari modul ini: "Kamus" penerjemah
  process(clk, reset)
  begin
    if reset = '1' then
      -- Reset semua output event
      dot_event         <= '0';
      dash_event        <= '0';
      space_event       <= '0';
      enter_event       <= '0';
      toggle_user_event <= '0';
      toggle_mode_event <= '0';
      prev_scan_ready   <= '0';
      
    elsif rising_edge(clk) then
      -- Default: Set event ke '0' di setiap awal clock
      -- Ini memastikan output kita hanya berupa pulsa 1-clock
      dot_event         <= '0';
      dash_event        <= '0';
      space_event       <= '0';
      enter_event       <= '0';
      toggle_user_event <= '0';
      toggle_mode_event <= '0';

      -- Simpan status scan_ready dari clock sebelumnya
      prev_scan_ready <= s_scan_ready;

      -- Deteksi rising edge: 
      -- Jika s_scan_ready BARU saja menyala ('1') dan sebelumnya mati ('0')
      -- Ini untuk memastikan kita hanya memproses 1x per tekanan tombol
      if s_scan_ready = '1' and prev_scan_ready = '0' then
        
        -- Kamus Scan Code (berdasarkan Gambar 2 di PDF-mu Halaman 32)
        case s_scan_code is
          -- Tombol Morse
          when X"49" =>  -- Scan code untuk tombol '.' (titik)
            dot_event <= '1';
            
          when X"4E" =>  -- Scan code untuk tombol '-' (strip)
            dash_event <= '1';
            
          -- Tombol Aksi
          when X"29" =>  -- Scan code untuk 'Spasi' (pemisah huruf di live input)
            space_event <= '1';
            
          when X"5A" =>  -- Scan code untuk 'Enter' (kirim pesan)
            enter_event <= '1';
            
          -- Tombol Fungsi
          when X"0D" =>  -- Scan code untuk 'Tab' (ganti user)
            toggle_user_event <= '1';
            
          when X"05" =>  -- Scan code untuk 'F1' (ganti mode)
            toggle_mode_event <= '1';
            
          when others =>
            null; -- Abaikan semua tombol lain (seperti 'F0' break code, dll)
            
        end case;
      end if;
    end if;
  end process;

end Behavioral;