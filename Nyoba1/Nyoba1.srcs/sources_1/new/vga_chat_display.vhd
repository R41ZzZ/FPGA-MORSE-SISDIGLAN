library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah vga_chat_display (Langkah 6.h)
-- VERSI PERBAIKAN:
-- 1. Pipeline diperpanjang (7 tahap) untuk memperbaiki timing violation [Timing 38-282].
-- 2. Logika output RGB diubah untuk mendukung mode_sel (Chat/Morse) dan Chat Bubbles.

entity vga_chat_display is
    generic (
        RAM_DEPTH   : integer := 4800;
        ADDR_WIDTH  : integer := 13;
        DATA_WIDTH  : integer := 41
    );
    Port (
        clk        : in  std_logic; -- 100MHz clock
        
        -- === INPUT DARI vga_sync ===
        pix_en     : in  std_logic; -- Sinyal enable 25MHz
        pixel_x    : in  integer range 0 to 639;
        pixel_y    : in  integer range 0 to 479;
        video_on   : in  std_logic;
        
        -- Input dari controller
        mode_sel   : in  std_logic;
        user_sel   : in  std_logic;
        
        -- Output VGA (hanya RGB)
        vga_r      : out std_logic_vector (3 downto 0);
        vga_g      : out std_logic_vector (3 downto 0);
        vga_b      : out std_logic_vector (3 downto 0);
        
        -- Koneksi ke Memori
        mem_r_addr : out std_logic_vector(ADDR_WIDTH-1 downto 0);
        mem_r_data : in  std_logic_vector(DATA_WIDTH-1 downto 0)
    );
end vga_chat_display;

architecture Behavioral of vga_chat_display is

    -- Sinyal untuk koneksi ke font rom
    signal font_addr : std_logic_vector (10 downto 0);
    signal font_data : std_logic_vector(7 downto 0);

    -- === PIPELINE 7-TAHAP (DIPERPANJANG UNTUK TIMING) ===
    signal p1_x : integer range 0 to 639;
    signal p1_y : integer range 0 to 479;
    
    signal p2_x : integer range 0 to 639;
    signal p2_y : integer range 0 to 479;
    signal p2_mem_r_addr : std_logic_vector (ADDR_WIDTH-1 downto 0);
    
    signal p3_x : integer range 0 to 639;
    signal p3_y : integer range 0 to 479;
    signal p3_mem_data   : std_logic_vector(DATA_WIDTH-1 downto 0); -- Sinyal baru
    
    signal p4_x : integer range 0 to 639;
    signal p4_user_id    : std_logic;
    signal p4_ascii_char : std_logic_vector(7 downto 0);
    signal p4_morse_data : std_logic_vector(31 downto 0); -- Sinyal baru
    
    signal p5_font_addr  : std_logic_vector(10 downto 0); -- Sinyal baru
    
    signal p6_font_data  : std_logic_vector(7 downto 0); -- Sinyal baru
    signal p6_user_id    : std_logic;
    signal p6_morse_data : std_logic_vector(31 downto 0);
    signal p6_x          : integer range 0 to 639;
    
    signal p7_video_on   : std_logic; -- Sinyal baru
    signal p7_pixel_bit  : std_logic; -- Sinyal baru
    signal p7_user_id    : std_logic;
    signal p7_morse_data : std_logic_vector(31 downto 0);

    -- === Warna (Termasuk warna baru untuk Chat Bubble) ===
    constant BLACK       : std_logic_vector (11 downto 0) := x"000";
    constant HEADER_BG   : std_logic_vector (11 downto 0) := x"198";
    
    -- Warna Baru untuk Chat Bubble (Langkah 5)
    constant SENDER_BG   : std_logic_vector(11 downto 0) := x"FFF"; -- Putih
    constant RECEIVER_BG : std_logic_vector(11 downto 0) := x"DFD"; -- Hijau Muda
    constant TEXT_COLOR  : std_logic_vector(11 downto 0) := x"000"; -- Hitam

