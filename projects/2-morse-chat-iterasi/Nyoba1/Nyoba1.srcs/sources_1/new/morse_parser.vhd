library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity morse_parser is
    Port (
        clk         : in  std_logic;
        reset       : in  std_logic;
        
        -- Input dari ps2_keyboard.vhd
        ascii_in    : in  std_logic_vector(7 downto 0);
        new_char_in : in  std_logic;
        
        -- Output ke modul berikutnya
        morse_out       : out std_logic_vector(31 downto 0); -- Buffer 32-bit
        letter_done     : out std_logic; -- Pulsa '1' saat 1x Spasi (huruf selesai)
        word_space_done : out std_logic; -- Pulsa '1' saat 2x Spasi (kata selesai)
        enter_done      : out std_logic  -- Pulsa '1' saat Enter
    );
end morse_parser;

architecture Behavioral of morse_parser is
    
    -- Buffer internal untuk merangkai bit Morse
    signal internal_buffer : std_logic_vector(31 downto 0) := (others => '0');
    signal internal_ptr    : integer range 0 to 31 := 0;
    
    -- --- PERBAIKAN: Sinyal internal untuk output yang aman ---
    signal internal_morse_out : std_logic_vector(31 downto 0) := (others => '0');
    
    -- Flag untuk mendeteksi spasi ganda
    signal last_was_space : std_logic := '0';
    
    -- Sinyal pulsa sementara
    signal temp_letter_done, temp_word_space, temp_enter : std_logic;
    
    -- Kode ASCII untuk input yang kita pedulikan
    constant ASCII_DOT   : std_logic_vector(7 downto 0) := x"2E"; -- .
    constant ASCII_DASH  : std_logic_vector(7 downto 0) := x"2D"; -- -
    constant ASCII_SPACE : std_logic_vector(7 downto 0) := x"20"; -- Spasi
    constant ASCII_ENTER : std_logic_vector(7 downto 0) := x"0D"; -- Enter

begin

    process(clk, reset)
    begin
        if reset = '1' then
            internal_buffer    <= (others => '0');
            internal_morse_out <= (others => '0'); -- --- PERBAIKAN ---
            internal_ptr       <= 0;
            last_was_space     <= '0';
            temp_letter_done   <= '0';
            temp_word_space    <= '0';
            temp_enter         <= '0';
            
        elsif rising_edge(clk) then
            -- Setel ulang sinyal pulsa di setiap siklus
            temp_letter_done <= '0';
            temp_word_space  <= '0';
            temp_enter       <= '0';

            if new_char_in = '1' then
                
                if ascii_in = ASCII_DOT then
                    -- Jika 'titik', tambahkan "01" ke buffer
                    if internal_ptr < 30 then -- (pastikan tidak luber, 2 bit per simbol)
                        internal_buffer(internal_ptr + 1 downto internal_ptr) <= "01";
                        internal_ptr <= internal_ptr + 2;
                    end if;
                    last_was_space <= '0';
                    
                elsif ascii_in = ASCII_DASH then
                    -- Jika 'garis', tambahkan "10" ke buffer
                    if internal_ptr < 30 then
                        internal_buffer(internal_ptr + 1 downto internal_ptr) <= "10";
                        internal_ptr <= internal_ptr + 2;
                    end if;
                    last_was_space <= '0';
                    
                elsif ascii_in = ASCII_SPACE then
                    if last_was_space = '1' then
                        -- Ini adalah SPASI KEDUA (pemisah kata)
                        temp_word_space <= '1';
                        last_was_space  <= '0'; -- Reset flag
                    else
                        -- Ini adalah SPASI PERTAMA (pemisah huruf)
                        temp_letter_done <= '1';    -- Kirim sinyal "huruf selesai"
                        
                        -- --- PERBAIKAN: Beri nilai ke sinyal internal ---
                        internal_morse_out <= internal_buffer; 
                        
                        -- Reset buffer untuk huruf berikutnya
                        internal_buffer <= (others => '0');
                        internal_ptr    <= 0;
                        
                        last_was_space  <= '1'; 
                    end if;
                    
                elsif ascii_in = ASCII_ENTER then
                    if internal_ptr > 0 then
                        -- Jika ada sisa huruf di buffer, kirim dulu
                        temp_letter_done <= '1';
                        
                        -- --- PERBAIKAN: Beri nilai ke sinyal internal ---
                        internal_morse_out <= internal_buffer;
                    end if;
                    
                    temp_enter <= '1'; -- Kemudian kirim sinyal "enter"
                    
                    -- Reset buffer
                    internal_buffer <= (others => '0');
                    internal_ptr    <= 0;
                    last_was_space  <= '0';
                    
                else
                    last_was_space <= '0';
                end if;
                
            end if; -- end new_char_in
        end if; -- end rising_edge
    end process;
    
    -- --- PERBAIKAN: Hubungkan sinyal internal ke port output ---
    -- Ini adalah satu-satunya tempat 'morse_out' diberi nilai
    morse_out <= internal_morse_out;

    -- Tugaskan sinyal internal ke port output
    letter_done     <= temp_letter_done;
    word_space_done <= temp_word_space;
    enter_done      <= temp_enter;

end Behavioral;