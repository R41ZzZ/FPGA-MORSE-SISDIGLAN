library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity VGA_Controller is
    Port ( 
        clk_25MHz : in STD_LOGIC;
        reset     : in STD_LOGIC;
        video_on  : out STD_LOGIC;
        hsync     : out STD_LOGIC;
        vsync     : out STD_LOGIC;
        pixel_x   : out STD_LOGIC_VECTOR(9 downto 0);
        pixel_y   : out STD_LOGIC_VECTOR(9 downto 0)
    );
end VGA_Controller;

architecture Behavioral of VGA_Controller is
    constant H_DISPLAY: integer:=640; constant H_FRONT: integer:=16;
    constant H_SYNC: integer:=96; constant H_BACK: integer:=48;
    constant H_TOTAL: integer:=800;
    constant V_DISPLAY: integer:=480; constant V_FRONT: integer:=10;
    constant V_SYNC: integer:=2; constant V_BACK: integer:=33;
    constant V_TOTAL: integer:=525;
    signal h_count : integer range 0 to H_TOTAL-1 := 0;
    signal v_count : integer range 0 to V_TOTAL-1 := 0;
begin
    process(clk_25MHz, reset)
    begin
        if reset='1' then
            h_count<=0; v_count<=0;
        elsif rising_edge(clk_25MHz) then
            if h_count=H_TOTAL-1 then
                h_count<=0;
                if v_count=V_TOTAL-1 then v_count<=0; else v_count<=v_count+1; end if;
            else h_count<=h_count+1; end if;
        end if;
    end process;
    hsync <= '0' when (h_count >= (H_DISPLAY+H_FRONT) and h_count < (H_DISPLAY+H_FRONT+H_SYNC)) else '1';
    vsync <= '0' when (v_count >= (V_DISPLAY+V_FRONT) and v_count < (V_DISPLAY+V_FRONT+V_SYNC)) else '1';
    video_on <= '1' when (h_count < H_DISPLAY) and (v_count < V_DISPLAY) else '0';
    pixel_x <= std_logic_vector(to_unsigned(h_count, 10));
    pixel_y <= std_logic_vector(to_unsigned(v_count, 10));
end Behavioral;