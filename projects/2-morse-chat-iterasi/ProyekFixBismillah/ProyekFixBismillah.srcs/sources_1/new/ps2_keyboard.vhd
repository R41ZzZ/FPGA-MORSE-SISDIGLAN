library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah modul Langkah 1: Kontroler PS/2
-- Tugasnya adalah membaca sinyal serial ps2_clk dan ps2_data
-- dan mengubahnya menjadi scan_code 8-bit.
-- Kode ini didasarkan pada referensi PDF Anda (Halaman 38-39).

entity ps2_keyboard is
  Port (
    -- Input Global
    clk        : in  STD_LOGIC; -- Clock 100MHz dari board
    reset      : in  STD_LOGIC; -- Tombol reset
    
    -- Input Pin PS/2
    ps2_clk    : in  STD_LOGIC; -- Sinyal clock dari keyboard
    ps2_data   : in  STD_LOGIC; -- Sinyal data dari keyboard
    
    -- Output yang sudah bersih
    scan_code  : out STD_LOGIC_VECTOR(7 downto 0); -- Kode 8-bit tombol yang ditekan
    scan_ready : out STD_LOGIC  -- Pulsa 1-clock yang menandakan scan_code valid
  );
end ps2_keyboard;

architecture Behavioral of ps2_keyboard is
  -- Sinyal internal untuk sinkronisasi
  signal ps2_clk_sync  : STD_LOGIC_VECTOR(2 downto 0);
  signal ps2_data_sync : STD_LOGIC_VECTOR(1 downto 0);
  
  -- Sinyal untuk deteksi falling edge
  signal ps2_clk_fall  : STD_LOGIC;
  
  -- Sinyal untuk FSM penerima data
  signal bit_count     : INTEGER range 0 to 10 := 0;
  signal shift_reg     : STD_LOGIC_VECTOR(10 downto 0); -- menampung 11 bit (start, 8 data, parity, stop)
  signal parity_check  : STD_LOGIC;
begin

  -- Proses 1: Sinkronisasi Sinyal PS/2
  -- Mengambil sinyal ps2_clk dan ps2_data yang asynchronous
  -- dan menyamakannya dengan domain clock 100MHz (clk)
  process(clk, reset)
  begin
    if reset = '1' then
      ps2_clk_sync  <= "111";
      ps2_data_sync <= "11";
    elsif rising_edge(clk) then
      ps2_clk_sync  <= ps2_clk_sync(1 downto 0) & ps2_clk;
      ps2_data_sync <= ps2_data_sync(0) & ps2_data;
    end if;
  end process;

  -- Proses 2: Deteksi Falling Edge
  -- Protokol PS/2 mengirim data pada FAlLING edge dari ps2_clk
  -- Kita deteksi transisi dari '1' ke '0' pada sinyal yang sudah disinkronisasi
  ps2_clk_fall <= '1' when ps2_clk_sync = "100" else '0';

  -- Proses 3: FSM Penerima Data Serial
  -- Ini adalah inti dari modul ini.
  process(clk, reset)
  begin
    if reset = '1' then
      -- Reset semua state
      bit_count  <= 0;
      shift_reg  <= (others => '0');
      scan_code  <= (others => '0');
      scan_ready <= '0';
      
    elsif rising_edge(clk) then
      -- Default: scan_ready hanya '1' selama satu clock
      scan_ready <= '0';

      -- Hanya jalankan FSM jika ada falling edge dari ps2_clk
      if ps2_clk_fall = '1' then
      
        case bit_count is
          when 0 =>
            -- Menunggu Start Bit (harus '0')
            if ps2_data_sync(1) = '0' then
              bit_count <= bit_count + 1;
            end if;
            
          when 1 to 8 =>
            -- Menerima 8 bit Data (LSB pertama)
            shift_reg(bit_count - 1) <= ps2_data_sync(1);
            bit_count <= bit_count + 1;
            
          when 9 =>
            -- Menerima Parity Bit
            parity_check <= ps2_data_sync(1);
            bit_count    <= bit_count + 1;
            
          when 10 =>
            -- Menerima Stop Bit (harus '1')
            if ps2_data_sync(1) = '1' then
            
              -- Cek Parity (PS/2 menggunakan ODD parity)
              if (shift_reg(0) xor shift_reg(1) xor shift_reg(2) xor shift_reg(3) xor
                  shift_reg(4) xor shift_reg(5) xor shift_reg(6) xor shift_reg(7) xor
                  parity_check) = '1' then
                    
                -- Data valid! Kirim scan code dan pulsa 'ready'
                scan_code  <= shift_reg(7 downto 0);
                scan_ready <= '1';
              end if;
            end if;
            -- Selesai 11 bit, kembali ke state 0
            bit_count <= 0; 
            
          when others => 
            bit_count <= 0;
            
        end case;
      end if;
    end if;
  end process;

end Behavioral;