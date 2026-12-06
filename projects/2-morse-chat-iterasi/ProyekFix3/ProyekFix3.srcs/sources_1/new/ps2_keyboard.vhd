library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ps2_keyboard is
Port (
    clk : in std_logic;
    reset : in std_logic;
    ps2_clk : in std_logic;
    ps2_data : in std_logic;
    ascii_out : out std_logic_vector(7 downto 0);
    new_char : out std_logic;
    f2_pressed : out std_logic;
    tab_pressed : out std_logic
);
end ps2_keyboard;

architecture Behavioral of ps2_keyboard is
    
    type rom_type is array (0 to 255) of std_logic_vector(7 downto 0);
    constant SCANCODE_TO_ASCII: rom_type:= (
        41 => x"20", -- Space
        73 => x"2E", -- (Titik)
        78 => x"2D", -- (Garis/Minus)
        90 => x"0D", -- Enter
        102 => x"08", -- Backspace
        others => x"00"
    );
    constant F2_SCANCODE : integer := 6;
    constant TAB_SCANCODE: integer := 13;
    constant RLS_SCANCODE: integer := 240;

    signal ps2_clk_sync : std_logic_vector(2 downto 0);
    signal ps2_data_sync: std_logic_vector(2 downto 0);
    
    type state_type is (IDLE, READ_BITS, DONE);
    signal state : state_type := IDLE;
    signal bit_count : integer range 0 to 11 := 0;
    signal ps2_frame : std_logic_vector(10 downto 0);
    
    signal internal_new_char : std_logic := '0';
    signal internal_ascii_out : std_logic_vector(7 downto 0) := x"00";
    signal internal_f2_pressed: std_logic := '0';
    signal internal_tab_pressed: std_logic := '0';
    signal is_release : std_logic := '0';

begin

    -- Proses sinkronisasi
    process (clk)
    begin
        if rising_edge(clk) then
            ps2_clk_sync <= ps2_clk_sync(1 downto 0) & ps2_clk;
            ps2_data_sync <= ps2_data_sync(1 downto 0) & ps2_data;
        end if;
    end process;
    
    process (clk, reset)
        variable scancode_int : integer range 0 to 255;
        variable temp_ascii : std_logic_vector(7 downto 0);
    begin
        if reset = '1' then
            state <= IDLE;
            bit_count <= 0;
            ps2_frame <= (others => '0');
            internal_new_char <= '0';
            internal_f2_pressed <= '0';
            internal_tab_pressed <= '0';
            is_release <= '0';
            internal_ascii_out <= x"00";
            
        elsif rising_edge(clk) then
            internal_new_char <= '0';
            internal_f2_pressed <= '0';
            internal_tab_pressed <= '0';
        
            case state is
                when IDLE =>
                    if ps2_clk_sync(2) = '1' and ps2_clk_sync(1) = '0' then -- falling edge
                        if ps2_data_sync(2) = '0' then -- start bit
                            bit_count <= 0;
                            ps2_frame <= (others => '0');
                            state <= READ_BITS;
                        end if;
                    end if;
                    
                when READ_BITS =>
                    if ps2_clk_sync(2) = '1' and ps2_clk_sync(1) = '0' then -- falling edge
                        if bit_count < 11 then
                            ps2_frame(bit_count) <= ps2_data_sync(2);
                            bit_count <= bit_count + 1;
                        else
                            state <= DONE;
                        end if;
                    end if;

                when DONE =>
                    scancode_int := to_integer(unsigned(ps2_frame(8 downto 1)));
                    
                    if ps2_frame(10) = '1' and ps2_frame(0) = '0' then -- Cek Stop/Start bit
                        if scancode_int = RLS_SCANCODE then
                            is_release <= '1';
                        elsif is_release = '1' then
                            is_release <= '0';
                        else
                            -- === PERBAIKAN LOGIKA PRIORITAS ===
                            -- 1. Cek ROM (Titik, Garis, Enter, dll) TERLEBIH DAHULU
                            temp_ascii := SCANCODE_TO_ASCII(scancode_int);
                            
                            if temp_ascii /= x"00" then
                                -- Ini adalah karakter ASCII (., -, Enter, Spc, BS)
                                internal_ascii_out <= temp_ascii;
                                internal_new_char <= '1';
                            
                            elsif scancode_int = F2_SCANCODE then
                                -- 2. Baru cek F2
                                internal_f2_pressed <= '1';
                                
                            elsif scancode_int = TAB_SCANCODE then
                                -- 3. Terakhir cek Tab
                                internal_tab_pressed <= '1';
                            end if;
                            -- === AKHIR PERBAIKAN ===
                            
                        end if;
                    end if;
                    state <= IDLE;
                    
            end case;
        end if;
    end process;

    ascii_out <= internal_ascii_out;
    new_char <= internal_new_char;
    f2_pressed <= internal_f2_pressed;
    tab_pressed <= internal_tab_pressed;

end Behavioral;