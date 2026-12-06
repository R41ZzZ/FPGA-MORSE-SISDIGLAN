library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity vga_sync is
Port (
    clk : in std_logic; -- 100MHz
    reset : in std_logic; -- PERBAIKAN: Tambahkan port reset
    pix_en : out std_logic; -- 25MHz
    hsync : out std_logic;
    vsync : out std_logic;
    video_on : out std_logic;
    pixel_x : out integer range 0 to 639;
    pixel_y : out integer range 0 to 479
);
end vga_sync;

architecture Behavioral of vga_sync is

    constant H_VISIBLE: integer := 640;
    constant H_FRONT : integer := 16;
    constant H_SYNC : integer := 96;
    constant H_BACK : integer := 48;
    constant H_TOTAL : integer := 800;
    
    constant V_VISIBLE: integer := 480;
    constant V_FRONT : integer := 10;
    constant V_SYNC : integer := 2;
    constant V_BACK : integer := 33;
    constant V_TOTAL : integer := 525;
    
    signal h_count : integer range 0 to H_TOTAL - 1 := 0;
    signal v_count : integer range 0 to V_TOTAL - 1 := 0;
    
    signal div_cnt : unsigned(1 downto 0) := (others => '0');
    signal pix_en_internal : std_logic := '0';

begin
    -- Proses 1: Clock Divider 100MHz -> 25MHz
    -- PERBAIKAN: Ditambahkan reset
    process (clk, reset)
    begin
        if reset = '1' then
            div_cnt <= (others => '0');
            pix_en_internal <= '0';
        elsif rising_edge(clk) then
            if div_cnt = "11" then
                div_cnt <= (others => '0');
                pix_en_internal <= '1';
            else
                div_cnt <= div_cnt + 1;
                pix_en_internal <= '0';
            end if;
        end if;
    end process;
    
    -- Proses 2: Generator Counter H/V (Berjalan pada 25MHz)
    -- PERBAIKAN: Ditambahkan reset
    process (clk, reset)
    begin
        if reset = '1' then
            h_count <= 0;
            v_count <= 0;
        elsif rising_edge(clk) then
            if pix_en_internal = '1' then -- Hanya berjalan saat 25MHz enable
                if h_count = H_TOTAL - 1 then
                    h_count <= 0;
                    if v_count = V_TOTAL - 1 then
                        v_count <= 0;
                    else
                        v_count <= v_count + 1;
                    end if;
                else
                    h_count <= h_count + 1;
                end if;
            end if;
        end if;
    end process;
    
    -- Proses 3: Output Sinyal (Kombinasional)
    hsync <= '0' when (h_count >= H_VISIBLE + H_FRONT) and (h_count < H_VISIBLE + H_FRONT + H_SYNC) 
            else '1';
    
    vsync <= '0' when (v_count >= V_VISIBLE + V_FRONT) and (v_count < V_VISIBLE + V_FRONT + V_SYNC) 
            else '1';
            
    video_on <= '1' when (h_count < H_VISIBLE) and (v_count < V_VISIBLE) 
                else '0';
    
    pixel_x <= h_count;
    pixel_y <= v_count;
    pix_en <= pix_en_internal;

end Behavioral;