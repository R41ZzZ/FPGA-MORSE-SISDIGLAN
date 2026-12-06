library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah BRAM baru untuk line_buffer milik chat_controller
-- (Simple Dual-Port RAM)

entity chat_line_bram is
    generic (
        RAM_DEPTH   : integer := 64;  -- 64 entri (dari perbaikan kita sebelumnya)
        DATA_WIDTH  : integer := 41;  -- 41-bit (User + Morse + ASCII)
        ADDR_WIDTH  : integer := 6    -- 2^6 = 64
    );
    Port (
        clk     : in  std_logic;
        
        -- Port A (Write) - Dikontrol oleh FSM
        w_en_a  : in  std_logic;
        w_addr_a: in  std_logic_vector (ADDR_WIDTH-1 downto 0);
        d_in_a  : in  std_logic_vector(DATA_WIDTH-1 downto 0);
        
        -- Port B (Read) - Dikontrol oleh FSM
        r_addr_b: in  std_logic_vector (ADDR_WIDTH-1 downto 0);
        d_out_b : out std_logic_vector (DATA_WIDTH-1 downto 0)
    );
end chat_line_bram;

architecture Behavioral of chat_line_bram is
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
    process (clk)
    begin
        if rising_edge(clk) then
            d_out_b <= memory_block(to_integer(unsigned(r_addr_b)));
        end if;
    end process;

end Behavioral;