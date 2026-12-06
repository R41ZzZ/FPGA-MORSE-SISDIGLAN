library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Morse_Translator is
    Port ( 
        clk : in STD_LOGIC;
        reset : in STD_LOGIC;
        morse_in : in STD_LOGIC_VECTOR(1 downto 0); -- 01:Dot, 10:Dash
        input_ready : in STD_LOGIC;
        
        char_out : out STD_LOGIC_VECTOR(7 downto 0); -- ASCII
        char_ready : out STD_LOGIC
    );
end Morse_Translator;

architecture Behavioral of Morse_Translator is
    -- Shift Register untuk menampung urutan morse (max 5 sinyal)
    -- Encoding: 0=None, 1=Dot, 2=Dash
    signal sequence : std_logic_vector(9 downto 0) := (others => '0'); 
    signal count : integer range 0 to 5 := 0;
    
    -- Timer untuk mendeteksi "Jeda Antar Huruf" (Timeout)
    signal timeout_counter : integer := 0;
    constant TIMEOUT_LIMIT : integer := 50000000; -- 0.5 detik tanpa input = Huruf Selesai
begin
    process(clk, reset)
    begin
        if reset = '1' then
            sequence <= (others => '0');
            count <= 0;
            char_ready <= '0';
        elsif rising_edge(clk) then
            char_ready <= '0';
            
            if input_ready = '1' then
                -- Geser buffer dan masukkan sinyal baru
                if count < 5 then
                    sequence <= sequence(7 downto 0) & morse_in;
                    count <= count + 1;
                    timeout_counter <= 0; -- Reset timeout karena user ngetik
                end if;
            else
                -- Jika tidak ada input, jalankan timer timeout
                if count > 0 then
                    timeout_counter <= timeout_counter + 1;
                    if timeout_counter >= TIMEOUT_LIMIT then
                        -- Timeout tercapai! Terjemahkan isi sequence
                        char_ready <= '1';
                        
                        -- LOOKUP TABLE SEDERHANA (Contoh)
                        case sequence is
                            when "0000000001" => char_out <= x"45"; -- E (.)
                            when "0000000010" => char_out <= x"54"; -- T (-)
                            when "0000000101" => char_out <= x"49"; -- I (..)
                            when "0000000110" => char_out <= x"41"; -- A (.-)
                            when "0000001001" => char_out <= x"4E"; -- N (-.)
                            when "0000001010" => char_out <= x"4D"; -- M (--)
                            when "0000010101" => char_out <= x"53"; -- S (...)
                            when "0000011010" => char_out <= x"4F"; -- O (---)
                            -- ... Tambahkan huruf lain di sini ...
                            when others => char_out <= x"3F"; -- ? (Unknown)
                        end case;
                        
                        -- Reset setelah translate
                        sequence <= (others => '0');
                        count <= 0;
                        timeout_counter <= 0;
                    end if;
                end if;
            end if;
        end if;
    end process;
end Behavioral;