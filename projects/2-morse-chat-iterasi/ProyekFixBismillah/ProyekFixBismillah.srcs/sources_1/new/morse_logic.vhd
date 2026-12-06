library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah Langkah 11: "OTAK" PROYEK (VERSI LENGKAP & DIPERBAIKI)
-- Modul ini adalah Finite State Machine (FSM) yang mengelola:
-- 1. Siapa user yang aktif (A/B)
-- 2. Mode tampilan (ASCII/Morse)
-- 3. Buffer morse yang sedang diketik (misal: "....")
-- 4. Konversi Morse ke ASCII saat 'Spasi' ditekan
-- 5. Penulisan ke VRAM dan CRAM
-- 6. Scrolling

entity morse_logic is
  Port (
    -- Input Global
    clk   : in  STD_LOGIC; -- Clock 100MHz
    reset : in  STD_LOGIC; -- Active Low (C12)
    
    -- Input Event dari keyboard_parser
    dot_event         : in  STD_LOGIC;
    dash_event        : in  STD_LOGIC;
    space_event       : in  STD_LOGIC; -- Pemisah huruf
    enter_event       : in  STD_LOGIC; -- Kirim pesan / pemisah kata
    toggle_user_event : in  STD_LOGIC; -- Ganti User
    toggle_mode_event : in  STD_LOGIC; -- Ganti Mode Tampilan
    
    -- Output ke VRAM (Port A - Tulis)
    vram_clk_a  : out STD_LOGIC;
    vram_ena_a  : out STD_LOGIC;
    vram_wea_a  : out STD_LOGIC_VECTOR(0 downto 0); -- '1' untuk menulis
    vram_addr_a : out STD_LOGIC_VECTOR(11 downto 0); -- Alamat 12-bit (4096)
    vram_data_a : out STD_LOGIC_VECTOR(7 downto 0);  -- Data ASCII 8-bit
    
    -- Output ke CRAM (Port A - Tulis)
    cram_clk_a  : out STD_LOGIC;
    cram_ena_a  : out STD_LOGIC;
    cram_wea_a  : out STD_LOGIC_VECTOR(0 downto 0); -- '1' untuk menulis
    cram_addr_a : out STD_LOGIC_VECTOR(11 downto 0); -- Alamat 12-bit (4096)
    cram_data_a : out STD_LOGIC_VECTOR(2 downto 0);  -- Data ID Warna 3-bit
    
    -- Output Status (untuk dibaca oleh morse_chat / VGA)
    current_user_out      : out STD_LOGIC; -- '0' = A, '1' = B
    current_mode_out      : out STD_LOGIC; -- '0' = ASCII, '1' = Morse
    scroll_offset_out     : out INTEGER range 0 to 4095; -- Untuk scrolling
    live_morse_buffer_out : out STD_LOGIC_VECTOR(5 downto 0); -- Morse yg sedang diketik
    live_morse_length_out : out INTEGER range 0 to 6
  );
end morse_logic;

