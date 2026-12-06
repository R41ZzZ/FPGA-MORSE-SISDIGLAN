library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah file vga_sync.vhd (Langkah 5 dari PDF)
-- File ini WAJIB menggunakan tipe data INTEGER untuk pixel_x dan pixel_y
-- agar bisa cocok dengan vga_chat_display.vhd

entity vga_sync is
    Port (
        clk      : in  std_logic; -- Ini adalah clock 100MHz
        
        -- === PORT OUTPUT ===
        pix_en   : out std_logic; -- Ini adalah pulsa 25MHz kita
        hsync    : out std_logic;
        vsync    : out std_logic;
        video_on : out std_logic;
        pixel_x  : out integer range 0 to 639; -- (Tipe INTEGER)
        pixel_y  : out integer range 0 to 479  -- (Tipe INTEGER)
    );
end vga_sync;

architecture Behavioral of vga_sync is

    -- Konstanta Timing 640x480
    constant H_VISIBLE : integer := 640;
    constant H_FRONT   : integer := 16;
    constant H_SYNC    : integer := 96;
    constant H_BACK    : integer := 48;
    constant H_TOTAL   : integer := 800; -- (640+16+96+48)
    
    constant V_VISIBLE : integer := 480;
    constant V_FRONT   : integer := 10;
    constant V_SYNC    : integer := 2;
    constant V_BACK    : integer := 33;
    constant V_TOTAL   : integer := 525; -- (480+10+2+33)

    -- Sinyal Counter
    signal h_count : integer range 0 to H_TOTAL-1 := 0;
    signal v_count : integer range 0 to V_TOTAL-1 := 0;

    -- Sinyal Clock Divider 100MHz -> 25MHz
    signal div_cnt         : unsigned(1 downto 0) := (others => '0');
    signal pix_en_internal : std_logic := '0'; -- Sinyal internal

begin

    -- Proses 1: Clock Divider 100MHz -> 25MHz (Dibagi 4)
    process (clk)
    begin
        if rising_edge (clk) then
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
    process (clk)
    begin
        if rising_edge(clk) then
            if pix_en_internal = '1' then -- Hanya berjalan saat enable 25MHz
            
                if h_count = H_TOTAL-1 then
                    h_count <= 0;
                    
                    if v_count = V_TOTAL-1 then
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
    -- Logika ini berjalan di 100MHz tapi hanya berubah berdasarkan counter 25MHz
    
    -- hsync aktif '0' selama 96 siklus
    hsync <= '0' when (h_count >= H_VISIBLE + H_FRONT and h_count < H_VISIBLE + H_FRONT + H_SYNC) 
                 else '1';
    
    -- vsync aktif '0' selama 2 siklus
    vsync <= '0' when (v_count >= V_VISIBLE + V_FRONT and v_count < V_VISIBLE + V_FRONT + V_SYNC) 
                 else '1';
    
    -- video_on aktif '1' hanya di dalam area terlihat
    video_on <= '1' when (h_count < H_VISIBLE and v_count < V_VISIBLE) 
                  else '0';

    -- Kirim koordinat x/y (tipe INTEGER)
    pixel_x <= h_count;
    pixel_y <= v_count;
    
    -- Hubungkan sinyal internal ke port output
    pix_en <= pix_en_internal;

end Behavioral;