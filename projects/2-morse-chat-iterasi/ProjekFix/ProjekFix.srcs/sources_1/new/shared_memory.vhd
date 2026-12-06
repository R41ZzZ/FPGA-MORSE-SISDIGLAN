library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity shared_memory is
    generic (
        RAM_DEPTH  : integer := 8192;   -- Sesuai top-level  
        DATA_WIDTH : integer := 41;     -- {user(1), morse(32), ascii(8)}
        ADDR_WIDTH : integer := 13      -- 2^13 = 8192
    );
    Port (
        clk   : in  std_logic;

        -- WRITE PORT (chat_controller)
        w_en   : in  std_logic;
        w_addr : in  std_logic_vector(ADDR_WIDTH-1 downto 0);
        d_in   : in  std_logic_vector(DATA_WIDTH-1 downto 0);

        -- READ PORT (vga_chat_display)
        r_addr : in  std_logic_vector(ADDR_WIDTH-1 downto 0);
        d_out  : out std_logic_vector(DATA_WIDTH-1 downto 0)
    );
end shared_memory;


architecture Behavioral of shared_memory is

    ----------------------------------------------------------------------
    -- INTERNAL BRAM ARRAY
    -- Dipaksa menjadi Block RAM (BRAM36) oleh Vivado
    ----------------------------------------------------------------------
    type ram_t is array (0 to RAM_DEPTH-1)
         of std_logic_vector(DATA_WIDTH-1 downto 0);

    signal ram : ram_t := (others => (others => '0'));

    attribute ram_style : string;
    attribute ram_style of ram : signal is "block";

begin

    ----------------------------------------------------------------------
    -- WRITE PORT (SYNC)
    ----------------------------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
            if w_en = '1' then
                ram(to_integer(unsigned(w_addr))) <= d_in;
            end if;
        end if;
    end process;


    ----------------------------------------------------------------------
    -- READ PORT (SYNC) - penting untuk VGA pipeline
    ----------------------------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
            d_out <= ram(to_integer(unsigned(r_addr)));
        end if;
    end process;

end Behavioral;