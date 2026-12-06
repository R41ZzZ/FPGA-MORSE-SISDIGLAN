library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Menggunakan nama entitas 'vga_text_terminal' agar sesuai dengan nama file Anda
entity vga_text_terminal is
    Port ( 
        -- Clocks & Reset
        clk_100mhz : in  STD_LOGIC; -- Input 100MHz dari pin W5
        reset      : in  STD_LOGIC; -- (Gunakan BTNC, pin U18)
        
        -- Port Input PS/2
        ps2_clk_in : in  STD_LOGIC;
        ps2_data_in: in  STD_LOGIC;
        
        -- Port Output VGA
        vga_hs     : out STD_LOGIC; -- Horizontal Sync
        vga_vs     : out STD_LOGIC; -- Vertical Sync
        vga_r      : out STD_LOGIC_VECTOR (3 downto 0); -- 4-bit Merah
        vga_g      : out STD_LOGIC_VECTOR (3 downto 0); -- 4-bit Hijau
        vga_b      : out STD_LOGIC_VECTOR (3 downto 0)  -- 4-bit Biru
    );
end vga_text_terminal;

architecture Behavioral of vga_text_terminal is

    -- 1. DEKLARASI KOMPONEN
    
    -- Komponen dari IP Catalog (Nama harus SAMA persis dengan yang Anda buat)
    component clk_wiz_0 is
        Port ( 
            clk_out1 : out STD_LOGIC; -- Output 25MHz (untuk VGA)
            reset    : in  STD_LOGIC;
            locked   : out STD_LOGIC; -- Sinyal 'terkunci' PLL
            clk_in1  : in  STD_LOGIC  -- Input 100MHz
        );
    end component;
    
    component vram_0 is
        Port ( 
            clka  : in  STD_LOGIC; -- Clock 100MHz (Port Tulis/Keyboard)
            wea   : in  STD_LOGIC_VECTOR (0 downto 0); -- Write Enable
            addra : in  STD_LOGIC_VECTOR (11 downto 0); -- 12 bit (4096 alamat)
            dina  : in  STD_LOGIC_VECTOR (7 downto 0); -- 8-bit data (ASCII)
            
            clkb  : in  STD_LOGIC; -- Clock 25MHz (Port Baca/VGA)
            addrb : in  STD_LOGIC_VECTOR (11 downto 0);
            doutb : out STD_LOGIC_VECTOR (7 downto 0) -- Data ASCII yang dibaca
        );
    end component;

    -- Komponen dari file VHDL Anda (Nama entitas harus SAMA persis)
    component ps2_driver is
        Port ( 
            clk        : in  STD_LOGIC; -- 100MHz
            ps2_clk_in : in  STD_LOGIC;
            ps2_data_in: in  STD_LOGIC;
            scancode   : out STD_LOGIC_VECTOR (7 downto 0);
            data_ready : out STD_LOGIC
        );
    end component;
    
    component font_rom is
        Port ( 
            clk     : in  STD_LOGIC; -- 25MHz
            addr    : in  STD_LOGIC_VECTOR (10 downto 0); -- (ASCII * 8) + baris
            data_out: out STD_LOGIC_VECTOR (7 downto 0)  -- 8-bit pola piksel
        );
    end component;
    
    component scancode_to_ascii is
        Port ( 
            scancode  : in  STD_LOGIC_VECTOR (7 downto 0);
            ascii_out : out STD_LOGIC_VECTOR (7 downto 0);
            is_char   : out STD_LOGIC
        );
    end component;

    -- 2. SINYAL PERANTARA (Internal Wires)

    -- Sinyal Clock
    signal clk_25mhz : std_logic; -- Output 25MHz dari clk_wiz_0
    signal locked    : std_logic; -- Status PLL

    -- Sinyal VGA (Internal, domain 25MHz)
    -- (Konstanta timing 640x480 @ 60Hz)
    constant H_DISPLAY_AREA : integer := 640;
    constant H_TOTAL        : integer := 800;
    constant V_DISPLAY_AREA : integer := 480;
    constant V_TOTAL        : integer := 525;
    
    signal h_counter : integer range 0 to H_TOTAL - 1 := 0;
    signal v_counter : integer range 0 to V_TOTAL - 1 := 0;
    signal active_area : std_logic := '0'; -- '1' jika di dalam area 640x480
    
    -- Sinyal Logika Teks (Domain 25MHz)
    signal text_col : integer range 0 to 79; -- Kolom teks (0-79)
    signal text_row : integer range 0 to 49; -- Baris teks (0-49)
    signal font_row : integer range 0 to 7;  -- Baris piksel di dalam font (0-7)
    signal font_bit_sel : integer range 0 to 7; -- Piksel mana (0-7) di baris font
    
    signal font_data : std_logic_vector(7 downto 0); -- 8 piksel dari Font ROM
    signal vram_ascii_out : std_logic_vector(7 downto 0); -- ASCII dari VRAM
    signal vram_read_addr : std_logic_vector(11 downto 0); -- Alamat baca VRAM
    signal font_read_addr : std_logic_vector(10 downto 0); -- Alamat baca Font ROM
    signal current_pixel_bit : std_logic; -- '1' atau '0' untuk piksel saat ini

    -- Sinyal Keyboard (Domain 100MHz)
    signal kb_scancode  : std_logic_vector(7 downto 0);
    signal kb_data_ready: std_logic; -- Pulsa dari ps2_driver
    signal kb_ascii     : std_logic_vector(7 downto 0); -- ASCII dari scancode_to_ascii
    signal kb_is_char   : std_logic;
    signal kb_release   : std_logic; -- Deteksi tombol lepas
    
    -- Sinyal Tulis VRAM (Domain 100MHz)
    signal vram_write_en  : std_logic_vector(0 downto 0) := "0";
    signal vram_write_addr: std_logic_vector(11 downto 0);
    signal vram_write_data: std_logic_vector(7 downto 0);
    
    -- Logika Kursor (Domain 100MHz)
    signal cursor_col : integer range 0 to 79 := 0;
    signal cursor_row : integer range 0 to 49 := 0;
    
    -- Warna Tema (Monokrom Hijau)
    constant COLOR_BLACK : std_logic_vector(3 downto 0) := "0000";
    constant COLOR_GREEN : std_logic_vector(3 downto 0) := "1111";
    constant COLOR_WHITE : std_logic_vector(3 downto 0) := "1111";

