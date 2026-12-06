library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Input_Mapper is
    Port (
        clk         : in  STD_LOGIC;
        reset       : in  STD_LOGIC;
        scan_ready  : in  STD_LOGIC;
        scan_code   : in  STD_LOGIC_VECTOR (7 downto 0);
        
        morse_input : out STD_LOGIC_VECTOR (1 downto 0); 
        trigger     : out STD_LOGIC; 
        toggle_user : out STD_LOGIC; 
        send_msg    : out STD_LOGIC; 
        backspace   : out STD_LOGIC;
        clear_chat  : out STD_LOGIC -- SIGNAL BARU: RESET CHAT
    );
end Input_Mapper;

architecture Behavioral of Input_Mapper is
    type state_type is (IDLE, IGNORE_BREAK);
    signal state : state_type := IDLE;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            trigger     <= '0';
            toggle_user <= '0';
            send_msg    <= '0';
            backspace   <= '0';
            clear_chat  <= '0'; -- Default 0
            morse_input <= "00"; 

            if reset = '1' then
                state <= IDLE;
            else
                if scan_ready = '1' then
                    case state is
                        when IDLE =>
                            if scan_code = X"F0" then
                                state <= IGNORE_BREAK;
                            else
                                case scan_code is
                                    -- MORSE INPUT
                                    when X"49" => morse_input <= "01"; trigger <= '1'; -- Titik (.)
                                    when X"4E" => morse_input <= "10"; trigger <= '1'; -- Strip (-)
                                    when X"29" => morse_input <= "11"; trigger <= '1'; -- Spasi (Translate)
                                    
                                    -- KONTROL
                                    when X"0D" => toggle_user <= '1'; -- TAB
                                    when X"5A" => send_msg    <= '1'; -- ENTER
                                    when X"66" => backspace   <= '1'; -- BACKSPACE
                                    when X"76" => clear_chat  <= '1'; -- ESC (CLEAR CHAT)
                                        
                                    when others => null;
                                end case;
                            end if;

                        when IGNORE_BREAK =>
                            state <= IDLE;
                    end case;
                end if;
            end if;
        end if;
    end process;
end Behavioral;