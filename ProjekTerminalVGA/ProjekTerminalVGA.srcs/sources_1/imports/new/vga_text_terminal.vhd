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
    constant H_FRONT_PORCH  : integer := 16;
    constant H_SYNC_PULSE   : integer := 96;
    constant H_BACK_PORCH   : integer := 48;
    constant H_TOTAL        : integer := 800;

    constant V_DISPLAY_AREA : integer := 480;
    constant V_FRONT_PORCH  : integer := 10;
    constant V_SYNC_PULSE   : integer := 2;
    constant V_BACK_PORCH   : integer := 33;
    constant V_TOTAL        : integer := 525;
    
    -- Gunakan Tipe Unsigned untuk counter agar bit-slicing lebih mudah
    signal h_counter : unsigned(9 downto 0) := (others => '0'); -- 10 bit untuk 800
    signal v_counter : unsigned(9 downto 0) := (others => '0'); -- 10 bit untuk 525
    signal active_area : std_logic := '0'; -- '1' jika di dalam area 640x480
    
    -- Sinyal Logika Teks (Domain 25MHz)
    signal text_col : unsigned(6 downto 0); -- Kolom teks (0-79) -> 7 bit
    signal text_row : unsigned(6 downto 0); -- Baris teks (0-49) -> 6 bit, 7 aman
    signal font_row : unsigned(2 downto 0); -- Baris piksel di dalam font (0-7) -> 3 bit
    signal font_bit_sel : unsigned(2 downto 0); -- Piksel mana (0-7) di baris font -> 3 bit
    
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
    -- ===================================================================
    -- INI ADALAH BLOK YANG DIPERBAIKI (v3)
    -- ===================================================================
    vga_process: process(clk_25mhz, reset)
        -- konstanta perbandingan harus 10-bit agar sesuai dengan counter
        constant H_TOTAL_U        : unsigned(9 downto 0) := to_unsigned(H_TOTAL, 10);
        constant H_DISPLAY_U      : unsigned(9 downto 0) := to_unsigned(H_DISPLAY_AREA, 10);
        constant H_FP_U           : unsigned(9 downto 0) := to_unsigned(H_DISPLAY_AREA + H_FRONT_PORCH, 10);
        constant H_SP_U           : unsigned(9 downto 0) := to_unsigned(H_DISPLAY_AREA + H_FRONT_PORCH + H_SYNC_PULSE, 10);
        
        constant V_TOTAL_U        : unsigned(9 downto 0) := to_unsigned(V_TOTAL, 10);
        constant V_DISPLAY_U      : unsigned(9 downto 0) := to_unsigned(V_DISPLAY_AREA, 10);
        constant V_FP_U           : unsigned(9 downto 0) := to_unsigned(V_DISPLAY_AREA + V_FRONT_PORCH, 10);
        constant V_SP_U           : unsigned(9 downto 0) := to_unsigned(V_DISPLAY_AREA + V_FRONT_PORCH + V_SYNC_PULSE, 10);
    begin
        if (reset = '1') then
            h_counter <= (others => '0'); 
            v_counter <= (others => '0');
            active_area <= '0';
            vga_hs <= '1'; -- Aktif rendah, jadi reset ke '1'
            vga_vs <= '1'; -- Aktif rendah, jadi reset ke '1'
            
        elsif rising_edge(clk_25mhz) then
            if locked = '1' then -- Hanya berjalan jika PLL stabil
                
                -- Logika Counter Horizontal (0-799)
                if h_counter = (H_TOTAL_U - 1) then -- **PERBAIKAN**
                    h_counter <= (others => '0');
                else
                    h_counter <= h_counter + 1;
                end if;
                
                -- Logika Counter Vertikal (0-524)
                if h_counter = (H_TOTAL_U - 1) then -- **PERBAIKAN**
                    if v_counter = (V_TOTAL_U - 1) then -- **PERBAIKAN**
                        v_counter <= (others => '0');
                    else
                        v_counter <= v_counter + 1;
                    end if;
                end if;

                -- Logika Active Area (berdasarkan counter SEKARANG)
                if (h_counter < V_DISPLAY_U) and (v_counter < V_DISPLAY_U) then -- **PERBAIKAN**
                    active_area <= '1';
                else
                    active_area <= '0';
                end if;

                -- Logika HSync (berdasarkan counter SEKARANG)
                if (h_counter >= H_FP_U) and (h_counter < H_SP_U) then -- **PERBAIKAN**
                    vga_hs <= '0';
                else
                    vga_hs <= '1';
                end if;

                -- Logika VSync (berdasarkan counter SEKARANG)
                if (v_counter >= V_FP_U) and (v_counter < V_SP_U) then -- **PERBAIKAN**
                    vga_vs <= '0';
                else
                    vga_vs <= '1';
                end if;
                
            end if; -- if locked
        end if; -- if rising_edge
    end process;
    -- ===================================================================
    -- AKHIR BLOK YANG DIPERBAIKI (v3)
    -- ===================================================================


    -- 5. LOGIKA PEMBACAAN TEKS (dijalankan oleh clock 25MHz)
    text_logic_process: process(h_counter, v_counter, vram_ascii_out)
    begin
        -- h_counter adalah unsigned(9 downto 0). / 8 adalah shift-right 3 bit.
        text_col <= h_counter(9 downto 3); -- Mengambil 7 bit atas
        
        -- v_counter adalah unsigned(9 downto 0). / 8 adalah shift-right 3 bit.
        text_row <= v_counter(9 downto 3); -- Mengambil 7 bit atas
        
        -- v_counter mod 8 adalah 3 bit bawah.
        font_row <= v_counter(2 downto 0);
        
        -- h_counter mod 8 adalah 3 bit bawah. (7 - ...) membalik urutan bit.
        font_bit_sel <= not h_counter(2 downto 0);
        
        -- Hitung alamat BACA VRAM (Port B) -> (baris * 80) + kolom
        vram_read_addr <= std_logic_vector(
            resize(text_row * 80, 12) + resize(text_col, 12)
        );
        
        -- Hitung alamat FONT ROM -> (ASCII * 8) + baris_font
        font_read_addr <= std_logic_vector(
            (unsigned(vram_ascii_out) sll 3) + resize(font_row, 11)
        );
        
    end process;
    
    -- Pilih bit piksel yang benar dari data font
    current_pixel_bit <= font_data(to_integer(font_bit_sel));

    -- 6. LOGIKA OUTPUT WARNA (dijalankan oleh clock 25MHz)
    color_process: process(active_area, current_pixel_bit, h_counter, v_counter, cursor_col, cursor_row)
        variable is_cursor : boolean;
    begin
        -- Cek apakah piksel saat ini berada di posisi kursor
        is_cursor := (to_integer(text_col) = cursor_col) and (to_integer(text_row) = cursor_row);
        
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
    
    -- Proses untuk mendeteksi *rilis* tombol (agar 1 ketukan = 1 huruf)
    kb_release_process: process(clk_100mhz)
        variable prev_data_ready : std_logic := '0'; 
    begin
        if rising_edge(clk_100mhz) then
            kb_release <= '0';
            if (prev_data_ready = '1') and (kb_data_ready = '0') then
                kb_release <= '1'; 
            end if;
            prev_data_ready := kb_data_ready; 
        end if;
    end process;
    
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
                end if;
                
            end if;
        end if;
    end process;

end Behavioral;