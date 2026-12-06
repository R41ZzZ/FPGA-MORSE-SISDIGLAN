library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah MODUL MEMORI dari PDF Anda
-- BRAM 41-bit untuk riwayat chat
-- Dibuat ulang untuk memperbaiki error encoding file.

entity shared_memory is
    generic (
        RAM_DEPTH   : integer := 8192; 
        DATA_WIDTH  : integer := 41;   
        ADDR_WIDTH  : integer := 13    
    );
    Port (
        clk     : in  std_logic;
        
        -- Port Tulis (Untuk chat_controller)
        w_en    : in  std_logic; 
        w_addr  : in  std_logic_vector (ADDR_WIDTH-1 downto 0);
        d_in    : in  std_logic_vector(DATA_WIDTH-1 downto 0);
        
        -- Port Baca (Untuk vga_chat_display)
        r_addr  : in  std_logic_vector (ADDR_WIDTH-1 downto 0);
        d_out   : out std_logic_vector (DATA_WIDTH-1 downto 0)
    );
end shared_memory;

architecture Behavioral of shared_memory is
    -- Tipe data RAM
    type ram_type is array (0 to RAM_DEPTH-1) of 
        std_logic_vector (DATA_WIDTH-1 downto 0);

    -- Inisialisasi blok memori
    signal memory_block : ram_type := (others => (others => '0'));
    attribute ram_style : string;
    attribute ram_style of memory_block : signal is "block";

begin

    -- Proses untuk Port Tulis (Sinkron)
    process (clk)
    begin
        if rising_edge(clk) then
            if w_en = '1' then
                memory_block(to_integer(unsigned(w_addr))) <= d_in;
            end if;
        end if;
    end process;

    -- Proses untuk Port Baca (Sinkron)
    process (clk)
    begin
        if rising_edge(clk) then
            d_out <= memory_block(to_integer(unsigned(r_addr)));
        end if;
    end process;

end Behavioral;