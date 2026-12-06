library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Top_Level_System is
    Port ( 
        clk, btnC, PS2_Clk, PS2_Data : in STD_LOGIC;
        vgaRed, vgaGreen, vgaBlue : out STD_LOGIC_VECTOR(3 downto 0);
        Hsync, Vsync, QspiCS : out STD_LOGIC;
        QspiDB : inout STD_LOGIC_VECTOR(3 downto 0);
        led : out STD_LOGIC_VECTOR(15 downto 0) 
    );
end Top_Level_System;

architecture Behavioral of Top_Level_System is
    signal clk_25MHz, scan_ready, key_up, input_mode_led, input_ready, char_ready, trig_save, trig_load, flash_busy, ram_we_curr, ram_we_hist, video_on : std_logic;
    signal scan_code, char_ascii, flash_din, flash_dout, ram_d_curr, ram_d_hist : std_logic_vector(7 downto 0);
    signal fsm_state, cursor_pos, morse_raw : std_logic_vector(1 downto 0);
    signal ram_w_addr, ram_r_addr_curr, ram_r_addr_hist : integer range 0 to 255;
    signal pixel_x, pixel_y : std_logic_vector(9 downto 0);

begin
    led(7 downto 0) <= scan_code; led(15) <= scan_ready; led(14) <= key_up; led(8) <= input_mode_led;
    
    clk_div_inst: entity work.Clock_Divider port map(clk, btnC, clk_25MHz);
    ps2_inst: entity work.PS2_Controller port map(clk, btnC, PS2_Clk, PS2_Data, scan_code, scan_ready, key_up);
    fsm_inst: entity work.Main_Control_FSM port map(clk, btnC, scan_code, scan_ready, key_up, char_ascii, char_ready, flash_busy, flash_dout, trig_save, trig_load, flash_din, open, ram_we_curr, ram_we_hist, ram_w_addr, open, fsm_state, cursor_pos, input_mode_led);
    input_dec_inst: entity work.Input_Decoder port map(clk, btnC, scan_code, scan_ready, key_up, input_mode_led, morse_raw, input_ready);
    morse_trans_inst: entity work.Morse_Translator port map(clk, btnC, morse_raw, input_ready, char_ascii, char_ready);
    flash_inst: entity work.SPI_Flash_Driver port map(clk, btnC, trig_save, trig_load, flash_busy, flash_din, flash_dout, QspiCS, QspiDB);
    ram_curr: entity work.Text_Buffer_RAM port map(clk, ram_we_curr, ram_w_addr, char_ascii, ram_r_addr_curr, ram_d_curr);
    ram_hist: entity work.Text_Buffer_RAM port map(clk, ram_we_hist, ram_w_addr, flash_dout, ram_r_addr_hist, ram_d_hist);
    vga_ctrl_inst: entity work.VGA_Controller port map(clk_25MHz, btnC, video_on, Hsync, Vsync, pixel_x, pixel_y);
    ui_inst: entity work.UI_Pixel_Generator port map(clk, video_on, pixel_x, pixel_y, fsm_state, cursor_pos, input_mode_led, ram_r_addr_curr, ram_d_curr, ram_r_addr_hist, ram_d_hist, vgaRed, vgaGreen, vgaBlue);
end Behavioral;