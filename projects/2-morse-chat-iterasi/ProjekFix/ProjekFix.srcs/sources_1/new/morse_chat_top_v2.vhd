library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity morse_chat_top is
    Port (
        clk        : in  std_logic; -- 100 MHz clock
        reset      : in  std_logic; -- BTNC

        ps2_clk    : in  std_logic;
        ps2_data   : in  std_logic;

        hsync      : out std_logic;
        vsync      : out std_logic;
        vga_r      : out std_logic_vector(3 downto 0);
        vga_g      : out std_logic_vector(3 downto 0);
        vga_b      : out std_logic_vector(3 downto 0)
    );
end morse_chat_top;


architecture Behavioral of morse_chat_top is

    --------------------------------------------------------------------
    --  KONSTANTA BRAM
    --------------------------------------------------------------------
    constant BRAM_DEPTH  : integer := 8192;
    constant BRAM_WIDTH  : integer := 41;
    constant ADDR_WIDTH  : integer := 13;

    --------------------------------------------------------------------
    --  SINYAL PS/2 KEYBOARD
    --------------------------------------------------------------------
    signal kb_ascii_out   : std_logic_vector(7 downto 0);
    signal kb_new_char    : std_logic;
    signal kb_f2_pressed  : std_logic;
    signal kb_tab_pressed : std_logic;

    --------------------------------------------------------------------
    --  SINYAL PARSER MORSE
    --------------------------------------------------------------------
    signal parser_morse_out   : std_logic_vector(31 downto 0);
    signal parser_letter_done : std_logic;
    signal parser_word_done   : std_logic;
    signal parser_enter_done  : std_logic;

    --------------------------------------------------------------------
    --  SINYAL KAMUS MORSE → ASCII
    --------------------------------------------------------------------
    signal dict_ascii_out : std_logic_vector(7 downto 0);

    --------------------------------------------------------------------
    --  SINYAL BRAM (WRITE / READ)
    --------------------------------------------------------------------
    signal mem_w_en   : std_logic;
    signal mem_w_addr : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal mem_w_data : std_logic_vector(BRAM_WIDTH-1 downto 0);

    signal mem_r_addr : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal mem_r_data : std_logic_vector(BRAM_WIDTH-1 downto 0);

    --------------------------------------------------------------------
    --  KONTROL MODE & USER
    --------------------------------------------------------------------
    signal ctrl_mode_sel : std_logic;   -- 0 = chat mode, 1 = morse mode
    signal ctrl_user_sel : std_logic;   -- 0 = user A, 1 = user B

    --------------------------------------------------------------------
    --  VGA SYNC SIGNALS
    --------------------------------------------------------------------
    signal pix_en      : std_logic;
    signal video_on    : std_logic;
    signal pixel_x     : integer range 0 to 639;
    signal pixel_y     : integer range 0 to 479;

begin

    --------------------------------------------------------------------
    -- 1. PS/2 KEYBOARD MODULE
    --------------------------------------------------------------------
    ps2_keyboard_inst : entity work.ps2_keyboard
        port map (
            clk         => clk,
            ps2_clk     => ps2_clk,
            ps2_data    => ps2_data,
            ascii_out   => kb_ascii_out,
            new_char    => kb_new_char,
            f2_pressed  => kb_f2_pressed,
            tab_pressed => kb_tab_pressed
        );

    --------------------------------------------------------------------
    -- 2. MORSE PARSER
    --------------------------------------------------------------------
    morse_parser_inst : entity work.morse_parser
        port map (
            clk            => clk,
            reset          => reset,
            ascii_in       => kb_ascii_out,
            new_char_in    => kb_new_char,
            morse_out      => parser_morse_out,
            letter_done    => parser_letter_done,
            word_space_done=> parser_word_done,
            enter_done     => parser_enter_done
        );

    --------------------------------------------------------------------
    -- 3. MORSE → ASCII DICTIONARY
    --------------------------------------------------------------------
    morse_to_ascii_inst : entity work.morse_to_ascii
        port map (
            clk       => clk,
            morse_in  => parser_morse_out,
            ascii_out => dict_ascii_out
        );

    --------------------------------------------------------------------
    -- 4. SHARED MEMORY (BRAM)
    --------------------------------------------------------------------
    shared_memory_inst : entity work.shared_memory
        generic map (
            RAM_DEPTH  => BRAM_DEPTH,
            DATA_WIDTH => BRAM_WIDTH,
            ADDR_WIDTH => ADDR_WIDTH
        )
        port map (
            clk      => clk,
            w_en     => mem_w_en,
            w_addr   => mem_w_addr,
            d_in     => mem_w_data,
            r_addr   => mem_r_addr,
            d_out    => mem_r_data
        );

    --------------------------------------------------------------------
    -- 5. CHAT CONTROLLER (LOGIKA CHAT)
    --------------------------------------------------------------------
    chat_controller_inst : entity work.chat_controller
        generic map (
            BRAM_DEPTH => BRAM_DEPTH,
            BRAM_WIDTH => BRAM_WIDTH,
            ADDR_WIDTH => ADDR_WIDTH
        )
        port map (
            clk        => clk,
            reset      => reset,
            f2_pressed => kb_f2_pressed,
            tab_pressed=> kb_tab_pressed,

            letter_done     => parser_letter_done,
            word_space_done => parser_word_done,
            enter_done      => parser_enter_done,

            morse_data_in => parser_morse_out,
            ascii_data_in => dict_ascii_out,

            mode_sel   => ctrl_mode_sel,
            user_sel   => ctrl_user_sel,

            mem_w_en   => mem_w_en,
            mem_w_addr => mem_w_addr,
            mem_w_data => mem_w_data
        );

    --------------------------------------------------------------------
    -- 6. VGA SYNC GENERATOR
    --------------------------------------------------------------------
    vga_sync_inst : entity work.vga_sync
        port map (
            clk      => clk,
            pix_en   => pix_en,
            hsync    => hsync,
            vsync    => vsync,
            video_on => video_on,
            pixel_x  => pixel_x,
            pixel_y  => pixel_y
        );

    --------------------------------------------------------------------
    -- 7. VGA CHAT DISPLAY (UI + FONT + RENDERING)
    --------------------------------------------------------------------
    vga_chat_display_inst : entity work.vga_chat_display
        generic map (
            BRAM_DEPTH => BRAM_DEPTH,
            BRAM_WIDTH => BRAM_WIDTH,
            ADDR_WIDTH => ADDR_WIDTH
        )
        port map (
            clk        => clk,
            reset      => reset,
            pix_en     => pix_en,
            pixel_x    => pixel_x,
            pixel_y    => pixel_y,
            video_on   => video_on,

            mode_sel   => ctrl_mode_sel,
            user_sel   => ctrl_user_sel,

            vga_r      => vga_r,
            vga_g      => vga_g,
            vga_b      => vga_b,

            mem_r_addr => mem_r_addr,
            mem_r_data => mem_r_data
        );

end Behavioral;