architecture Behavioral of morse_logic is

  -- Konstanta
  constant SCREEN_WIDTH        : integer := 80;
  constant CHAT_HISTORY_HEIGHT : integer := 29; -- 29 baris untuk histori
  constant STATUS_BAR_LINE     : integer := 29; -- Baris ke-29 (terakhir)
  
  constant ASCII_SPACE : std_logic_vector(7 downto 0) := X"20";
  constant ASCII_NULL  : std_logic_vector(7 downto 0) := X"00";
  constant ASCII_DOT   : std_logic_vector(7 downto 0) := X"2E";
  constant ASCII_DASH  : std_logic_vector(7 downto 0) := X"2D";
  
  -- ID Palet Warna (sesuai CRAM 3-bit)
  constant COLOR_ID_DEFAULT : std_logic_vector(2 downto 0) := "000";
  constant COLOR_ID_USER_A  : std_logic_vector(2 downto 0) := "001";
  constant COLOR_ID_USER_B  : std_logic_vector(2 downto 0) := "010";
  constant COLOR_ID_STATUS  : std_logic_vector(2 downto 0) := "011";

  -- State Registers
  signal current_user : std_logic := '0'; -- '0' = User A, '1' = User B
  signal current_mode : std_logic := '0'; -- '0' = ASCII, '1' = Morse
  
  -- Penunjuk Posisi Tulis (Cursor)
  signal write_x     : integer range 0 to SCREEN_WIDTH-1 := 0;
  signal write_y_abs : integer range 0 to 4095 := 0; -- Alamat baris absolut
  
  -- Penunjuk Scrolling
  -- Ini adalah jumlah baris yg telah di-scroll ke atas
  signal scroll_offset : integer range 0 to 4095 := 0;

  -- Buffer untuk Morse yang sedang diketik
  signal morse_buffer : std_logic_vector(5 downto 0) := (others => '0');
  signal morse_length : integer range 0 to 6 := 0;

  -- Sinyal internal untuk VRAM/CRAM
  signal s_write_en   : std_logic := '0';
  signal s_write_addr : std_logic_vector(11 downto 0);
  signal s_vram_data  : std_logic_vector(7 downto 0);
  signal s_cram_data  : std_logic_vector(2 downto 0);

  -- ===================================================================
  -- FUNGSI KONVERTER MORSE-KE-ASCII (VERSI PERBAIKAN BERSIH)
  -- ===================================================================
  function morse_to_ascii (
    buffer : std_logic_vector(5 downto 0);
    length : integer
  ) return std_logic_vector is
    variable ascii_out : std_logic_vector(7 downto 0);
  begin
    -- Default '?' jika tidak dikenal
    ascii_out := X"3F";  
    
    -- PERBAIKAN: Kita membaca 'length' bit dari LSB (kanan)
    -- karena FSM kita menggeser ke kiri (memasukkan bit di kanan)
    case length is
      when 1 => -- Membaca buffer(0 downto 0)
        if    buffer(0 downto 0) = "0" then ascii_out := X"45"; -- E
        elsif buffer(0 downto 0) = "1" then ascii_out := X"54"; -- T
        end if;
      when 2 => -- Membaca buffer(1 downto 0)
        if    buffer(1 downto 0) = "00" then ascii_out := X"49"; -- I
        elsif buffer(1 downto 0) = "01" then ascii_out := X"41"; -- A (dot-dash = 01)
        elsif buffer(1 downto 0) = "10" then ascii_out := X"4E"; -- N
        elsif buffer(1 downto 0) = "11" then ascii_out := X"4D"; -- M
        end if;
      when 3 => -- Membaca buffer(2 downto 0)
        if    buffer(2 downto 0) = "000" then ascii_out := X"53"; -- S
        elsif buffer(2 downto 0) = "001" then ascii_out := X"55"; -- U
        elsif buffer(2 downto 0) = "010" then ascii_out := X"52"; -- R (dot-dash-dot = 010)
        elsif buffer(2 downto 0) = "011" then ascii_out := X"57"; -- W
        elsif buffer(2 downto 0) = "100" then ascii_out := X"44"; -- D
        elsif buffer(2 downto 0) = "101" then ascii_out := X"4B"; -- K
        elsif buffer(2 downto 0) = "110" then ascii_out := X"47"; -- G
        elsif buffer(2 downto 0) = "111" then ascii_out := X"4F"; -- O
        end if;
      when 4 => -- Membaca buffer(3 downto 0)
        if    buffer(3 downto 0) = "0000" then ascii_out := X"48"; -- H
        elsif buffer(3 downto 0) = "0001" then ascii_out := X"56"; -- V
        elsif buffer(3 downto 0) = "0010" then ascii_out := X"46"; -- F
        elsif buffer(3 downto 0) = "0100" then ascii_out := X"4C"; -- L
        elsif buffer(3 downto 0) = "0110" then ascii_out := X"50"; -- P
        elsif buffer(3 downto 0) = "0111" then ascii_out := X"4A"; -- J
        elsif buffer(3 downto 0) = "1000" then ascii_out := X"42"; -- B
        elsif buffer(3 downto 0) = "1001" then ascii_out := X"58"; -- X
        elsif buffer(3 downto 0) = "1010" then ascii_out := X"43"; -- C (FIXED: Was X"4C")
        elsif buffer(3 downto 0) = "1011" then ascii_out := X"59"; -- Y
        elsif buffer(3 downto 0) = "1100" then ascii_out := X"5A"; -- Z
        elsif buffer(3 downto 0) = "1101" then ascii_out := X"51"; -- Q
        end if;
      when 5 => -- Membaca buffer(4 downto 0)
        if    buffer(4 downto 0) = "00000" then ascii_out := X"35"; -- 5
        elsif buffer(4 downto 0) = "00001" then ascii_out := X"34"; -- 4
        elsif buffer(4 downto 0) = "00011" then ascii_out := X"33"; -- 3
        elsif buffer(4 downto 0) = "00111" then ascii_out := X"32"; -- 2
        elsif buffer(4 downto 0) = "01111" then ascii_out := X"31"; -- 1
        elsif buffer(4 downto 0) = "10000" then ascii_out := X"36"; -- 6
        elsif buffer(4 downto 0) = "11000" then ascii_out := X"37"; -- 7
        elsif buffer(4 downto 0) = "11100" then ascii_out := X"38"; -- 8
        elsif buffer(4 downto 0) = "11110" then ascii_out := X"39"; -- 9
        elsif buffer(4 downto 0) = "11111" then ascii_out := X"30"; -- 0
        end if;
      when 6 => -- Membaca buffer(5 downto 0)
        if    buffer(5 downto 0) = "010101" then ascii_out := X"2E"; -- . (titik)
        elsif buffer(5 downto 0) = "100001" then ascii_out := X"3F"; -- ?
        elsif buffer(5 downto 0) = "110011" then ascii_out := X"2C"; -- , (koma)
        elsif buffer(5 downto 0) = "101101" then ascii_out := X"2F"; -- / (slash)
        end if;
      when others =>
        ascii_out := X"3F"; -- '?' jika tidak dikenal
    end case;
    return ascii_out;
  end function morse_to_ascii;
  
