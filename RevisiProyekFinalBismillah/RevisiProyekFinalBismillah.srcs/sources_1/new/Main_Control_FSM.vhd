library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Main_Control_FSM is
    Port ( 
        clk           : in STD_LOGIC;
        reset         : in STD_LOGIC;
        scan_code     : in STD_LOGIC_VECTOR(7 downto 0);
        key_valid     : in STD_LOGIC;
        key_up        : in STD_LOGIC;
        
        char_from_morse : in STD_LOGIC_VECTOR(7 downto 0);
        char_ready      : in STD_LOGIC;
        
        flash_busy      : in STD_LOGIC;
        flash_data_out  : in STD_LOGIC_VECTOR(7 downto 0);
        
        flash_trigger_save : out STD_LOGIC;
        flash_trigger_load : out STD_LOGIC;
        flash_data_in      : out STD_LOGIC_VECTOR(7 downto 0);
        flash_addr_offset  : out INTEGER;
        
        ram_we_curr     : out STD_LOGIC;
        ram_we_hist     : out STD_LOGIC;
        ram_addr        : out INTEGER range 0 to 255;
        ram_data        : out STD_LOGIC_VECTOR(7 downto 0);
        
        state_status    : out STD_LOGIC_VECTOR(1 downto 0);
        cursor_pos      : out STD_LOGIC_VECTOR(1 downto 0);
        input_mode_led  : out STD_LOGIC
    );
end Main_Control_FSM;

architecture Behavioral of Main_Control_FSM is
    type state_type is (MENU, PREP_LOAD, LOAD_LOOP, PREP_SAVE, SAVE_LOOP, CHAT_ACTIVE);
    signal current_state : state_type := MENU;
    signal cursor_idx : integer range 0 to 1 := 0;
    signal input_mode : std_logic := '0';
    signal char_ptr : integer range 0 to 255 := 0;
    type char_buffer_type is array (0 to 255) of std_logic_vector(7 downto 0);
    signal internal_buffer : char_buffer_type;

begin
    state_status <= "00" when current_state = MENU else "01" when (current_state = PREP_LOAD or current_state = LOAD_LOOP) else "10";
    cursor_pos <= std_logic_vector(to_unsigned(cursor_idx, 2));
    input_mode_led <= input_mode;

    process(clk, reset)
    begin
        if reset = '1' then
            current_state <= MENU;
            cursor_idx <= 0;
        elsif rising_edge(clk) then
            flash_trigger_save <= '0'; flash_trigger_load <= '0'; ram_we_curr <= '0'; ram_we_hist <= '0';

            -- LOGIKA INPUT LEBIH AGRESIF (IGNORE KEY UP UNTUK MENU)
            if key_valid = '1' then
                -- Abaikan kode F0 dan E0 agar FSM tidak bingung
                if scan_code /= x"F0" and scan_code /= x"E0" then
                    
                    case current_state is
                        when MENU =>
                            -- Jika Tombol DITEKAN (Bukan dilepas)
                            if key_up = '0' then
                                -- Panah Bawah / S / 2
                                if scan_code = x"72" or scan_code = x"1B" or scan_code = x"1E" then 
                                    cursor_idx <= 1; 
                                -- Panah Atas / W / 1
                                elsif scan_code = x"75" or scan_code = x"1D" or scan_code = x"16" then
                                    cursor_idx <= 0; 
                                -- Enter / Spasi
                                elsif scan_code = x"5A" or scan_code = x"29" then 
                                    if cursor_idx = 0 then char_ptr <= 0; current_state <= CHAT_ACTIVE;
                                    else char_ptr <= 0; current_state <= PREP_LOAD; end if;
                                end if;
                            end if;

                        when CHAT_ACTIVE =>
                            if key_up = '0' then
                                if scan_code = x"76" then current_state <= MENU; end if; -- ESC
                                if scan_code = x"0D" then input_mode <= not input_mode; end if; -- TAB
                                if scan_code = x"05" then char_ptr <= 0; current_state <= PREP_SAVE; end if; -- F1
                            end if;
                        when others => null;
                    end case;
                end if;
            end if;

            -- LOGIKA DATA (Tidak Berubah)
            if current_state = CHAT_ACTIVE and char_ready = '1' then
                if char_ptr < 255 then
                    internal_buffer(char_ptr) <= char_from_morse;
                    ram_data <= char_from_morse; ram_addr <= char_ptr; ram_we_curr <= '1';
                    char_ptr <= char_ptr + 1;
                end if;
            end if;
            
            -- STATE FLASH (Tidak Berubah)
            case current_state is
                when PREP_LOAD => if flash_busy='0' then flash_trigger_load<='1'; flash_addr_offset<=char_ptr; current_state<=LOAD_LOOP; end if;
                when LOAD_LOOP => if flash_busy='0' then ram_data<=flash_data_out; ram_addr<=char_ptr; ram_we_hist<='1'; 
                                  if char_ptr<255 then char_ptr<=char_ptr+1; current_state<=PREP_LOAD; else char_ptr<=0; current_state<=CHAT_ACTIVE; end if; end if;
                when PREP_SAVE => if flash_busy='0' then flash_data_in<=internal_buffer(char_ptr); flash_addr_offset<=char_ptr; flash_trigger_save<='1'; current_state<=SAVE_LOOP; end if;
                when SAVE_LOOP => if flash_busy='0' then if char_ptr<255 then char_ptr<=char_ptr+1; current_state<=PREP_SAVE; else char_ptr<=0; current_state<=CHAT_ACTIVE; end if; end if;
                when others => null;
            end case;
        end if;
    end process;
end Behavioral;