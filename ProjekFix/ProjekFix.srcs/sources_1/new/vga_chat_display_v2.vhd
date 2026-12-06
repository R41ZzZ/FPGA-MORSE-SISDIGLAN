library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity vga_chat_display is
    generic (
        BRAM_DEPTH  : integer := 8192;
        BRAM_WIDTH  : integer := 41;
        ADDR_WIDTH  : integer := 13
    );
    Port (
        clk        : in  std_logic;
        reset      : in  std_logic;

        pix_en     : in  std_logic;
        pixel_x    : in  integer range 0 to 639;
        pixel_y    : in  integer range 0 to 479;
        video_on   : in  std_logic;

        mode_sel   : in  std_logic;        -- 0 = alphabet view, 1 = raw morse view
        user_sel   : in  std_logic;        -- (bubble color based on user)

        mem_r_addr : out std_logic_vector(ADDR_WIDTH-1 downto 0);
        mem_r_data : in  std_logic_vector(BRAM_WIDTH-1 downto 0);

        vga_r      : out std_logic_vector(3 downto 0);
        vga_g      : out std_logic_vector(3 downto 0);
        vga_b      : out std_logic_vector(3 downto 0)
    );
end vga_chat_display;

architecture Behavioral of vga_chat_display is

    ----------------------------------------------------------------------
    -- BASIC CONSTANTS
    ----------------------------------------------------------------------
    constant CHAR_W : integer := 8;
    constant CHAR_H : integer := 16;

    constant COLS   : integer := 80;
    constant ROWS   : integer := 30;

    ----------------------------------------------------------------------
    -- VRAM 80x30 GRID
    ----------------------------------------------------------------------
    type vram_t is array (0 to ROWS-1, 0 to COLS-1)
         of std_logic_vector(7 downto 0);

    signal vram : vram_t;

    signal bram_ptr : integer range 0 to BRAM_DEPTH-1 := 0;

    ----------------------------------------------------------------------
    -- CHARACTER / PIXEL MAPPING
    ----------------------------------------------------------------------
    signal char_x  : integer range 0 to COLS-1;
    signal char_y  : integer range 0 to ROWS-1;
    signal bit_x   : integer range 0 to CHAR_W-1;
    signal bit_y   : integer range 0 to CHAR_H-1;

    signal current_char   : std_logic_vector(7 downto 0);
    signal effective_char : std_logic_vector(7 downto 0);

    ----------------------------------------------------------------------
    -- FONT ROM (SYNTHESIZABLE VERSION)
    ----------------------------------------------------------------------
    type font_array is array (0 to 4095) of std_logic_vector(7 downto 0);
    signal FONT_ROM : font_array := (others => (others => '0'));

    -- Ask Vivado to implement this ROM as Block RAM
    attribute rom_style : string;
    attribute rom_style of FONT_ROM : signal is "block";

    -- Load from file font8x16.mem
    attribute INIT_FILE : string;
    attribute INIT_FILE of FONT_ROM : signal is "font8x16.mem";

    signal font_row   : std_logic_vector(7 downto 0);
    signal font_pixel : std_logic;

    ----------------------------------------------------------------------
    -- COLORS
    ----------------------------------------------------------------------
    signal R, G, B : std_logic_vector(3 downto 0);

    constant COL_BLACK  : std_logic_vector(11 downto 0) := "000000000000";
    constant COL_WHITE  : std_logic_vector(11 downto 0) := "111111111111";
    constant COL_BG     : std_logic_vector(11 downto 0) := "110011001100";  -- background
    constant COL_HEADER : std_logic_vector(11 downto 0) := "001100110011";  -- header/footer

    constant COL_BUB_A  : std_logic_vector(11 downto 0) := "100110011001";  -- bubble kiri
    constant COL_BUB_B  : std_logic_vector(11 downto 0) := "111111110000";  -- bubble kanan

    constant COL_TEXT   : std_logic_vector(11 downto 0) := "000000000000";  -- black text

    constant HEADER_H : integer := 40;
    constant FOOTER_H : integer := 40;

    constant CHAT_TOP : integer := HEADER_H;
    constant CHAT_BOT : integer := 480 - FOOTER_H;

