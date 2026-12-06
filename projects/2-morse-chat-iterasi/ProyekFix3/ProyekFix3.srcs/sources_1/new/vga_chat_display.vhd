library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity vga_chat_display is
generic (
    BRAM_DEPTH : integer := 8192;
    BRAM_WIDTH : integer := 41;
    ADDR_WIDTH : integer := 13;
    LINE_BRAM_DEPTH : integer := 64;
    LINE_BRAM_WIDTH : integer := 8;
    LINE_ADDR_WIDTH : integer := 6
);
Port (
    clk : in std_logic;
    reset : in std_logic; 
    pix_en : in std_logic;
    pixel_x : in integer range 0 to 639;
    pixel_y : in integer range 0 to 479;
    video_on : in std_logic;
    mode_sel : in std_logic; 
    user_sel : in std_logic; 
    vga_r : out std_logic_vector(3 downto 0);
    vga_g : out std_logic_vector(3 downto 0);
    vga_b : out std_logic_vector(3 downto 0);
    mem_r_addr : out std_logic_vector(ADDR_WIDTH-1 downto 0);
    mem_r_data : in std_logic_vector(BRAM_WIDTH-1 downto 0);
    line_mem_r_addr: out std_logic_vector(LINE_ADDR_WIDTH-1 downto 0);
    line_mem_r_data: in std_logic_vector(LINE_BRAM_WIDTH-1 downto 0)
);
end vga_chat_display;

architecture Behavioral of vga_chat_display is

    constant H_CHARS : integer := 80;
    
    -- === Sinyal untuk Pipeline VGA ===
    signal p1_x : integer range 0 to 639;
    signal p1_y : integer range 0 to 479;
    signal p1_mode_sel : std_logic;
    
    signal p2_x : integer range 0 to 639;
    signal p2_y : integer range 0 to 479;
    signal p2_mode_sel : std_logic;
    signal p2_mem_r_addr : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal p2_line_r_addr : std_logic_vector(LINE_ADDR_WIDTH-1 downto 0);
    
    signal p3_x : integer range 0 to 639;
    signal p3_y : integer range 0 to 479;
    signal p3_mode_sel : std_logic;
    signal p3_mem_data : std_logic_vector(BRAM_WIDTH-1 downto 0);
    signal p3_line_data : std_logic_vector(LINE_BRAM_WIDTH-1 downto 0);

    signal p4_x : integer range 0 to 639;
    signal p4_y : integer range 0 to 479;
    signal p4_mode_sel : std_logic;
    signal p4_user_id : std_logic;
    signal p4_ascii_char : std_logic_vector(7 downto 0);

    -- PERBAIKAN: Sinyal untuk 'ascii_to_morse_rom' (File 13)
    signal p4_morse_string_out : std_logic_vector(63 downto 0);

    signal p5_font_addr : std_logic_vector(10 downto 0);
    signal p5_user_id : std_logic;
    signal p5_x : integer range 0 to 639;

    signal p6_font_data : std_logic_vector(7 downto 0);
    signal p6_user_id : std_logic;
    signal p6_x : integer range 0 to 639;
    
    signal p7_video_on : std_logic;
    signal p7_pixel_bit : std_logic;
    signal p7_user_id : std_logic;
    
    -- Sinyal ROM
    signal font_data : std_logic_vector(7 downto 0);
    
    -- === Warna ===
    constant BLACK : std_logic_vector(11 downto 0) := x"000";
    constant HEADER_BG : std_logic_vector(11 downto 0) := x"198";
    constant SENDER_BG : std_logic_vector(11 downto 0) := x"EEE";
    constant RECEIVER_BG : std_logic_vector(11 downto 0) := x"DFD";
    constant TEXT_COLOR : std_logic_vector(11 downto 0) := x"000";
    constant INPUT_BOX_BG : std_logic_vector(11 downto 0) := x"EEE";
    constant INPUT_TEXT : std_logic_vector(11 downto 0) := x"000";
    constant CURSOR_COLOR : std_logic_vector(11 downto 0) := x"333";
    
    signal blink_counter : unsigned(24 downto 0) := (others => '0');
    signal cursor_on : std_logic := '0';

