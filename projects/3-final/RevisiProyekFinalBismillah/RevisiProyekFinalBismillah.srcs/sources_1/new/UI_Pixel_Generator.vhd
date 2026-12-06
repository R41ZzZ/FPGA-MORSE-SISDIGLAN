library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity UI_Pixel_Generator is
    Port (
        clk           : in STD_LOGIC;
        video_on      : in STD_LOGIC;
        pixel_x       : in STD_LOGIC_VECTOR(9 downto 0);
        pixel_y       : in STD_LOGIC_VECTOR(9 downto 0);
        state_mode    : in STD_LOGIC_VECTOR(1 downto 0);
        cursor_pos    : in STD_LOGIC_VECTOR(1 downto 0);
        input_mode    : in STD_LOGIC;
        
        addr_read_curr : out INTEGER range 0 to 255; 
        data_curr      : in STD_LOGIC_VECTOR(7 downto 0);
        addr_read_hist : out INTEGER range 0 to 255;
        data_hist      : in STD_LOGIC_VECTOR(7 downto 0);
        
        vga_red, vga_green, vga_blue : out STD_LOGIC_VECTOR(3 downto 0)
    );
end UI_Pixel_Generator;

architecture Behavioral of UI_Pixel_Generator is
    component Font_Rom
        Port ( clk : in STD_LOGIC; char_code : in STD_LOGIC_VECTOR(7 downto 0);
               row_addr : in STD_LOGIC_VECTOR(2 downto 0); row_data : out STD_LOGIC_VECTOR(7 downto 0));
    end component;

    signal pix_x, pix_y : integer;
    signal char_code_req, font_pixels : std_logic_vector(7 downto 0);
    signal font_bit : std_logic;
    signal grid_col, grid_row : integer;
    signal current_char_menu : std_logic_vector(7 downto 0);

begin
    pix_x <= to_integer(unsigned(pixel_x));
    pix_y <= to_integer(unsigned(pixel_y));
    
    -- Sistem Grid 32x32 Pixel (Full Screen Scale)
    grid_col <= to_integer(unsigned(pixel_x(9 downto 5))); 
    grid_row <= to_integer(unsigned(pixel_y(9 downto 5))); 

    -- Alamat RAM Buffer
    addr_read_hist <= grid_col - 1 when grid_col >= 1 else 0;
    addr_read_curr <= grid_col - 11 when grid_col >= 11 else 0;

    -- Generator Teks Menu
    process(grid_row, grid_col)
    begin
        current_char_menu <= x"00"; 
        if grid_row = 3 then -- JUDUL
            case grid_col is when 8=>current_char_menu<=x"4D"; when 9=>current_char_menu<=x"4F"; when 10=>current_char_menu<=x"52"; when 11=>current_char_menu<=x"53"; when 12=>current_char_menu<=x"45"; when 14=>current_char_menu<=x"43"; when 15=>current_char_menu<=x"48"; when 16=>current_char_menu<=x"41"; when 17=>current_char_menu<=x"54"; when others => null; end case;
        elsif grid_row = 8 then -- CHAT BARU
            case grid_col is when 8=>current_char_menu<=x"43"; when 9=>current_char_menu<=x"48"; when 10=>current_char_menu<=x"41"; when 11=>current_char_menu<=x"54"; when 13=>current_char_menu<=x"42"; when 14=>current_char_menu<=x"41"; when 15=>current_char_menu<=x"52"; when 16=>current_char_menu<=x"55"; when others => null; end case;
        elsif grid_row = 10 then -- CHAT LAMA
            case grid_col is when 8=>current_char_menu<=x"43"; when 9=>current_char_menu<=x"48"; when 10=>current_char_menu<=x"41"; when 11=>current_char_menu<=x"54"; when 13=>current_char_menu<=x"4C"; when 14=>current_char_menu<=x"41"; when 15=>current_char_menu<=x"4D"; when 16=>current_char_menu<=x"41"; when others => null; end case;
        end if;
    end process;

    -- Selector Data Font
    process(state_mode, grid_col, current_char_menu, data_hist, data_curr)
    begin
        if state_mode = "00" then char_code_req <= current_char_menu;
        else if grid_col < 10 then char_code_req <= data_hist; else char_code_req <= data_curr; end if; end if;
    end process;

    font_unit: Font_Rom port map(clk, char_code_req, pixel_y(4 downto 2), font_pixels);
    font_bit <= font_pixels(7 - to_integer(unsigned(pixel_x(4 downto 2))));

    -- Pewarnaan
    process(clk)
    begin
        if rising_edge(clk) then
            if video_on = '0' then vga_red<=x"0"; vga_green<=x"0"; vga_blue<=x"0"; else
                vga_red<=x"0"; vga_green<=x"0"; vga_blue<=x"0";
                if state_mode="00" then
                    if font_bit='1' then
                        if grid_row=3 then vga_green<=x"F"; vga_blue<=x"F"; -- Cyan
                        elsif grid_row=8 then if cursor_pos="00" then vga_red<=x"F"; vga_green<=x"F"; else vga_red<=x"8"; vga_green<=x"8"; vga_blue<=x"8"; end if;
                        elsif grid_row=10 then if cursor_pos="01" then vga_red<=x"F"; vga_green<=x"F"; else vga_red<=x"8"; vga_green<=x"8"; vga_blue<=x"8"; end if; end if;
                    end if;
                    if grid_col=6 and ((grid_row=8 and cursor_pos="00") or (grid_row=10 and cursor_pos="01")) then vga_red<=x"F"; vga_green<=x"F"; end if;
                elsif state_mode="10" then
                    if grid_row=0 then if input_mode='0' then vga_blue<=x"F"; else vga_red<=x"F"; end if; end if;
                    if grid_row>=3 and grid_row<=10 then
                        if grid_col<=9 then if font_bit='1' then vga_red<=x"F"; vga_green<=x"F"; vga_blue<=x"F"; else vga_blue<=x"6"; end if;
                        elsif grid_col>=11 and grid_col<=19 then if font_bit='1' then vga_red<=x"F"; vga_green<=x"F"; vga_blue<=x"F"; else vga_green<=x"6"; end if; end if;
                    end if;
                end if;
            end if;
        end if;
    end process;
end Behavioral;