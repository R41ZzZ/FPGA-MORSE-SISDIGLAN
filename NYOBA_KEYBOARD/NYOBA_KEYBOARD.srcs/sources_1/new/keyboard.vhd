library IEEE; 
use IEEE.STD_LOGIC_1164.ALL; 
use IEEE.NUMERIC_STD.ALL; 
 
entity keyboard_7seg is 
    Port (  
        clk : in STD_LOGIC; 
        reset : in STD_LOGIC; 
        PS2_CLK : in STD_LOGIC; 
        PS2_DATA : in STD_LOGIC; 
        seg : out STD_LOGIC_VECTOR (6 downto 0); 
        an : out STD_LOGIC_VECTOR (3 downto 0) 
    ); 
end keyboard_7seg; 
 
architecture Behavioral of keyboard_7seg is 
 
    -- PS/2 keyboard controller component 
    component ps2_keyboard 
        Port ( 
            clk : in STD_LOGIC; 
            reset : in STD_LOGIC; 
            ps2_clk : in STD_LOGIC; 
            ps2_data : in STD_LOGIC; 
            scan_code : out STD_LOGIC_VECTOR(7 downto 0); 
            scan_ready : out STD_LOGIC 
        );
        end component; 
 
    -- 7-segment decoder component 
    component seven_segment_decoder 
        Port ( 
            digit : in STD_LOGIC_VECTOR(4 downto 0); 
            seg_out : out STD_LOGIC_VECTOR(6 downto 0) 
        ); 
    end component; 
 
    signal scan_code : STD_LOGIC_VECTOR(7 downto 0); 
    signal scan_ready : STD_LOGIC; 
    signal current_char : STD_LOGIC_VECTOR(4 downto 0); 
    signal prev_scan_ready : STD_LOGIC; 
 
begin 
 
    -- Instantiate PS/2 keyboard controller 
    ps2_ctrl : ps2_keyboard 
        port map ( 
            clk => clk, 
            reset => reset, 
            ps2_clk => PS2_CLK, 
            ps2_data => PS2_DATA, 
            scan_code => scan_code, 
            scan_ready => scan_ready 
        ); 
 
    -- Instantiate 7-segment decoder 
    seg_decoder : seven_segment_decoder 
        port map ( 
            digit => current_char, 
            seg_out => seg 
        ); 
 
    -- Only use AN0 (rightmost digit), disable others 
    an <= "1110"; 
 
    -- Process to handle keyboard input 
    process(clk, reset) 
    begin 
        if reset = '1' then 
            current_char <= "00000"; 
            prev_scan_ready <= '0'; 
        elsif rising_edge(clk) then 
            prev_scan_ready <= scan_ready; 
             
            -- Detect rising edge of scan_ready 
            if scan_ready = '1' and prev_scan_ready = '0' then
            case scan_code is 
                    -- Numbers 0-9 
                    when X"45" => current_char <= "00000"; -- 0 
                    when X"16" => current_char <= "00001"; -- 1 
                    when X"1E" => current_char <= "00010"; -- 2 
                    when X"26" => current_char <= "00011"; -- 3 
                    when X"25" => current_char <= "00100"; -- 4 
                    when X"2E" => current_char <= "00101"; -- 5 
                    when X"36" => current_char <= "00110"; -- 6 
                    when X"3D" => current_char <= "00111"; -- 7 
                    when X"3E" => current_char <= "01000"; -- 8 
                    when X"46" => current_char <= "01001"; -- 9 
                     
                    -- Letters A-F (displayed as hex) 
                    when X"1C" => current_char <= "01010"; -- A 
                    when X"32" => current_char <= "01011"; -- B 
                    when X"21" => current_char <= "01100"; -- C 
                    when X"23" => current_char <= "01101"; -- D 
                    when X"24" => current_char <= "01110"; -- E 
                    when X"2B" => current_char <= "01111"; -- F 
                     
                    -- Letters G-P (display as 0-9, except H, J, L) 
                    when X"34" => current_char <= "00110"; -- G -> 6 
                    when X"33" => current_char <= "10000"; -- H -> H pattern (special) 
                    when X"43" => current_char <= "00001"; -- I -> 1 
                    when X"3B" => current_char <= "10001"; -- J -> J pattern (special) 
                    when X"42" => current_char <= "00000"; -- K -> 0 
                    when X"4B" => current_char <= "10010"; -- L -> L pattern (special) 
                    when X"3A" => current_char <= "00001"; -- M -> 1 
                    when X"31" => current_char <= "00010"; -- N -> 2 
                    when X"44" => current_char <= "00000"; -- O -> 0 
                    when X"4D" => current_char <= "10011"; -- P -> P pattern (special) 
                     
                    -- Letters Q-Z (display as A-F then 0-9) 
                    when X"15" => current_char <= "00011"; -- Q -> 3 
                    when X"2D" => current_char <= "00100"; -- R -> 4 
                    when X"1B" => current_char <= "00101"; -- S -> 5 
                    when X"2C" => current_char <= "00110"; -- T -> 6 
                    when X"3C" => current_char <= "10100"; -- U -> U pattern (special) 
                    when X"2A" => current_char <= "00111"; -- V -> 7 
                    when X"1D" => current_char <= "01000"; -- W -> 8 
                    when X"22" => current_char <= "01001"; -- X -> 9 
                    when X"35" => current_char <= "10101"; -- Y -> y pattern (special) 
                    when X"1A" => current_char <= "00010"; -- Z -> 2 
                     
                    when others => null; -- Ignore other keys 