begin
    -- Instansiasi FONT ROM (File 7)
    font_rom_inst: entity work.font_rom
    port map (
        clk => clk,
        addr => p5_font_addr,
        data => font_data
    );
    
    -- PERBAIKAN: Instansiasi ASCII_TO_MORSE_ROM (File 13)
    morse_rom_inst: entity work.ascii_to_morse_rom
    port map (
        ascii_in => p4_ascii_char, 
        morse_str_out => p4_morse_string_out 
    );

    -- === Proses 1: Kursor Berkedip ===
    -- PERBAIKAN: Ditambahkan reset
    process (clk, reset)
    begin
        if reset = '1' then
            blink_counter <= (others => '0');
            cursor_on <= '0';
        elsif rising_edge(clk) then
            blink_counter <= blink_counter + 1;
            if blink_counter > 25000000 then -- Sekitar 0.5 detik
                cursor_on <= not cursor_on;
                blink_counter <= (others => '0');
            end if;
        end if;
    end process;
    
    -- === Proses 2: Pipeline VGA ===
    -- PERBAIKAN: Ditambahkan reset dan logika Mode 2
    process (clk, reset)
        variable y_coord : integer range 0 to 479;
        variable data_ascii : std_logic_vector(7 downto 0);
        variable data_user : std_logic;
        
        variable char_to_render : std_logic_vector(7 downto 0);
        variable font_row : integer range 0 to 7;
        variable char_index : integer range 0 to 7;
        
    begin
        if reset = '1' then
            -- Reset semua sinyal pipeline
            p1_x <= 0; p1_y <= 0; p1_mode_sel <= '0';
            p2_x <= 0; p2_y <= 0; p2_mode_sel <= '0';
            p2_mem_r_addr <= (others => '0'); p2_line_r_addr <= (others => '0');
            p3_x <= 0; p3_y <= 0; p3_mode_sel <= '0';
            p3_mem_data <= (others => '0'); p3_line_data <= (others => '0');
            p4_x <= 0; p4_y <= 0; p4_mode_sel <= '0';
            p4_user_id <= '0'; p4_ascii_char <= x"00";
            p5_font_addr <= (others => '0'); p5_user_id <= '0'; p5_x <= 0;
            p6_font_data <= (others => '0'); p6_user_id <= '0'; p6_x <= 0;
            p7_video_on <= '0'; p7_pixel_bit <= '0'; p7_user_id <= '0';
            
        elsif rising_edge(clk) then
            if pix_en = '1' then
                
                -- TAHAP 1: Ambil koordinat dan mode
                p1_x <= pixel_x;
                p1_y <= pixel_y;
                p1_mode_sel <= mode_sel; -- Pipeline sinyal mode
                
                -- TAHAP 2: Hitung alamat BRAM
                p2_x <= p1_x;
                p2_y <= p1_y;
                p2_mode_sel <= p1_mode_sel;
                p2_mem_r_addr <= std_logic_vector(to_unsigned(((p1_y / 8) * H_CHARS + (p1_x / 8)) mod BRAM_DEPTH, ADDR_WIDTH));
                p2_line_r_addr <= std_logic_vector(to_unsigned((p1_x / 8) mod LINE_BRAM_DEPTH, LINE_ADDR_WIDTH));
                
                -- TAHAP 3: Ambil data dari BRAM
                p3_x <= p2_x;
                p3_y <= p2_y;
                p3_mode_sel <= p2_mode_sel;
                p3_mem_data <= mem_r_data;
                p3_line_data <= line_mem_r_data;
                
                -- TAHAP 4: Pilih data (logika area)
                p4_x <= p3_x;
                p4_y <= p3_y;
                p4_mode_sel <= p3_mode_sel;
                y_coord := p3_y;
                
                if (y_coord >= 40 and y_coord < 440) then -- Area Riwayat Chat
                    data_user := p3_mem_data(BRAM_WIDTH-1);
                    data_ascii := p3_mem_data(7 downto 0); -- Ambil ASCII ('A')
                elsif (y_coord >= 448 and y_coord < 456) then -- Area Input Box
                    data_user := user_sel;
                    data_ascii := p3_line_data; -- Ambil Morse mentah ('.')
                else -- Area Header/Footer
                    data_user := '0';
                    data_ascii := x"00";
                end if;
                
                p4_user_id <= data_user;
                p4_ascii_char <= data_ascii; -- Ini adalah 'A' atau '.'
                
                -- TAHAP 5: Hitung alamat Font ROM
                p5_x <= p4_x;
                p5_user_id <= p4_user_id;
                font_row := p4_y mod 8; -- Baris 0-7 dari karakter
                
                if p4_mode_sel = '0' then
                    -- **MODE 0 (CHAT):** Tampilkan ASCII langsung
                    char_to_render := p4_ascii_char;
                else
                    -- **MODE 1 (MORSE):** Tampilkan string dari ROM Morse
                    if (y_coord >= 448 and y_coord < 456) then
                        -- Di input box, tampilkan ASCII mentah ('.', '-')
                        char_to_render := p4_ascii_char;
                    else
                        -- Di riwayat chat, ambil dari ROM
                        char_index := (p4_x / 8) mod 8;
                        char_to_render := p4_morse_string_out( (char_index*8 + 7) downto (char_index*8) );
                    end if;
                end if;
                
                -- Hitung alamat font berdasarkan karakter yang dipilih
                if to_integer(unsigned(char_to_render)) >= 32 then
                    p5_font_addr <= std_logic_vector(to_unsigned(((to_integer(unsigned(char_to_render)) - 32) * 8) + 512 + font_row, 11));
                else
                    p5_font_addr <= std_logic_vector(to_unsigned((0 * 8) + 512 + font_row, 11)); -- default ' '
                end if;

                -- TAHAP 6: Ambil data dari Font ROM
                p6_font_data <= font_data;
                p6_user_id <= p5_user_id;
                p6_x <= p5_x;
                
                -- TAHAP 7: Final
                p7_video_on <= video_on;
                p7_user_id <= p6_user_id;
                p7_pixel_bit <= p6_font_data(7 - (p6_x mod 8));
                
            end if;
        end if;
    end process;
    
    -- Kirim alamat BRAM (dari TAHAP 2)
    mem_r_addr <= p2_mem_r_addr;
    line_mem_r_addr <= p2_line_r_addr;
    
    -- === Proses 3: Output RGB ===
    -- PERBAIKAN: Logika 'mode_sel' disederhanakan
    process (p7_video_on, p7_pixel_bit, p7_user_id, p1_y, user_sel, mode_sel, p4_ascii_char, cursor_on)
        variable rgb : std_logic_vector(11 downto 0);
        variable y_coord : integer range 0 to 479;
    begin
        y_coord := p1_y; -- Ambil Y dari pipeline tahap awal
        
        if p7_video_on = '0' then
            rgb := BLACK;
            
        elsif y_coord < 40 then -- Area Header
            rgb := HEADER_BG;
            
        elsif y_coord >= 40 and y_coord < 440 then -- Area Riwayat Chat
            -- **LOGIKA INI SEKARANG BERLAKU UNTUK KEDUA MODE (CHAT & MORSE)**
            if p7_pixel_bit = '1' then
                rgb := TEXT_COLOR;
            else
                if p7_user_id = user_sel then
                    rgb := SENDER_BG; -- (Bubble Anda)
                else
                    rgb := RECEIVER_BG; -- (Bubble Teman)
                end if;
            end if;
            
        else -- Area Footer (Input Box)
            if y_coord >= 444 and y_coord < 456 then -- Di dalam Input Box
                if p7_pixel_bit = '1' then
                    rgb := INPUT_TEXT;
                else
                    if p4_ascii_char = x"00" and cursor_on = '1' then
                        rgb := CURSOR_COLOR;
                    else
                        rgb := INPUT_BOX_BG;
                    end if;
                end if;
            else
                rgb := HEADER_BG; -- Tepi footer
            end if;
        end if;
        
        -- Assign output
        vga_r <= rgb(11 downto 8);
        vga_g <= rgb(7 downto 4);
        vga_b <= rgb(3 downto 0);
        
    end process;

end Behavioral;