begin

    -- 3. INSTANSIASI SEMUA MODUL (Menghubungkan "kabel")

    -- Instansiasi Clock Wizard
    U_ClkMan : clk_wiz_0
        port map ( 
            clk_out1 => clk_25mhz, -- Output 25MHz
            reset    => reset,
            locked   => locked,
            clk_in1  => clk_100mhz -- Input 100MHz
        );
        
    -- Instansiasi VRAM (Dual Port RAM)
    U_VRAM : vram_0
        port map (
            clka => clk_100mhz, wea => vram_write_en, addra => vram_write_addr, dina => vram_write_data,
            clkb => clk_25mhz, addrb => vram_read_addr, doutb => vram_ascii_out
        );
        
    -- Instansiasi Driver Keyboard
    U_Keyb : ps2_driver
        port map ( 
            clk => clk_100mhz, 
            ps2_clk_in => ps2_clk_in, 
            ps2_data_in => ps2_data_in,
            scancode => kb_scancode, 
            data_ready => kb_data_ready 
        );
                   
    -- Instansiasi Konverter Scancode ke ASCII
    U_Ascii : scancode_to_ascii
        port map ( 
            scancode => kb_scancode, 
            ascii_out => kb_ascii, 
            is_char => kb_is_char 
        );
        
    -- Instansiasi ROM Font
    U_Font : font_rom
        port map ( 
            clk => clk_25mhz, 
            addr => font_read_addr, 
            data_out => font_data 
        );
        

    -- 4. LOGIKA VGA (dijalankan oleh clock 25MHz)
    vga_process: process(clk_25mhz, reset)
    begin
        if (reset = '1') then
            h_counter <= 0; 
            v_counter <= 0;
        elsif rising_edge(clk_25mhz) then
            if locked = '1' then -- Hanya berjalan jika PLL stabil
                -- Counter Horizontal (0-799)
                if h_counter = (H_TOTAL - 1) then
                    h_counter <= 0;
                    -- Counter Vertikal (0-524)
                    if v_counter = (V_TOTAL - 1) then
                        v_counter <= 0;
                    else
                        v_counter <= v_counter + 1;
                    end if;
                else
                    h_counter <= h_counter + 1;
                end if;
            end if;
        end if;
    end process;

    -- Tentukan Sinyal Kontrol VGA (Sync)
    active_area <= '1' when (h_counter < H_DISPLAY_AREA) and (v_counter < V_DISPLAY_AREA) else '0';
    -- Timing HSync (Aktif Rendah)
    vga_hs <= '0' when (h_counter >= (H_DISPLAY_AREA + H_FRONT_PORCH)) and (h_counter < (H_DISPLAY_AREA + H_FRONT_PORCH + H_SYNC_PULSE)) else '1';
    -- Timing VSync (Aktif Rendah)
    vga_vs <= '0' when (v_counter >= (V_DISPLAY_AREA + V_FRONT_PORCH)) and (v_counter < (V_DISPLAY_AREA + V_FRONT_PORCH + V_SYNC_PULSE)) else '1';

    -- 5. LOGIKA PEMBACAAN TEKS (dijalankan oleh clock 25MHz)
    -- Proses ini mengubah (x,y) piksel menjadi alamat VRAM dan Font
    text_logic_process: process(h_counter, v_counter, vram_ascii_out)
    begin
        -- Hitung kolom teks (0-79) dari h_counter piksel (0-639)
        text_col <= h_counter / 8; 
        -- Hitung baris teks (0-49) dari v_counter piksel (0-479)
        text_row <= v_counter / 8;
        
        -- Hitung baris piksel di dalam font (0-7)
        font_row <= v_counter mod 8;
        
        -- Hitung bit piksel (kolom) di dalam font (0-7)
        font_bit_sel <= 7 - (h_counter mod 8); -- (7-...) untuk membalik urutan bit
        
        -- Hitung alamat BACA VRAM (Port B) -> (baris * 80) + kolom
        vram_read_addr <= std_logic_vector(to_unsigned(((v_counter / 8) * 80) + (h_counter / 8), 12));
        
        -- Hitung alamat FONT ROM -> (ASCII * 8) + baris_font
        font_read_addr <= std_logic_vector(unsigned(vram_ascii_out) sll 3) + std_logic_vector(to_unsigned(v_counter mod 8, 3));
    end process;
    
    -- Pilih bit piksel yang benar dari data font
    current_pixel_bit <= font_data(font_bit_sel);

    -- 6. LOGIKA OUTPUT WARNA (dijalankan oleh clock 25MHz)
    -- Ini menentukan warna setiap piksel
    color_process: process(active_area, current_pixel_bit, h_counter, v_counter, cursor_col, cursor_row)
        variable is_cursor : boolean;
    begin
        -- Cek apakah piksel saat ini berada di posisi kursor
        is_cursor := (text_col = cursor_col) and (text_row = cursor_row);
        
        if active_area = '0' then
            -- Border Hitam
            vga_r <= COLOR_BLACK; vga_g <= COLOR_BLACK; vga_b <= COLOR_BLACK;
        else
            if (is_cursor) then
                 -- Tampilkan Kursor (Putih solid)
                 vga_r <= COLOR_WHITE; vga_g <= COLOR_WHITE; vga_b <= COLOR_WHITE;
            elsif current_pixel_bit = '1' then
                -- Teks (Hijau Terang)
                vga_r <= COLOR_BLACK; vga_g <= COLOR_GREEN; vga_b <= COLOR_BLACK;
            else
                -- Latar Belakang (Hitam)
                vga_r <= COLOR_BLACK; vga_g <= COLOR_BLACK; vga_b <= COLOR_BLACK;
            end if;
        end if;
    end process;

    -- 7. LOGIKA KEYBOARD & KURSOR (dijalankan oleh clock 100MHz)
    
    -- ===================================================================
    -- INI ADALAH BLOK YANG DIPERBAIKI
    -- ===================================================================
    -- Proses untuk mendeteksi *rilis* tombol (agar 1 ketukan = 1 huruf)
    kb_release_process: process(clk_100mhz)
        -- Gunakan 'variable' BUKAN 'signal' untuk state internal
        variable prev_data_ready : std_logic := '0'; 
    begin
        if rising_edge(clk_100mhz) then
            
            -- Set output default ke '0'
            kb_release <= '0';

            -- Cek apakah siklus SEBELUMNYA '1' DAN siklus SEKARANG '0'
            if (prev_data_ready = '1') and (kb_data_ready = '0') then
                kb_release <= '1'; -- Hasilkan pulsa '1' selama satu siklus
            end if;
            
            -- Simpan nilai SEKARANG untuk perbandingan di siklus BERIKUTNYA
            -- Gunakan ':=' untuk assignment variable
            prev_data_ready := kb_data_ready; 
            
        end if;
    end process;
    -- ===================================================================
    -- AKHIR BLOK YANG DIPERBAIKI
    -- ===================================================================
    
    -- Logika Penulisan VRAM & Kursor
    vram_write_process: process(clk_100mhz, reset)
    begin
        if (reset = '1') then
            cursor_col <= 0;
            cursor_row <= 0;
            vram_write_en <= "0";
            
        elsif rising_edge(clk_100mhz) then
            vram_write_en <= "0"; -- Default: jangan menulis
            
            -- Hanya proses jika ada tombol yang baru dilepas DAN itu karakter valid
            if kb_release = '1' and kb_is_char = '1' then
                vram_write_en <= "1"; -- Aktifkan penulisan ke VRAM!
                vram_write_data <= kb_ascii; -- Data yang ditulis
                
                -- Hitung alamat tulis VRAM (Port A)
                vram_write_addr <= std_logic_vector(to_unsigned((cursor_row * 80) + cursor_col, 12));
                
                -- Logika Kursor
                if kb_ascii = x"0A" then -- ENTER (Line Feed)
                    cursor_row <= cursor_row + 1;
                    cursor_col <= 0;
                    vram_write_en <= "0"; -- Jangan tulis karakter 'Enter'
                
                elsif kb_ascii = x"08" then -- BACKSPACE
                    vram_write_data <= x"20"; -- Tulis karakter 'Spasi' (menghapus)
                    if cursor_col = 0 then
                        if cursor_row > 0 then
                            cursor_col <= 79;
                            cursor_row <= cursor_row - 1;
                        end if;
                    else
                        cursor_col <= cursor_col - 1;
                    end if;
                
                else -- Karakter biasa
                    if cursor_col = 79 then
                        cursor_col <= 0;
                        cursor_row <= cursor_row + 1;
                    else
                        cursor_col <= cursor_col + 1;
                    end if;
                end if;
                
                -- Implementasi Scrolling Sederhana
                if cursor_row > 49 then
                    cursor_row <= 49;
                    -- (Di sinilah logika scrolling yang rumit seharusnya berada, 
                    -- tapi kita abaikan dulu agar sederhana)
                end if;
                
            end if;
        end if;
    end process;

end Behavioral;