library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah BRAM BARU (untuk Opsi 2)
-- BRAM ini adalah memori 80 karakter untuk kotak input "live".
-- Ini adalah BRAM Dual-Port sederhana.
-- Port A: Ditulis oleh input_line_controller (file berikutnya)
-- Port B: Dibaca oleh vga_chat_display

entity input_line_bram is
    generic (
        RAM_DEPTH   : integer := 80;
        DATA_WIDTH  : integer := 8;  -- Hanya 8-bit ASCII (cukup untuk '.' dan '-')
        ADDR_WIDTH  : integer := 7   -- 2^7 = 128 (cukup untuk 80)
    );
    Port (
        clk     : in  std_logic;
        
        -- Port A (Write)
        w_en_a    : in  std_logic;
        w_addr_a  : in  std_logic_vector (ADDR_WIDTH-1 downto 0);
        d_in_a    : in  std_logic_vector(DATA_WIDTH-1 downto 0);
        
        -- Port B (Read)
        r_addr_b  : in  std_logic_vector (ADDR_WIDTH-1 downto 0);
        d_out_b   : out std_logic_vector (DATA_WIDTH-1 downto 0)
    );
end input_line_bram;

architecture Behavioral of input_line_bram is
    -- Tipe data RAM
    type ram_type is array (0 to RAM_DEPTH-1) of 
        std_logic_vector (DATA_WIDTH-1 downto 0);

    -- Inisialisasi blok memori
    signal memory_block : ram_type := (others => (others => '0'));
    attribute ram_style : string;
    attribute ram_style of memory_block : signal is "block";
    
begin

    -- Proses Tulis (Port A)
    process (clk)
    begin
        if rising_edge(clk) then
            if w_en_a = '1' then
                memory_block(to_integer(unsigned(w_addr_a))) <= d_in_a;
            end if;
        end if;
    end process;

    -- Proses Baca (Port B)
    -- Pembacaan sinkron (ter-register) untuk stabilitas VGA
    process (clk)
    begin
        if rising_edge(clk) then
            d_out_b <= memory_block(to_integer(unsigned(r_addr_b)));
        end if;
    end process;

end Behavioral;