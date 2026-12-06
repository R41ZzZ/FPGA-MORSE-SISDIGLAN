library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah PS/2 Keyboard Decoder untuk PROYEK B
-- Ia bisa mendeteksi F2, Tab, dan karakter morse (. - spasi, enter)

entity ps2_keyboard is
    Port (
        clk        : in  std_logic; -- Clock 100MHz
        ps2_clk    : in  std_logic; -- Pin C17
        ps2_data   : in  std_logic; -- Pin B17
        
        -- Output untuk karakter Morse (. - spasi, enter)
        ascii_out  : out std_logic_vector(7 downto 0); -- Akan berisi x"2E", x"2D", x"20", x"0D"
        new_char   : out std_logic; -- Pulsa '1' saat ascii_out valid
        
        -- Output BARU untuk tombol fungsi
        f2_pressed : out std_logic; -- Pulsa '1' saat F2 ditekan
        tab_pressed: out std_logic  -- Pulsa '1' saat Tab ditekan
    );
end ps2_keyboard;

architecture Behavioral of ps2_keyboard is

    -- Tipe data untuk Scancode-to-ASCII Lookup Table (ROM)
    type rom_type is array (0 to 255) of std_logic_vector(7 downto 0);
    
    -- ROM ini HANYA berisi karakter yang kita butuhkan
    constant SCANCODE_TO_ASCII : rom_type := (
        41 => x"20",  -- x"29" = Space
        73 => x"2E",  -- x"49" = . (Titik)
        78 => x"2D",  -- x"4E" = - (Garis/Minus)
        90 => x"0D",  -- x"5A" = Enter (Carriage Return)
        
        others => x"00"  -- Nilai default (null) untuk tombol lain (A, B, C, dll)
    );
    
    -- Scancode untuk tombol spesial (non-ASCII)
    constant F2_SCANCODE  : integer := 5;  -- x"05"
    constant TAB_SCANCODE : integer := 13; -- x"0D"

    -- Sinyal untuk sinkronisasi
    signal ps2_clk_sync  : std_logic_vector(2 downto 0);
    signal ps2_data_sync : std_logic_vector(2 downto 0);

    -- Sinyal internal untuk state machine
    type state_type is (IDLE, READ_BITS, DONE);
    signal state         : state_type := IDLE;
    signal bit_count     : integer range 0 to 10 := 0; 
    signal ps2_frame     : std_logic_vector(10 downto 0);
    
    -- Sinyal untuk output
    signal internal_new_char : std_logic := '0';
    signal internal_ascii_out: std_logic_vector(7 downto 0) := x"00";
    signal internal_f2_pressed : std_logic := '0';
    signal internal_tab_pressed: std_logic := '0';
    
    -- Sinyal untuk 'key release'
    signal is_release : std_logic := '0';

begin

    -- Proses 1: Sinkronisasi
    process(clk)
    begin
        if rising_edge(clk) then
            ps2_clk_sync  <= ps2_clk_sync(1 downto 0) & ps2_clk;
            ps2_data_sync <= ps2_data_sync(1 downto 0) & ps2_data;
        end if;
    end process;
    
    -- Proses 2: State Machine Pembaca PS/2
    process(clk)
        variable scancode_int : integer range 0 to 255; 
        variable temp_ascii   : std_logic_vector(7 downto 0);
    begin
        if rising_edge(clk) then
            
            -- Setel ulang sinyal pulsa setiap siklus
            internal_new_char <= '0';
            internal_f2_pressed <= '0';
            internal_tab_pressed <= '0';
            
            case state is
            
                when IDLE =>
                    if ps2_clk_sync(2) = '1' and ps2_clk_sync(1) = '0' then -- deteksi falling edge
                        if ps2_data_sync(1) = '0' then -- start bit
                            bit_count <= 0;
                            state <= READ_BITS;
                        end if;
                    end if;

                when READ_BITS =>
                    if ps2_clk_sync(2) = '1' and ps2_clk_sync(1) = '0' then
                        if bit_count < 10 then
                            ps2_frame(bit_count) <= ps2_data_sync(1);
                            bit_count <= bit_count + 1;
                        else
                            state <= DONE;
                        end if;
                    end if;

                when DONE =>
                    scancode_int := to_integer(unsigned(ps2_frame(7 downto 0)));
                    
                    if ps2_frame(7 downto 0) = x"F0" then
                        is_release <= '1';
                    
                    elsif is_release = '1' then
                        is_release <= '0'; 
                        
                    else
                        -- Ini adalah 'key press' (bukan F0 dan is_release = '0')
                        
                        -- Cek apakah ini tombol spesial
                        if scancode_int = F2_SCANCODE then
                            internal_f2_pressed <= '1';
                            
                        elsif scancode_int = TAB_SCANCODE then
                            internal_tab_pressed <= '1';
                            
                        else
                            -- Ini tombol biasa, cek ROM
                            temp_ascii := SCANCODE_TO_ASCII(scancode_int);
                            
                            -- Kirim pulsa HANYA jika itu tombol yang kita inginkan
                            -- (., -, Spasi, Enter) dan BUKAN tombol yang diabaikan (A, B, C)
                            if temp_ascii /= x"00" then
                                internal_ascii_out <= temp_ascii;
                                internal_new_char  <= '1';
                            end if;
                        end if;
                    end if;
                    
                    state <= IDLE; 
            end case;
        end if;
    end process;
    
    -- Tugaskan sinyal internal ke port output
    ascii_out   <= internal_ascii_out;
    new_char    <= internal_new_char;
    f2_pressed  <= internal_f2_pressed;
    tab_pressed <= internal_tab_pressed;
    
end Behavioral;