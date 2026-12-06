library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- PERBAIKAN FINAL (V-FIX):
-- 1. Menyambungkan 'reset' ke 'vga_disp_inst' (Sudah Anda lakukan)
-- 2. PERBAIKAN: Menyambungkan 'reset' ke 'ps2_kb_inst'
-- 3. PERBAIKAN: Menyambungkan 'reset' ke 'sync_inst'

entity morse_chat_top is
Port (
    clk : in std_logic;
    reset : in std_logic;
    ps2_clk : in std_logic;
    ps2_data : in std_logic;
    hsync : out std_logic;
    vsync : out std_logic;
    vga_r : out std_logic_vector(3 downto 0);
    vga_g : out std_logic_vector(3 downto 0);
    vga_b : out std_logic_vector(3 downto 0)
);
end morse_chat_top;

architecture Behavioral of morse_chat_top is

    -- BRAM Utama (Riwayat Chat)
    constant BRAM_DEPTH : integer := 8192;
    constant BRAM_WIDTH : integer := 41;
    constant ADDR_WIDTH : integer := 13;
    
    -- BRAM Baru (Input Line)
    constant LINE_BRAM_DEPTH : integer := 80;
    constant LINE_BRAM_WIDTH : integer := 8;
    constant LINE_ADDR_WIDTH : integer := 7;
    
    -- Sinyal Keyboard
    signal kb_ascii_out : std_logic_vector(7 downto 0);
    signal kb_new_char : std_logic;
    signal kb_f2_pressed : std_logic;
    signal kb_tab_pressed : std_logic;
    
    -- Sinyal Parser (Logika Asli)
    signal parser_morse_out : std_logic_vector(31 downto 0);
    signal parser_letter_done : std_logic;
    signal parser_word_done : std_logic;
    signal parser_enter_done : std_logic;
    signal dict_ascii_out : std_logic_vector(7 downto 0);
    
    -- Sinyal BRAM Utama (Riwayat Chat)
    signal mem_w_en : std_logic;
    signal mem_w_addr : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal mem_w_data : std_logic_vector(BRAM_WIDTH-1 downto 0);
    signal mem_r_addr : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal mem_r_data : std_logic_vector(BRAM_WIDTH-1 downto 0);
    
    signal ctrl_mode_sel : std_logic;
    signal ctrl_user_sel : std_logic;
    
    -- Sinyal VGA
    signal vga_pix_en : std_logic;
    signal vga_video_on : std_logic;
    signal vga_pixel_x : integer range 0 to 639;
    signal vga_pixel_y : integer range 0 to 479;
    
    -- Sinyal BRAM Baru (Input Line)
    signal line_w_en : std_logic;
    signal line_w_addr : std_logic_vector(LINE_ADDR_WIDTH-1 downto 0);
    signal line_w_data : std_logic_vector(LINE_BRAM_WIDTH-1 downto 0);
    signal line_r_addr : std_logic_vector(LINE_ADDR_WIDTH-1 downto 0);
    signal line_r_data : std_logic_vector(LINE_BRAM_WIDTH-1 downto 0);