begin

  -- Proses 1: Mengelola Status User dan Mode
  process(clk, reset)
  begin
    if reset = '0' then -- PERBAIKAN: Active Low Reset
      current_user <= '0';
      current_mode <= '0';
    elsif rising_edge(clk) then
      if toggle_user_event = '1' then
        current_user <= not current_user;
      end if;
      if toggle_mode_event = '1' then
        current_mode <= not current_mode;
      end if;
    end if;
  end process;

  -- Proses 2: FSM Logika Chat (Inti Proyek)
  process(clk, reset)
    variable v_write_addr : integer range 0 to 4095;
    variable v_ascii_char : std_logic_vector(7 downto 0);
  begin
    if reset = '0' then -- PERBAIKAN: Active Low Reset
      write_x <= 0;
      write_y_abs <= 0;
      scroll_offset <= 0;
      morse_buffer <= (others => '0');
      morse_length <= 0;
      s_write_en <= '0';
      
    elsif rising_edge(clk) then
      -- Default: Jangan menulis
      s_write_en <= '0';  

      -- =================
      -- === INPUT DOT ===
      -- =================
      if dot_event = '1' then
        if morse_length < 6 then
          morse_buffer <= morse_buffer(4 downto 0) & '0'; -- Geser kiri, masukkan '0' (dot)
          morse_length <= morse_length + 1;
        end if;
        
      -- ==================
      -- === INPUT DASH ===
      -- ==================
      elsif dash_event = '1' then
        if morse_length < 6 then
          morse_buffer <= morse_buffer(4 downto 0) & '1'; -- Geser kiri, masukkan '1' (dash)
          morse_length <= morse_length + 1;
        end if;
        
      -- ===================================
      -- === INPUT SPACE (Kirim 1 Huruf) ===
      -- ===================================
      elsif space_event = '1' then
        if morse_length > 0 then
          -- 1. Konversi Morse ke ASCII
          v_ascii_char := morse_to_ascii(morse_buffer, morse_length);
          
          -- 2. Tentukan alamat tulis
          v_write_addr := write_y_abs * SCREEN_WIDTH + write_x;
          s_write_addr <= std_logic_vector(to_unsigned(v_write_addr, 12));
          
          -- 3. Siapkan data VRAM (ASCII)
          s_vram_data <= v_ascii_char;
          
          -- 4. Siapkan data CRAM (ID Warna)
         if current_user = '0' then
            s_cram_data <= COLOR_ID_USER_A;
          else
            s_cram_data <= COLOR_ID_USER_B;
          end if;
          
          -- 5. Aktifkan sinyal tulis
          s_write_en <= '1';
          
          -- 6. Geser kursor X
          if write_x = SCREEN_WIDTH - 1 then
            -- Pindah baris
           write_x <= 0;
            write_y_abs <= write_y_abs + 1;
          else
            write_x <= write_x + 1;
          end if;
        end if;
        
        -- 7. Reset buffer morse
       morse_buffer <= (others => '0');
        morse_length <= 0;
        
      -- ===================================
      -- === INPUT ENTER (Kirim 1 Kata) ===
      -- ===================================
      elsif enter_event = '1' then
        -- PERBAIKAN LOGIKA:
        -- 1. Tulis sisa huruf di buffer JIKA ADA
        if morse_length > 0 then
          -- Pertama, tulis sisa huruf di buffer
          v_ascii_char := morse_to_ascii(morse_buffer, morse_length);
          v_write_addr := write_y_abs * SCREEN_WIDTH + write_x;
          s_write_addr <= std_logic_vector(to_unsigned(v_write_addr, 12));
          s_vram_data <= v_ascii_char;
          if current_user = '0' then
            s_cram_data <= COLOR_ID_USER_A;
          else
            s_cram_data <= COLOR_ID_USER_B;
          end if;
         s_write_en <= '1';
          
          -- Pindahkan kursor setelah menulis
          if write_x = SCREEN_WIDTH - 1 then
            write_x <= 0;
            write_y_abs <= write_y_abs + 1;
          else
            write_x <= write_x + 1;
          end if;
            
        else
          -- Jika buffer morse kosong, Enter hanya berarti pindah baris.
          -- (Tidak perlu tulis apa-apa, s_write_en tetap '0')
          -- Langsung reset kursor X dan pindah baris Y
          write_x <= 0;
          write_y_abs <= write_y_abs + 1;
        end if;

        -- 2. Cek apakah perlu scrolling (dilakukan setelah Y bertambah)
        -- (Pastikan write_y_abs tidak melebihi batas integer 4095)
        if (write_y_abs > CHAT_HISTORY_HEIGHT) and (write_y_abs < 4095) then
          scroll_offset <= scroll_offset + 1;
        end if;

        -- 3. Reset buffer morse
        morse_buffer <= (others => '0');
        morse_length <= 0;
        
      end if;
    end if;
  end process;

  -- Hubungkan Sinyal Output
  vram_clk_a <= clk;
  vram_ena_a <= '1'; -- Selalu aktifkan VRAM
 vram_wea_a(0) <= s_write_en;
  vram_addr_a <= s_write_addr;
 vram_data_a <= s_vram_data;
  
  cram_clk_a <= clk;
 cram_ena_a <= '1'; -- Selalu aktifkan CRAM
  cram_wea_a(0) <= s_write_en;
  cram_addr_a <= s_write_addr;
  cram_data_a <= s_cram_data;

  -- Hubungkan Sinyal Status
  current_user_out      <= current_user;
  current_mode_out      <= current_mode;
  scroll_offset_out     <= scroll_offset;
 live_morse_buffer_out <= morse_buffer;
  live_morse_length_out <= morse_length;

end Behavioral;