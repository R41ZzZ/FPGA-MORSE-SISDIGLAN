library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Menggunakan nama entitas 'ps2_driver' agar sesuai dengan nama file Anda
entity ps2_driver is
    Port ( 
        clk        : in  STD_LOGIC; -- Clock 100MHz dari Basys 3
        ps2_clk_in : in  STD_LOGIC; -- Pin clock dari Pmod PS/2
        ps2_data_in: in  STD_LOGIC; -- Pin data dari Pmod PS/2
        scancode   : out STD_LOGIC_VECTOR (7 downto 0); -- Scancode mentah
        data_ready : out STD_LOGIC -- Beri pulsa '1' saat ada scancode baru
    );
end ps2_driver;

architecture Behavioral of ps2_driver is
    -- Sinyal untuk sinkronisasi input PS/2 ke clock 100MHz (menghindari metastability)
    signal ps2_clk_sync : std_logic_vector(2 downto 0) := (others => '1');
    signal ps2_data_sync: std_logic_vector(2 downto 0) := (others => '1');
    
    -- Sinyal untuk mendeteksi tepi-turun (falling edge) dari clock PS/2
    signal ps2_clk_f_edge : std_logic;
    
    -- Definisi FSM (Finite State Machine) untuk menerima data
    type T_STATE is (S_IDLE, S_RECEIVING, S_DONE);
    signal state      : T_STATE := S_IDLE;
    
    -- Counter untuk 11 bit data PS/2 (1 start, 8 data, 1 parity, 1 stop)
    signal bit_count  : integer range 0 to 10 := 0;
    
    -- Register untuk menyimpan 11 bit yang masuk
    signal data_buffer: std_logic_vector(10 downto 0) := (others => '0');
    
    -- Sinyal internal agar output 'data_ready' berupa pulsa 1-siklus
    signal internal_data_ready : std_logic := '0';
    signal internal_scancode   : std_logic_vector(7 downto 0) := (others => '0');

begin
    -- 1. Blok Sinkronisasi
    -- Menyimpan 3 sampel terakhir dari input PS/2
    process(clk)
    begin
        if rising_edge(clk) then
            ps2_clk_sync  <= ps2_clk_sync(1 downto 0)  & ps2_clk_in;
            ps2_data_sync <= ps2_data_sync(1 downto 0) & ps2_data_in;
        end if;
    end process;
    
    -- Detektor Tepi-Turun
    -- '1' jika sampel sebelumnya '1' dan sampel sekarang '0'
    ps2_clk_f_edge <= '1' when ps2_clk_sync(2 downto 1) = "10" else '0';

    -- 2. FSM Penerima PS/2
    -- FSM ini hanya berjalan di clock 100MHz, tetapi HANYA saat
    -- ia mendeteksi tepi-turun dari clock PS/2
    process(clk)
    begin
        if rising_edge(clk) then
            -- Reset pulsa 'data_ready' di setiap siklus
            internal_data_ready <= '0';
        
            -- Cek apakah ada tepi-turun dari clock PS/2
            if ps2_clk_f_edge = '1' then
                case state is
                    -- State IDLE: Menunggu start bit
                    when S_IDLE =>
                        if ps2_data_sync(2) = '0' then -- Start bit adalah '0'
                            state <= S_RECEIVING;
                            bit_count <= 0; -- Mulai hitung bit
                            data_buffer(0) <= ps2_data_sync(2); -- Simpan start bit
                        end if;
                        
                    -- State RECEIVING: Menerima 10 bit sisanya
                    when S_RECEIVING =>
                        if bit_count < 10 then
                            -- Masih ada bit yang harus diterima
                            bit_count <= bit_count + 1;
                            data_buffer(bit_count) <= ps2_data_sync(2);
                        else 
                            -- Semua 11 bit sudah diterima
                            state <= S_DONE;
                        end if;
                        
                    -- State DONE: Proses data, lalu kembali ke IDLE
                    when S_DONE =>
                        -- Cek apakah stop bit (bit terakhir) adalah '1' (valid)
                        if data_buffer(10) = '1' then
                            -- Ambil 8 bit data (bit 1 s/d 8)
                            internal_scancode <= data_buffer(8 downto 1); 
                            -- Beri tahu sistem bahwa ada data baru
                            internal_data_ready <= '1';
                        end if;
                        -- Kembali ke IDLE untuk paket data berikutnya
                        state <= S_IDLE;
                end case;
            end if;
            
        end if;
    end process;
    
    -- Hubungkan sinyal internal ke port output
    data_ready <= internal_data_ready;
    scancode <= internal_scancode;

end Behavioral;