end case; 
            end if; 
        end if; 
    end process; 
 
end Behavioral; 
 -- PS/2 Keyboard Controller 
library IEEE; 
use IEEE.STD_LOGIC_1164.ALL; 
use IEEE.NUMERIC_STD.ALL; 
 
entity ps2_keyboard is 
    Port ( 
        clk : in STD_LOGIC; 
        reset : in STD_LOGIC; 
        ps2_clk : in STD_LOGIC; 
        ps2_data : in STD_LOGIC; 
        scan_code : out STD_LOGIC_VECTOR(7 downto 0); 
        scan_ready : out STD_LOGIC 
    ); 
end ps2_keyboard; 
 
architecture Behavioral of ps2_keyboard is 
    signal ps2_clk_sync : STD_LOGIC_VECTOR(2 downto 0); 
    signal ps2_data_sync : STD_LOGIC_VECTOR(1 downto 0); 
    signal ps2_clk_fall : STD_LOGIC; 
    signal bit_count : INTEGER range 0 to 10 := 0; 
    signal shift_reg : STD_LOGIC_VECTOR(10 downto 0); 
    signal parity_check : STD_LOGIC; 
     
begin 
 
    -- Synchronize PS2 signals 
    process(clk, reset) 
    begin 
        if reset = '1' then 
            ps2_clk_sync <= "111"; 
            ps2_data_sync <= "11"; 
        elsif rising_edge(clk) then 
            ps2_clk_sync <= ps2_clk_sync(1 downto 0) & ps2_clk; 
            ps2_data_sync <= ps2_data_sync(0) & ps2_data; 
        end if; 
    end process; 
 
    -- Detect falling edge of PS2 clock 
    ps2_clk_fall <= '1' when ps2_clk_sync = "100" else '0'; 
 
    -- PS2 data reception
      process(clk, reset) 
    begin 
        if reset = '1' then 
            bit_count <= 0; 
            shift_reg <= (others => '0'); 
            scan_code <= (others => '0'); 
            scan_ready <= '0'; 
        elsif rising_edge(clk) then 
            scan_ready <= '0'; 
             
            if ps2_clk_fall = '1' then 
                if bit_count = 0 then 
                    -- Start bit (should be 0) 
                    if ps2_data_sync(1) = '0' then 
                        bit_count <= bit_count + 1; 
                    end if; 
                elsif bit_count >= 1 and bit_count <= 8 then 
                    -- Data bits 
                    shift_reg(bit_count-1) <= ps2_data_sync(1); 
                    bit_count <= bit_count + 1; 
                elsif bit_count = 9 then 
                    -- Parity bit 
                    parity_check <= ps2_data_sync(1); 
                    bit_count <= bit_count + 1; 
                elsif bit_count = 10 then 
                    -- Stop bit (should be 1) 
                    if ps2_data_sync(1) = '1' then 
                        -- Check parity (odd parity) 
                        if (shift_reg(0) xor shift_reg(1) xor shift_reg(2) xor shift_reg(3) 
xor 
                            shift_reg(4) xor shift_reg(5) xor shift_reg(6) xor shift_reg(7) 
xor 
                            parity_check) = '1' then 
                            scan_code <= shift_reg(7 downto 0); 
                            scan_ready <= '1'; 
                        end if; 
                    end if; 
                    bit_count <= 0; 
                end if; 
            end if; 
        end if; 
    end process; 
 
end Behavioral; 
 -- 7-Segment Display Decoder 
library IEEE; 
use IEEE.STD_LOGIC_1164.ALL;
entity seven_segment_decoder is 
    Port ( 
        digit : in STD_LOGIC_VECTOR(4 downto 0); 
        seg_out : out STD_LOGIC_VECTOR(6 downto 0) 
    ); 
end seven_segment_decoder; 
 
architecture Behavioral of seven_segment_decoder is 
begin 
    process(digit) 
    begin 
        case digit is 
            when "00000" => seg_out <= "1000000"; -- 0 
            when "00001" => seg_out <= "1111001"; -- 1  
            when "00010" => seg_out <= "0100100"; -- 2 
            when "00011" => seg_out <= "0110000"; -- 3  
            when "00100" => seg_out <= "0011001"; -- 4 
            when "00101" => seg_out <= "0010010"; -- 5 
            when "00110" => seg_out <= "0000010"; -- 6 
            when "00111" => seg_out <= "1111000"; -- 7 
            when "01000" => seg_out <= "0000000"; -- 8 
            when "01001" => seg_out <= "0010000"; -- 9 
            when "01010" => seg_out <= "0001000"; -- A 
            when "01011" => seg_out <= "0000011"; -- b 
            when "01100" => seg_out <= "1000110"; -- C 
            when "01101" => seg_out <= "0100001"; -- d 
            when "01110" => seg_out <= "0000110"; -- E 
            when "01111" => seg_out <= "0001110"; -- F 
            when "10000" => seg_out <= "0001001"; -- H 
            when "10001" => seg_out <= "1100001"; -- J 
            when "10010" => seg_out <= "1000111"; -- L 
            when "10011" => seg_out <= "0001100"; -- P 
            when "10100" => seg_out <= "1000001"; -- U 
            when "10101" => seg_out <= "0010001"; -- y 
             
            when others => seg_out <= "1111111"; -- blank 
        end case; 
    end process; 
end Behavioral;