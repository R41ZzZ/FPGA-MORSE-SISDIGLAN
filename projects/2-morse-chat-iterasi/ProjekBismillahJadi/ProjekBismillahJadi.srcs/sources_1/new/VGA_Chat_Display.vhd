library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity VGA_Chat_Display is
    Port (
        clk         : in  STD_LOGIC;
        reset       : in  STD_LOGIC;
        
        -- Data Masukan
        char_in     : in  STD_LOGIC_VECTOR(7 downto 0);
        char_valid  : in  STD_LOGIC;
        morse_buf   : in  STD_LOGIC_VECTOR(4 downto 0);
        buf_len     : in  INTEGER;
        user_select : in  STD_LOGIC;
        enter_in    : in  STD_LOGIC;
        clear_in    : in  STD_LOGIC; -- TOMBOL ESC

        -- Output ke Monitor
        vga_hsync   : out STD_LOGIC;
        vga_vsync   : out STD_LOGIC;
        vga_red     : out STD_LOGIC_VECTOR(3 downto 0);
        vga_green   : out STD_LOGIC_VECTOR(3 downto 0);
        vga_blue    : out STD_LOGIC_VECTOR(3 downto 0)
    );
end VGA_Chat_Display;

architecture Behavioral of VGA_Chat_Display is
    component Font_ROM
        Port ( clk:in STD_LOGIC; ascii:in STD_LOGIC_VECTOR(7 downto 0); row, col:in STD_LOGIC_VECTOR(2 downto 0); pixel:out STD_LOGIC );
    end component;

    signal h_count : integer range 0 to 800 := 0;
    signal v_count : integer range 0 to 525 := 0;
    signal pix_en  : std_logic;
    signal div_cnt : unsigned(1 downto 0) := "00";

    -- MEMORI CHAT (LINEAR RAM)
    type ram_type is array (0 to 2399) of STD_LOGIC_VECTOR(7 downto 0);
    signal screen_ram : ram_type := (others => X"20");

    -- STATE MACHINE 
    type state_type is (NORMAL, WIPING);
    signal state : state_type := NORMAL;
    signal wipe_idx : integer range 0 to 2400 := 0;

    -- POINTER KOORDINAT
    signal row_a : integer range 0 to 29 := 4;
    signal col_a : integer range 0 to 79 := 2;
    signal row_b : integer range 0 to 29 := 4;
    signal col_b : integer range 0 to 79 := 42;

    -- Pipeline Signals
    signal r1_h_count, r2_h_count : integer range 0 to 800;
    signal r1_v_count, r2_v_count : integer range 0 to 525;
    signal r1_text_row, r2_text_row : integer range 0 to 30;
    signal r1_text_col, r2_text_col : integer range 0 to 80;
    signal r1_video_on, r2_video_on : std_logic;
    signal r2_char_code : STD_LOGIC_VECTOR(7 downto 0);
    
    signal rom_row : STD_LOGIC_VECTOR(2 downto 0);
    signal rom_col, r_rom_col_delayed : STD_LOGIC_VECTOR(2 downto 0);
    signal pixel_data : std_logic;
    
    -- Watermark Signals
    signal is_big_A, is_big_B : boolean;

