library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Morse_Decoder is
    Port (
        clk           : in STD_LOGIC;
        reset         : in STD_LOGIC;
        morse_input   : in STD_LOGIC_VECTOR (1 downto 0);
        trigger       : in STD_LOGIC;
        backspace_in  : in STD_LOGIC; 
        
        ascii_out     : out STD_LOGIC_VECTOR (7 downto 0);
        char_ready    : out STD_LOGIC;
        morse_buf_out : out STD_LOGIC_VECTOR (4 downto 0);
        buf_len_out   : out INTEGER
    );
end Morse_Decoder;

architecture Behavioral of Morse_Decoder is
    signal buffer_seq : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal count      : INTEGER range 0 to 6 := 0; 
begin
    morse_buf_out <= buffer_seq;
    buf_len_out   <= count;

    process(clk)
    begin
        if rising_edge(clk) then
            char_ready <= '0';
            
            if reset = '1' then
                buffer_seq <= (others => '0'); count <= 0; ascii_out <= X"00";
            else
                -- BACKSPACE
                if backspace_in = '1' then
                    if count > 0 then
                        count <= count - 1;
                        buffer_seq(count-1) <= '0'; 
                    end if;
                
                -- INPUT HANDLING
                elsif trigger = '1' then
                    if morse_input = "01" then -- DOT
                        if count < 5 then buffer_seq(count) <= '0'; count <= count + 1; end if;
                    elsif morse_input = "10" then -- DASH
                        if count < 5 then buffer_seq(count) <= '1'; count <= count + 1; end if;
                    
                    -- TRANSLATE / SPASI
                    elsif morse_input = "11" then 
                        
                        -- LOGIKA BARU: Jika Count 0 (Buffer Kosong), Output SPASI
                        if count = 0 then
                            ascii_out <= X"20"; -- ASCII Space
                        else
                            -- LOGIKA DECODER NORMAL (1-5 Ketukan)
                            case count is
                                when 1 =>
                                    if buffer_seq(0)='0' then ascii_out<=X"45"; else ascii_out<=X"54"; end if;
                                when 2 =>
                                    case buffer_seq(1 downto 0) is
                                        when "00"=>ascii_out<=X"49"; when "10"=>ascii_out<=X"41"; when "01"=>ascii_out<=X"4E"; when "11"=>ascii_out<=X"4D"; when others=>ascii_out<=X"3F";
                                    end case;
                                when 3 =>
                                    case buffer_seq(2 downto 0) is
                                        when "000"=>ascii_out<=X"53"; when "100"=>ascii_out<=X"55"; when "010"=>ascii_out<=X"52"; when "110"=>ascii_out<=X"57";
                                        when "001"=>ascii_out<=X"44"; when "101"=>ascii_out<=X"4B"; when "011"=>ascii_out<=X"47"; when "111"=>ascii_out<=X"4F"; when others=>ascii_out<=X"3F";
                                    end case;
                                when 4 =>
                                    case buffer_seq(3 downto 0) is
                                        when "0000"=>ascii_out<=X"48"; when "1000"=>ascii_out<=X"56"; when "0100"=>ascii_out<=X"46"; when "0010"=>ascii_out<=X"4C";
                                        when "0110"=>ascii_out<=X"50"; when "1110"=>ascii_out<=X"4A"; when "0001"=>ascii_out<=X"42"; when "1001"=>ascii_out<=X"58";
                                        when "0101"=>ascii_out<=X"43"; when "1101"=>ascii_out<=X"59"; when "0011"=>ascii_out<=X"5A"; when "1011"=>ascii_out<=X"51"; when others=>ascii_out<=X"3F";
                                    end case;
                                when 5 =>
                                    case buffer_seq(4 downto 0) is
                                        when "11111"=>ascii_out<=X"30"; when "11110"=>ascii_out<=X"31"; when "11100"=>ascii_out<=X"32"; when "11000"=>ascii_out<=X"33"; when "10000"=>ascii_out<=X"34";
                                        when "00000"=>ascii_out<=X"35"; when "00001"=>ascii_out<=X"36"; when "00011"=>ascii_out<=X"37"; when "00111"=>ascii_out<=X"38"; when "01111"=>ascii_out<=X"39"; when others=>ascii_out<=X"3F";
                                    end case;
                                when others => ascii_out <= X"3F";
                            end case;
                        end if;

                        char_ready <= '1';
                        buffer_seq <= (others => '0'); count <= 0;
                    end if;
                end if;
            end if;
        end if;
    end process;
end Behavioral;