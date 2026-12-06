library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Top_Morse_System is
    Port (
        clk      : in STD_LOGIC;
        btnC     : in STD_LOGIC;
        PS2Clk   : in STD_LOGIC;
        PS2Data  : in STD_LOGIC;
        vgaRed   : out STD_LOGIC_VECTOR(3 downto 0);
        vgaGreen : out STD_LOGIC_VECTOR(3 downto 0);
        vgaBlue  : out STD_LOGIC_VECTOR(3 downto 0);
        Hsync    : out STD_LOGIC;
        Vsync    : out STD_LOGIC
    );
end Top_Morse_System;

architecture Behavioral of Top_Morse_System is
    component ps2_keyboard Port ( clk, reset, ps2_clk, ps2_data : in STD_LOGIC; scan_code:out STD_LOGIC_VECTOR(7 downto 0); scan_ready:out STD_LOGIC ); end component;
    
    component Input_Mapper Port ( clk, reset, scan_ready : in STD_LOGIC; scan_code:in STD_LOGIC_VECTOR(7 downto 0); 
                                  morse_input:out STD_LOGIC_VECTOR(1 downto 0); trigger:out STD_LOGIC; 
                                  toggle_user, send_msg, backspace, clear_chat : out STD_LOGIC ); end component;
    
    component Morse_Decoder Port ( clk, reset : in STD_LOGIC; morse_input:in STD_LOGIC_VECTOR(1 downto 0); trigger, backspace_in :in STD_LOGIC; 
                                   ascii_out:out STD_LOGIC_VECTOR(7 downto 0); char_ready:out STD_LOGIC;
                                   morse_buf_out:out STD_LOGIC_VECTOR(4 downto 0); buf_len_out:out INTEGER ); end component;
    
    component VGA_Chat_Display Port ( clk, reset : in STD_LOGIC; char_in:in STD_LOGIC_VECTOR(7 downto 0); char_valid:in STD_LOGIC;
                                      morse_buf:in STD_LOGIC_VECTOR(4 downto 0); buf_len:in INTEGER; user_select, enter_in, clear_in : in STD_LOGIC;
                                      vga_hsync, vga_vsync : out STD_LOGIC; vga_red, vga_green, vga_blue : out STD_LOGIC_VECTOR(3 downto 0) ); end component;

    signal w_scan_code  : STD_LOGIC_VECTOR(7 downto 0);
    signal w_scan_ready, w_trigger, w_toggle_user, w_send_msg, w_char_ready, w_backspace, w_clear_chat : STD_LOGIC;
    signal w_morse_input : STD_LOGIC_VECTOR(1 downto 0);
    signal w_ascii_out   : STD_LOGIC_VECTOR(7 downto 0);
    signal w_morse_buf   : STD_LOGIC_VECTOR(4 downto 0);
    signal w_buf_len     : INTEGER;
    signal current_user  : STD_LOGIC := '0';

begin
    u1_kb: ps2_keyboard port map (clk=>clk, reset=>btnC, ps2_clk=>PS2Clk, ps2_data=>PS2Data, scan_code=>w_scan_code, scan_ready=>w_scan_ready);
    
    u2_map: Input_Mapper port map (clk=>clk, reset=>btnC, scan_ready=>w_scan_ready, scan_code=>w_scan_code, 
                                   morse_input=>w_morse_input, trigger=>w_trigger, toggle_user=>w_toggle_user, send_msg=>w_send_msg, backspace=>w_backspace, clear_chat=>w_clear_chat);

    process(clk) begin
        if rising_edge(clk) then
            if btnC='1' then current_user<='0';
            elsif w_toggle_user='1' then current_user<=not current_user; end if;
        end if;
    end process;

    u3_dec: Morse_Decoder port map (clk=>clk, reset=>btnC, morse_input=>w_morse_input, trigger=>w_trigger, backspace_in=>w_backspace,
                                    ascii_out=>w_ascii_out, char_ready=>w_char_ready, morse_buf_out=>w_morse_buf, buf_len_out=>w_buf_len);

    u4_vga: VGA_Chat_Display port map (clk=>clk, reset=>btnC, char_in=>w_ascii_out, char_valid=>w_char_ready, 
                                       morse_buf=>w_morse_buf, buf_len=>w_buf_len, user_select=>current_user, enter_in=>w_send_msg, clear_in=>w_clear_chat,
                                       vga_hsync=>Hsync, vga_vsync=>Vsync, vga_red=>vgaRed, vga_green=>vgaGreen, vga_blue=>vgaBlue);
end Behavioral;