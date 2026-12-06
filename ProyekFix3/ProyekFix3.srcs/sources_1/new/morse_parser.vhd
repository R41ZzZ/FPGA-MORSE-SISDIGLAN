library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- PERBAIKAN FINAL (V1.3):
-- 1. Mengubah logika 'Enter' agar TIDAK mengirim 'letter_done'
--    secara bersamaan. Ini untuk memperbaiki bug prioritas di controller.

entity morse_parser is
    Port (
        clk           : in  std_logic;
        reset         : in  std_logic;
        ascii_in      : in  std_logic_vector(7 downto 0);
        new_char_in   : in  std_logic;
        morse_out     : out std_logic_vector(31 downto 0);
        letter_done     : out std_logic;
        word_space_done : out std_logic;
        enter_done      : out std_logic
    );
end morse_parser;

architecture Behavioral of morse_parser is
    signal internal_buffer    : std_logic_vector(31 downto 0) := (others => '0');
    signal internal_ptr       : integer range 0 to 31 := 0;
    signal internal_morse_out : std_logic_vector(31 downto 0) := (others => '0');
    signal last_was_space     : std_logic := '0';
    signal temp_letter_done, temp_word_space, temp_enter : std_logic;

    constant ASCII_DOT   : std_logic_vector(7 downto 0) := x"2E"; -- .
    constant ASCII_DASH  : std_logic_vector(7 downto 0) := x"2D"; -- -
    constant ASCII_SPACE : std_logic_vector(7 downto 0) := x"20"; -- Spasi
    constant ASCII_ENTER : std_logic_vector(7 downto 0) := x"0D"; -- Enter

begin
    process (clk, reset)
    begin
        if reset = '1' then
            internal_buffer <= (others => '0');
            internal_morse_out <= (others => '0');
            internal_ptr <= 0;
            last_was_space <= '0';
            temp_letter_done <= '0';
            temp_word_space <= '0';
            temp_enter <= '0';
        elsif rising_edge(clk) then
            temp_letter_done <= '0';
            temp_word_space <= '0';
            temp_enter <= '0';

            if new_char_in = '1' then
                if ascii_in = ASCII_DOT then
                    if internal_ptr < 30 then
                        internal_buffer(internal_ptr + 1 downto internal_ptr) <= "01";
                        internal_ptr <= internal_ptr + 2;
                    end if;
                    last_was_space <= '0';
                    
                elsif ascii_in = ASCII_DASH then
                    if internal_ptr < 30 then
                        internal_buffer(internal_ptr + 1 downto internal_ptr) <= "10";
                        internal_ptr <= internal_ptr + 2;
                    end if;
                    last_was_space <= '0';
                    
                elsif ascii_in = ASCII_SPACE then
                    if last_was_space = '1' then
                        -- Ini adalah SPASI KEDUA (pemisah kata)
                        temp_word_space <= '1';
                        last_was_space <= '0'; -- Reset flag
                    else
                        -- Ini adalah SPASI PERTAMA (pemisah huruf)
                        temp_letter_done <= '1';
                        internal_morse_out <= internal_buffer;
                        internal_buffer <= (others => '0');
                        internal_ptr <= 0;
                        last_was_space <= '1';
                    end if;
                    
                elsif ascii_in = ASCII_ENTER then
                    -- === PERBAIKAN BUG PRIORITAS ===
                    -- JANGAN kirim letter_done. Controller akan menanganinya.
                    -- Cukup kirim sinyal 'enter_done'.
                    temp_enter <= '1'; 
                    -- === AKHIR PERBAIKAN ===
                    
                    -- Reset buffer (untuk jaga-jaga)
                    internal_morse_out <= internal_buffer; -- Kirim sisa huruf jika ada
                    internal_buffer <= (others => '0');
                    internal_ptr <= 0;
                    last_was_space <= '0';
                    
                else
                    last_was_space <= '0';
                end if;
            end if;
        end if;
    end process;
    
    morse_out <= internal_morse_out;
    letter_done <= temp_letter_done;
    word_space_done <= temp_word_space;
    enter_done <= temp_enter;
    
end Behavioral;