library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah MODUL MEMORI YANG DIPERBARUI (Langkah 4)
-- Lebar data telah diubah dari 8-bit menjadi 41-bit.
-- Kedalaman memori telah diubah agar pas dengan layar 80x60 (4800 entri).

entity shared_memory is
    -- Konstanta untuk definisi memori
    generic (
        RAM_DEPTH  : integer := 4800; -- (80 karakter * 60 baris)
        DATA_WIDTH : integer := 41;   -- (8-bit ASCII + 32-bit Morse + 1-bit User)
        ADDR_WIDTH : integer := 13    -- (2^13 = 8192, cukup untuk 4800)
    );
    Port (
        clk      : in  std_logic;

        -- Port Tulis (Untuk chat_controller)
        w_en     : in  std_logic; -- '1' untuk menulis
        w_addr   : in  std_logic_vector(ADDR_WIDTH-1 downto 0); -- Alamat 13-bit
        d_in     : in  std_logic_vector(DATA_WIDTH-1 downto 0); -- Data 41-bit

        -- Port Baca (Untuk vga_chat_display)
        r_addr   : in  std_logic_vector(ADDR_WIDTH-1 downto 0); -- Alamat 13-bit
        d_out    : out std_logic_vector(DATA_WIDTH-1 downto 0)  -- Data 41-bit
    );
end shared_memory;

architecture Behavioral of shared_memory is

    -- Tipe data RAM baru kita
    type ram_type is array (0 to RAM_DEPTH-1) of std_logic_vector(DATA_WIDTH-1 downto 0);
    
    -- Inisialisasi blok memori
    -- Kita gunakan 'ram_style = "block"' untuk memberi tahu Vivado
    -- agar menggunakan BRAM (Block RAM) di FPGA, yang lebih efisien.
    signal memory_block : ram_type := (others => (others => '0'));
    attribute ram_style : string;
    attribute ram_style of memory_block : signal is "block";

begin

    -- Proses untuk Port Tulis (Sinkron)
    process(clk)
    begin
        if rising_edge(clk) then
            if w_en = '1' then
                memory_block(to_integer(unsigned(w_addr))) <= d_in;
            end if;
        end if;
    end process;

    -- Proses untuk Port Baca (Sinkron)
    -- Pembacaan sinkron (ter-register) lebih aman untuk
    -- pipeline tampilan VGA dan mencegah glitch.
    process(clk)
    begin
        if rising_edge(clk) then
            d_out <= memory_block(to_integer(unsigned(r_addr)));
        end if;
    end process;

end Behavioral;