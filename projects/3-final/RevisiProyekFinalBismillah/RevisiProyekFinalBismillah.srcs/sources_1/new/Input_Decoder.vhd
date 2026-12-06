library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Input_Decoder is
    Port ( 
        clk          : in STD_LOGIC;
        reset        : in STD_LOGIC;
        scan_code    : in STD_LOGIC_VECTOR(7 downto 0);
        scan_ready   : in STD_LOGIC;
        key_released : in STD_LOGIC;
        input_mode   : in STD_LOGIC;
        morse_signal : out STD_LOGIC_VECTOR(1 downto 0);
        signal_ready : out STD_LOGIC
    );
end Input_Decoder;

architecture Behavioral of Input_Decoder is
    signal timer_counter : integer := 0;
    constant THRESHOLD : integer := 20000000;
    signal key_held : std_logic := '0';
begin
    process(clk)
    begin
        if rising_edge(clk) then
            -- FIX WARNING: Gunakan Reset
            if reset = '1' then
                timer_counter <= 0;
                key_held <= '0';
                signal_ready <= '0';
                morse_signal <= "00";
            else
                signal_ready <= '0';
                morse_signal <= "00";

                if scan_ready = '1' then
                    if key_released = '1' then
                        if input_mode = '1' and key_held = '1' then
                             if timer_counter < THRESHOLD then morse_signal <= "01";
                             else morse_signal <= "10"; end if;
                             signal_ready <= '1';
                             key_held <= '0';
                             timer_counter <= 0;
                        end if;
                    else
                        if input_mode = '0' then 
                            if scan_code = x"49" then morse_signal <= "01"; signal_ready <= '1'; end if; 
                            if scan_code = x"4E" then morse_signal <= "10"; signal_ready <= '1'; end if; 
                        else 
                            if scan_code = x"29" then key_held <= '1'; end if; 
                        end if;
                    end if;
                end if;
                
                if key_held = '1' then timer_counter <= timer_counter + 1; end if;
            end if;
        end if;
    end process;
end Behavioral;