begin

    -- 1. Instantiate Font ROM (Tidak berubah)
    font_rom_inst: entity work.font_rom
    port map (
        clk  => clk,
        addr => p5_font_addr, -- (Diperbarui) Menggunakan sinyal TAHAP 5
        data => font_data
    );

    -- 2. Logika Pipeline (PROSES UTAMA)
    -- Di-clock oleh 100MHz, tapi HANYA berjalan pada 25MHz enable
    process (clk)
    begin
        if rising_edge(clk) then
            if pix_en = '1' then
            
                -- === TAHAP 1: Terima Sinyal dari vga_sync ===
                p1_x <= pixel_x;
                p1_y <= pixel_y;

                -- === TAHAP 2: Hitung Alamat Memori ===
                p2_x <= p1_x;
                p2_y <= p1_y;
                p2_mem_r_addr <= std_logic_vector(to_unsigned(((p1_y/8)*80 + (p1_x/8)) mod RAM_DEPTH, ADDR_WIDTH));

                -- === TAHAP 3: (Tunggu) Terima Data dari Memori ===
                -- 'mem_r_data' tiba di sini sebagai hasil dari TAHAP 2
                p3_x <= p2_x;
                p3_y <= p2_y;
                p3_mem_data <= mem_r_data; -- Simpan data, jangan langsung dipakai

                -- === TAHAP 4: Gunakan Data Memori, Siapkan Alamat Font ===
                p4_x <= p3_x;
                p4_user_id <= p3_mem_data(DATA_WIDTH-1); -- Ambil User ID
                p4_ascii_char <= p3_mem_data(7 downto 0); -- Ambil ASCII
                p4_morse_data <= p3_mem_data(39 downto 8); -- Ambil data Morse (untuk nanti)
                
                if to_integer(unsigned(p4_ascii_char)) >= 32 then
                    p5_font_addr <= std_logic_vector(to_unsigned(((to_integer(unsigned(p4_ascii_char)) - 32) * 8) + 512 + (p3_y mod 8), 11));
                else
                    -- ASCII di bawah 32 (termasuk NULL) akan tampil sebagai SPASI
                    p5_font_addr <= std_logic_vector(to_unsigned((0 * 8) + 512 + (p3_y mod 8), 11));
                end if;

                -- === TAHAP 5: (Tunggu) Terima Data dari Font ROM ===
                -- 'font_data' tiba di sini sebagai hasil dari TAHAP 4
                p6_font_data <= font_data; -- Simpan data font
                p6_user_id <= p4_user_id;
                p6_morse_data <= p4_morse_data;
                p6_x <= p4_x;
                
                -- === TAHAP 6: Hitung Piksel ===
                p7_video_on <= video_on; -- Teruskan sinyal video_on
                p7_user_id <= p6_user_id;
                p7_morse_data <= p6_morse_data;
                p7_pixel_bit <= p6_font_data(7 - (p6_x mod 8));

                -- === TAHAP 7: (Final) Sinyal siap untuk Output ===
                
            end if; -- akhir if pix_en
        end if; -- akhir rising_edge
    end process;
    
    -- Kirim alamat memori (dari pipeline tahap 2)
    mem_r_addr <= p2_mem_r_addr;

    -- 3. Proses Output RGB (Kombinasional)
    -- (Diperbarui untuk menggunakan sinyal TAHAP 7 dan logika Chat Bubble/Mode Morse)
    process (p7_video_on, p7_pixel_bit, mode_sel, p7_user_id, p1_y, user_sel)
        variable rgb : std_logic_vector(11 downto 0);
    begin
        if p7_video_on = '0' then
            rgb := BLACK; -- Luar area tampil
        elsif p1_y < 40 then 
            rgb := HEADER_BG; -- Header atas
        elsif p1_y > 440 then 
            rgb := HEADER_BG; -- Footer bawah
        else
            -- Area Teks Utama
            if mode_sel = '0' then
                -- === TAMPILAN 1: MODE CHAT (dengan Bubble) ===
                if p7_pixel_bit = '1' then
                    -- Ini adalah Teks, selalu warna hitam
                    rgb := TEXT_COLOR; 
                else
                    -- Ini adalah Background
                    if p7_user_id = user_sel then
                        rgb := SENDER_BG;   -- Gelembung putih (User saat ini)
                    else
                        rgb := RECEIVER_BG; -- Gelembung hijau (User lain)
                    end if;
                end if;
            
            else
                -- === TAMPILAN 2: MODE MORSE (Versi Sederhana) ===
                -- Menampilkan alfabet tapi dengan style sederhana (tanpa bubble)
                if p7_pixel_bit = '1' then
                    rgb := x"FFF"; -- Teks Putih
                else
                    rgb := x"111"; -- Background Hitam/Gelap
                end if;
            end if;
        end if;

        -- Kirim ke pin VGA
        vga_r <= rgb(11 downto 8);
        vga_g <= rgb(7 downto 4);
        vga_b <= rgb(3 downto 0);
    end process;

end Behavioral;