begin

    -- 1. Modul Input Keyboard
    ps2_kb_inst: entity work.ps2_keyboard
    port map (
        clk => clk,
        reset => reset, -- PERBAIKAN: Port reset DISAMBUNGKAN
        ps2_clk => ps2_clk,
        ps2_data => ps2_data,
        ascii_out => kb_ascii_out,
        new_char => kb_new_char,
        f2_pressed => kb_f2_pressed,
        tab_pressed => kb_tab_pressed
    );
    
    -- 2. Modul Parser Morse
    parser_inst: entity work.morse_parser
    port map (
        clk => clk,
        reset => reset,
        ascii_in => kb_ascii_out,
        new_char_in => kb_new_char,
        morse_out => parser_morse_out,
        letter_done => parser_letter_done,
        word_space_done => parser_word_done,
        enter_done => parser_enter_done
    );
    
    -- 3. Modul Kamus Morse
    dict_inst: entity work.morse_to_ascii
    port map (
        clk => clk,
        morse_in => parser_morse_out,
        ascii_out => dict_ascii_out
    );
    
    -- 4. Modul BRAM FIFO Utama (Chat History)
    mem_inst: entity work.shared_memory
    generic map (
        RAM_DEPTH => BRAM_DEPTH,
        DATA_WIDTH => BRAM_WIDTH,
        ADDR_WIDTH => ADDR_WIDTH
    )
    port map (
        clk => clk,
        w_en => mem_w_en,
        w_addr => mem_w_addr,
        d_in => mem_w_data,
        r_addr => mem_r_addr,
        d_out => mem_r_data
    );
    
    -- 5. Modul Kontrol Utama
    chat_ctrl_inst: entity work.chat_controller
    generic map (
        BRAM_DEPTH => BRAM_DEPTH,
        BRAM_WIDTH => BRAM_WIDTH,
        ADDR_WIDTH => ADDR_WIDTH
    )
    port map (
        clk => clk,
        reset => reset,
        f2_pressed => kb_f2_pressed,
        tab_pressed => kb_tab_pressed,
        letter_done => parser_letter_done,
        word_space_done => parser_word_done,
        enter_done => parser_enter_done,
        morse_data_in => parser_morse_out,
        ascii_data_in => dict_ascii_out,
        mode_sel => ctrl_mode_sel,
        user_sel => ctrl_user_sel,
        mem_w_en => mem_w_en,
        mem_w_addr => mem_w_addr,
        mem_w_data => mem_w_data
    );

    -- 6. Modul BRAM Baru (Input Line)
    line_bram_inst: entity work.input_line_bram
    generic map (
        RAM_DEPTH => LINE_BRAM_DEPTH,
        DATA_WIDTH => LINE_BRAM_WIDTH,
        ADDR_WIDTH => LINE_ADDR_WIDTH
    )
    port map (
        clk => clk,
        w_en_a => line_w_en,
        w_addr_a => line_w_addr,
        d_in_a => line_w_data,
        r_addr_b => line_r_addr,
        d_out_b => line_r_data
    );

    -- 7. Modul Kontroler Input Line (Baru)
    line_ctrl_inst: entity work.input_line_controller
    generic map (
        BRAM_DEPTH => LINE_BRAM_DEPTH,
        ADDR_WIDTH => LINE_ADDR_WIDTH
    )
    port map (
        clk => clk,
        reset => reset,
        new_char_in => kb_new_char,
        ascii_in => kb_ascii_out,
        enter_done => parser_enter_done,
        mem_w_en => line_w_en,
        mem_w_addr => line_w_addr,
        mem_w_data => line_w_data
    );
    
    -- 8. Instansiasi vga_sync
    sync_inst: entity work.vga_sync
    port map (
        clk => clk,
        reset => reset, -- PERBAIKAN: Port reset DISAMBUNGKAN
        pix_en => vga_pix_en,
        hsync => hsync,
        vsync => vsync,
        video_on => vga_video_on,
        pixel_x => vga_pixel_x,
        pixel_y => vga_pixel_y
    );
    
    -- 9. Instansiasi vga_chat_display (Modul yang Dirombak)
    vga_disp_inst: entity work.vga_chat_display
    generic map (
        BRAM_DEPTH => BRAM_DEPTH,
        BRAM_WIDTH => BRAM_WIDTH,
        ADDR_WIDTH => ADDR_WIDTH,
        LINE_BRAM_DEPTH => LINE_BRAM_DEPTH,
        LINE_BRAM_WIDTH => LINE_BRAM_WIDTH,
        LINE_ADDR_WIDTH => LINE_ADDR_WIDTH
    )
    port map (
        clk => clk,
        reset => reset, -- PERBAIKAN: Port reset DISAMBUNGKAN (Sudah Anda lakukan)
        pix_en => vga_pix_en,
        pixel_x => vga_pixel_x,
        pixel_y => vga_pixel_y,
        video_on => vga_video_on,
        mode_sel => ctrl_mode_sel,
        user_sel => ctrl_user_sel,
        vga_r => vga_r,
        vga_g => vga_g,
        vga_b => vga_b,
        mem_r_addr => mem_r_addr,
        mem_r_data => mem_r_data,
        line_mem_r_addr => line_r_addr,
        line_mem_r_data => line_r_data
    );

end Behavioral;