begin
    -- 1. CLOCK DIVIDER & COUNTERS
    process(clk) begin
        if rising_edge(clk) then
            if div_cnt = "11" then div_cnt <= "00"; pix_en <= '1'; else div_cnt <= div_cnt + 1; pix_en <= '0'; end if;
        end if;
    end process;

    process(clk) begin
        if rising_edge(clk) then
            if pix_en = '1' then
                if h_count = 799 then h_count <= 0;
                    if v_count = 524 then v_count <= 0; else v_count <= v_count + 1; end if;
                else h_count <= h_count + 1; end if;
            end if;
        end if;
    end process;
    
    vga_hsync <= '0' when (h_count >= 656 and h_count < 752) else '1';
    vga_vsync <= '0' when (v_count >= 490 and v_count < 492) else '1';

    -- 2. LOGIKA UTAMA (WRITE & CLEAR)
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                row_a <= 4; col_a <= 2; row_b <= 4; col_b <= 42;
                state <= NORMAL;
            
            else
                case state is
                    -- MODE NORMAL (MENGETIK)
                    when NORMAL =>
                        -- Deteksi Tombol ESC (Clear)
                        if clear_in = '1' then
                            state <= WIPING;
                            wipe_idx <= 0;
                            row_a <= 4; col_a <= 2; -- Reset Kursor A
                            row_b <= 4; col_b <= 42; -- Reset Kursor B
                        
                        -- Logika Enter
                        elsif enter_in = '1' then
                            if user_select = '0' then 
                                col_a <= 2; if row_a < 25 then row_a <= row_a + 1; else row_a <= 4; end if;
                            else 
                                col_b <= 42; if row_b < 25 then row_b <= row_b + 1; else row_b <= 4; end if;
                            end if;
                        
                        -- Logika Huruf Masuk
                        elsif char_valid = '1' then
                            if user_select = '0' then 
                                screen_ram(row_a * 80 + col_a) <= char_in;
                                if col_a < 38 then col_a <= col_a + 1; else col_a <= 2; if row_a < 25 then row_a <= row_a + 1; else row_a <= 4; end if; end if;
                            else 
                                screen_ram(row_b * 80 + col_b) <= char_in;
                                if col_b < 78 then col_b <= col_b + 1; else col_b <= 42; if row_b < 25 then row_b <= row_b + 1; else row_b <= 4; end if; end if;
                            end if;
                        end if;

                    -- MODE WIPING (MENGHAPUS MEMORI)
                    when WIPING =>
                        -- Hapus 1 lokasi per clock cycle (Sangat Cepat, <1ms total)
                        screen_ram(wipe_idx) <= X"20"; -- Isi Spasi
                        if wipe_idx < 2399 then
                            wipe_idx <= wipe_idx + 1;
                        else
                            state <= NORMAL; -- Selesai menghapus
                        end if;
                end case;
            end if;
        end if;
    end process;

    -- 3. PIPELINE STAGE 1: FETCH DATA
    process(clk)
        variable curr_row, curr_col : integer;
    begin
        if rising_edge(clk) then
            curr_col := h_count / 8;  
            curr_row := v_count / 16; 

            r1_h_count <= h_count; r1_v_count <= v_count;
            r1_text_row <= curr_row; r1_text_col <= curr_col;
            if (h_count < 640 and v_count < 480) then r1_video_on <= '1'; else r1_video_on <= '0'; end if;
            
            r2_h_count <= r1_h_count; r2_v_count <= r1_v_count;
            r2_text_row <= r1_text_row; r2_text_col <= r1_text_col;
            r2_video_on <= r1_video_on;

            -- PILIH KARAKTER
            if curr_row = 1 then -- HEADER
                case curr_col is
                    when 35 => r2_char_code <= X"4D"; when 36 => r2_char_code <= X"4F"; when 37 => r2_char_code <= X"52";
                    when 38 => r2_char_code <= X"53"; when 39 => r2_char_code <= X"45"; when 40 => r2_char_code <= X"20"; 
                    when 41 => r2_char_code <= X"43"; when 42 => r2_char_code <= X"48"; when 43 => r2_char_code <= X"41";
                    when 44 => r2_char_code <= X"54"; when others => r2_char_code <= X"00";
                end case;
            elsif curr_row >= 4 and curr_row <= 25 then -- CHAT
                r2_char_code <= screen_ram(curr_row * 80 + curr_col);
            elsif curr_row = 28 then -- INPUT (FIX GLITCH WARNA DISINI)
                if curr_col = 2 then r2_char_code <= X"28"; -- (
                elsif curr_col = 3 then if user_select='0' then r2_char_code<=X"41"; else r2_char_code<=X"42"; end if;
                elsif curr_col = 4 then r2_char_code <= X"29"; -- )
                elsif curr_col = 6 then r2_char_code <= X"3A"; -- :
                elsif curr_col >= 8 and curr_col < (8 + buf_len) then
                    if morse_buf(curr_col - 8) = '0' then r2_char_code <= X"2E"; else r2_char_code <= X"2D"; end if;
                else r2_char_code <= X"00"; end if;
            else 
                r2_char_code <= X"00"; 
            end if;
            
            r_rom_col_delayed <= std_logic_vector(to_unsigned(r1_h_count mod 8, 3));
        end if;
    end process;

    rom_row <= std_logic_vector(to_unsigned((r1_v_count mod 16) / 2, 3));
    rom_col <= r_rom_col_delayed; -- Pakai Delayed Col agar sinkron

    font_unit: Font_ROM port map (clk=>clk, ascii=>r2_char_code, row=>rom_row, col=>rom_col, pixel=>pixel_data);

    -- LOGIC WATERMARK (HURUF BESAR)
    process(r2_h_count, r2_v_count)
    begin
        is_big_A <= false; is_big_B <= false;
        
        -- Watermark A (Kiri)
        if (r2_v_count > 100 and r2_v_count < 300) then
            if (r2_h_count > 120 and r2_h_count < 140) or (r2_h_count > 180 and r2_h_count < 200) then is_big_A <= true; end if; -- Kaki
            if (r2_h_count > 120 and r2_h_count < 200) and (r2_v_count < 120) then is_big_A <= true; end if; -- Atap
            if (r2_h_count > 120 and r2_h_count < 200) and (r2_v_count > 180 and r2_v_count < 200) then is_big_A <= true; end if; -- Tengah
        end if;

        -- Watermark B (Kanan) - REVISI BENTUK
        if (r2_v_count > 100 and r2_v_count < 300) then
            if (r2_h_count > 440 and r2_h_count < 460) then is_big_B <= true; end if; -- Tiang Kiri
            
            -- Garis Horizontal (Atas, Tengah, Bawah)
            if (r2_h_count >= 460 and r2_h_count < 500) and 
               ((r2_v_count < 120) or (r2_v_count > 190 and r2_v_count < 210) or (r2_v_count > 280)) then 
               is_big_B <= true; 
            end if;
            
            -- Tiang Kanan (Tutup Lengkungan)
            if (r2_h_count >= 500 and r2_h_count < 520) and
               ((r2_v_count > 120 and r2_v_count < 190) or (r2_v_count > 210 and r2_v_count < 280)) then
               is_big_B <= true;
            end if;
        end if;
    end process;

    -- PEWARNAAN FINAL
    process(clk)
    begin
        if rising_edge(clk) then
            vga_red <= "0000"; vga_green <= "0000"; vga_blue <= "0000";
            
            if r2_video_on = '1' then
                -- TEKS
                if pixel_data = '1' then
                    if r2_text_row < 3 then vga_red<="1111"; vga_green<="1111"; vga_blue<="1111"; -- Header Putih
                    elsif r2_text_row >= 4 and r2_text_row <= 25 then vga_red<="1111"; vga_green<="1111"; vga_blue<="1111"; -- Chat Putih
                    elsif r2_text_row = 28 then -- INPUT ZONE (HANYA BARIS 28 YANG BERWARNA)
                        if r2_text_col = 3 then 
                            if user_select = '0' then vga_green <= "1111"; vga_blue <= "1111"; -- A Cyan
                            else vga_red <= "1111"; vga_green <= "1111"; end if; -- B Kuning
                        else
                            vga_red <= "1111"; vga_green <= "1111"; vga_blue <= "1111";
                        end if;
                    end if;
                
                -- BACKGROUND
                else
                    if r2_text_row=2 or r2_text_row=26 then vga_blue<="1111"; end if; -- Garis Batas
                    if r2_text_col=40 and r2_text_row>=4 and r2_text_row<=25 then vga_blue<="0100"; end if; -- Garis Tengah
                    
                    if is_big_A then vga_blue <= "0011"; vga_green <= "0011"; end if; -- Watermark A
                    if is_big_B then vga_red <= "0011"; vga_green <= "0011"; end if; -- Watermark B

                    if r2_text_row < 3 then vga_blue <= "0100"; end if; -- Background Header
                end if;
            end if;
        end if;
    end process;

end Behavioral;