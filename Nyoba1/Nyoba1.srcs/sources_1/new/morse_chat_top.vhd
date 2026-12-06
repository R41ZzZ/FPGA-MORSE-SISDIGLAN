library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah MODUL TOP-LEVEL
-- PERBAIKAN:
-- 1. Menghubungkan CLK ke dict_inst (morse_to_ascii)
-- 2. Menggunakan tipe data INTEGER untuk sinyal VGA (vga_pixel_x, vga_pixel_y)

entity morse_chat_top is
    Port ( 
        clk        : in  std_logic; -- 100MHz clock
        reset      : in  std_logic; -- Tombol reset
        ps2_clk    : in  std_logic;
        ps2_data   : in  std_logic;
        
        -- Port VGA
        hsync      : out std_logic;
        vsync      : out std_logic;
        vga_r      : out std_logic_vector(3 downto 0); 
        vga_g      : out std_logic_vector(3 downto 0); 
        vga_b      : out std_logic_vector(3 downto 0)
    );
end morse_chat_top;

architecture Behavioral of morse_chat_top is

    -- Konstanta Ukuran Memori
    constant ADDR_WIDTH : integer := 13;
    constant DATA_WIDTH : integer := 41;

    -- === Sinyal ("Kabel") antar Modul ===
    
    -- 1. Sinyal Keyboard
    signal kb_ascii_out   : std_logic_vector(7 downto 0);
    signal kb_new_char    : std_logic;
    signal kb_f2_pressed  : std_logic;
    signal kb_tab_pressed : std_logic;

    -- 2. Sinyal Parser
    signal parser_morse_out   : std_logic_vector(31 downto 0);
    signal parser_letter_done : std_logic;
    signal parser_word_done   : std_logic;
    signal parser_enter_done  : std_logic;
    
    -- 3. Sinyal Kamus
    signal dict_ascii_out : std_logic_vector(7 downto 0);
    
    -- 4. Sinyal Memori
    signal mem_w_en   : std_logic;
    signal mem_w_addr : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal mem_w_data : std_logic_vector(DATA_WIDTH-1 downto 0);
    signal mem_r_addr : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal mem_r_data : std_logic_vector(DATA_WIDTH-1 downto 0);

    -- 5. Sinyal Kontrol
    signal ctrl_mode_sel : std_logic;
    signal ctrl_user_sel : std_logic;
    
    -- 6. Sinyal VGA (Tipe INTEGER agar konsisten)
    signal vga_pix_en    : std_logic;
    signal vga_video_on  : std_logic;
    signal vga_pixel_x   : integer range 0 to 639;
    signal vga_pixel_y   : integer range 0 to 479;

begin

    -- === Instansiasi Modul ===

    -- 1. Modul Input Keyboard
    ps2_kb_inst: entity work.ps2_keyboard
        port map (
            clk => clk, ps2_clk => ps2_clk, ps2_data => ps2_data,
            ascii_out => kb_ascii_out, new_char => kb_new_char,
            f2_pressed => kb_f2_pressed, tab_pressed => kb_tab_pressed
        );

    -- 2. Modul Parser Morse
    parser_inst: entity work.morse_parser
        port map (
            clk => clk, reset => reset, ascii_in => kb_ascii_out,
            new_char_in => kb_new_char, morse_out => parser_morse_out,
            letter_done => parser_letter_done, word_space_done => parser_word_done,
            enter_done => parser_enter_done
        );

    -- 3. Modul Kamus Morse (PERBAIKAN: ditambahkan port clock)
    dict_inst: entity work.morse_to_ascii
        port map (
            clk       => clk, -- Ditambahkan clock
            morse_in  => parser_morse_out,
            ascii_out => dict_ascii_out
        );
        
    -- 4. Modul Memori
    mem_inst: entity work.shared_memory
        generic map (ADDR_WIDTH => ADDR_WIDTH, DATA_WIDTH => DATA_WIDTH)
        port map (
            clk => clk, w_en => mem_w_en, w_addr => mem_w_addr,
            d_in => mem_w_data, r_addr => mem_r_addr, d_out => mem_r_data
        );

    -- 5. Modul Kontrol Utama
    chat_ctrl_inst: entity work.chat_controller
        generic map (ADDR_WIDTH => ADDR_WIDTH, DATA_WIDTH => DATA_WIDTH)
        port map (
            clk => clk, reset => reset, f2_pressed => kb_f2_pressed,
            tab_pressed => kb_tab_pressed, letter_done => parser_letter_done,
            word_space_done => parser_word_done, enter_done => parser_enter_done,
            morse_data_in => parser_morse_out, ascii_data_in => dict_ascii_out,
            mode_sel => ctrl_mode_sel, user_sel => ctrl_user_sel,
            mem_w_en => mem_w_en, mem_w_addr => mem_w_addr, mem_w_data => mem_w_data
        );
        
    -- 6. Instansiasi vga_sync (menggunakan port integer)
    sync_inst: entity work.vga_sync
        port map (
            clk        => clk,
            pix_en     => vga_pix_en,
            hsync      => hsync,
            vsync      => vsync,
            video_on   => vga_video_on,
            pixel_x    => vga_pixel_x,
            pixel_y    => vga_pixel_y
        );
        
    -- 7. Instansiasi vga_chat_display (menggunakan port integer)
    vga_disp_inst: entity work.vga_chat_display
        generic map (ADDR_WIDTH => ADDR_WIDTH, DATA_WIDTH => DATA_WIDTH)
        port map (
            clk        => clk,
            pix_en     => vga_pix_en,
            pixel_x    => vga_pixel_x,
            pixel_y    => vga_pixel_y,
            video_on   => vga_video_on,
            mode_sel   => ctrl_mode_sel,
            user_sel   => ctrl_user_sel,
            vga_r      => vga_r,
            vga_g      => vga_g,
            vga_b      => vga_b,
            mem_r_addr => mem_r_addr,
            mem_r_data => mem_r_data
        );

end Behavioral;