begin

    ----------------------------------------------------------------------
    -- PIXEL → CHARACTER POSITION
    ----------------------------------------------------------------------
    char_x <= pixel_x / CHAR_W;
    char_y <= pixel_y / CHAR_H;

    bit_x  <= 7 - (pixel_x mod CHAR_W);
    bit_y  <= (pixel_y mod CHAR_H);

    ----------------------------------------------------------------------
    -- VRAM UPDATE FROM BRAM (SCROLLING TEXT)
    ----------------------------------------------------------------------
    process(clk)
        variable entry      : std_logic_vector(BRAM_WIDTH-1 downto 0);
        variable ascii_char : std_logic_vector(7 downto 0);
    begin
        if rising_edge(clk) then

            if reset = '1' then
                bram_ptr <= 0;

                -- Clear VRAM
                for r in 0 to ROWS-1 loop
                    for c in 0 to COLS-1 loop
                        vram(r,c) <= x"20";
                    end loop;
                end loop;

            else
                mem_r_addr <= std_logic_vector(to_unsigned(bram_ptr, ADDR_WIDTH));
                entry      := mem_r_data;
                ascii_char := entry(7 downto 0);

                if ascii_char /= x"00" then
                    -- Scroll upwards
                    for r in 0 to ROWS-2 loop
                        for c in 0 to COLS-1 loop
                            vram(r,c) <= vram(r+1,c);
                        end loop;
                    end loop;

                    -- Insert new bottom line
                    vram(ROWS-1, 0) <= ascii_char;
                    for c in 1 to COLS-1 loop
                        vram(ROWS-1,c) <= x"20";
                    end loop;

                    bram_ptr <= (bram_ptr + 1) mod BRAM_DEPTH;
                end if;

            end if;
        end if;
    end process;

    ----------------------------------------------------------------------
    -- READ CURRENT CHARACTER
    ----------------------------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
            current_char <= vram(char_y, char_x);
        end if;
    end process;

    ----------------------------------------------------------------------
    -- MODE SELECTION
    ----------------------------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
            if mode_sel = '0' then
                effective_char <= current_char;    -- alphabet mode
            else
                effective_char <= current_char;    -- raw morse mode
            end if;
        end if;
    end process;

    ----------------------------------------------------------------------
    -- FONT LOOKUP
    ----------------------------------------------------------------------
    process(clk)
        variable idx : integer;
        variable val : integer;
    begin
        if rising_edge(clk) then

            val := to_integer(unsigned(effective_char));

            if val < 128 then
                idx := val * 16 + bit_y;
                font_row <= FONT_ROM(idx);
            else
                font_row <= (others => '0');
            end if;

            font_pixel <= font_row(bit_x);

        end if;
    end process;

    ----------------------------------------------------------------------
    -- PIXEL COLOR GENERATOR
    ----------------------------------------------------------------------
    process(clk)
        variable rgb          : std_logic_vector(11 downto 0);
        variable bubble_color : std_logic_vector(11 downto 0);
    begin
        if rising_edge(clk) then

            -- Default background
            rgb := COL_BG;

            --------------------------------------------------------------
            -- HEADER
            --------------------------------------------------------------
            if pixel_y < HEADER_H then
                rgb := COL_HEADER;

            --------------------------------------------------------------
            -- FOOTER
            --------------------------------------------------------------
            elsif pixel_y >= CHAT_BOT then
                rgb := COL_HEADER;

            --------------------------------------------------------------
            -- MAIN CHAT
            --------------------------------------------------------------
            else
                if char_x < COLS/2 then
                    bubble_color := COL_BUB_A;  -- left bubble
                else
                    bubble_color := COL_BUB_B;  -- right bubble
                end if;

                if font_pixel = '1' then
                    rgb := COL_TEXT;
                else
                    rgb := bubble_color;
                end if;

            end if;

            if video_on = '0' then
                rgb := COL_BLACK;
            end if;

            R <= rgb(11 downto 8);
            G <= rgb(7 downto 4);
            B <= rgb(3 downto 0);

        end if;
    end process;

    vga_r <= R;
    vga_g <= G;
    vga_b <= B;

end Behavioral;