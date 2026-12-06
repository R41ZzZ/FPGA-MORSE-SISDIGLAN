library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library UNISIM;
use UNISIM.vcomponents.all;

entity SPI_Flash_Driver is
    Port ( 
        clk           : in STD_LOGIC;
        reset         : in STD_LOGIC;
        trigger_save  : in STD_LOGIC;
        trigger_load  : in STD_LOGIC;
        busy          : out STD_LOGIC;
        data_to_write : in STD_LOGIC_VECTOR(7 downto 0); 
        data_read_out : out STD_LOGIC_VECTOR(7 downto 0);
        qspi_cs       : out STD_LOGIC;
        qspi_dq       : inout STD_LOGIC_VECTOR(3 downto 0) 
    );
end SPI_Flash_Driver;

architecture Behavioral of SPI_Flash_Driver is
    -- Commands
    constant CMD_WRITE_ENABLE : std_logic_vector(7 downto 0) := x"06";
    constant CMD_SECTOR_ERASE : std_logic_vector(7 downto 0) := x"D8"; 
    constant CMD_PAGE_PROGRAM : std_logic_vector(7 downto 0) := x"02"; 
    constant CMD_READ_DATA    : std_logic_vector(7 downto 0) := x"03"; 
    constant CMD_READ_STATUS  : std_logic_vector(7 downto 0) := x"05"; 
    constant USER_ADDRESS     : std_logic_vector(23 downto 0) := x"300000";

    type state_type is (IDLE, SEND_WREN, CHECK_WIP, SEND_ERASE_CMD, SEND_ADDR_ERASE, SEND_WREN_2, SEND_PROG_CMD, SEND_ADDR_PROG, SEND_DATA_BYTE, SEND_READ_CMD, SEND_ADDR_READ, READ_DATA_BYTE, FINISH);
    signal state : state_type := IDLE;
    signal return_state : state_type := IDLE; 

    signal bit_cnt : integer range 0 to 31 := 0;
    signal shift_reg_in  : std_logic_vector(7 downto 0) := (others => '0');
    signal mosi_internal : std_logic := '0';
    signal miso_sample : std_logic;

begin
    STARTUPE2_inst : STARTUPE2
    generic map ( PROG_USR => "FALSE", SIM_CCLK_FREQ => 0.0 )
    port map (
        CFGCLK => open, CFGMCLK => open, EOS => open, PREQ => open, CLK => '0', GSR => '0', GTS => '0', KEYCLEARB => '0', PACK => '0',
        USRCCLKO => clk, USRCCLKTS => '0', USRDONEO => '1', USRDONETS => '1' 
    );

    -- FIX WARNING MULTI-TERM: Gunakan 'Z' untuk pin yang tidak dipakai aktif
    qspi_dq(0) <= mosi_internal; 
    qspi_dq(1) <= 'Z'; 
    qspi_dq(2) <= 'Z'; -- Biarkan Pull-up Board bekerja
    qspi_dq(3) <= 'Z'; -- Biarkan Pull-up Board bekerja
    
    miso_sample <= qspi_dq(1); 

    process(clk, reset)
    begin
        if reset = '1' then
            state <= IDLE; qspi_cs <= '1'; busy <= '0'; mosi_internal <= '0'; bit_cnt <= 0;
        elsif falling_edge(clk) then 
            case state is
                when IDLE =>
                    qspi_cs <= '1'; busy <= '0'; bit_cnt <= 0;
                    if trigger_save = '1' then state <= SEND_WREN; busy <= '1';
                    elsif trigger_load = '1' then state <= SEND_READ_CMD; busy <= '1'; end if;

                when SEND_WREN => -- Write Enable 1
                    qspi_cs <= '0';
                    if bit_cnt < 8 then mosi_internal <= CMD_WRITE_ENABLE(7 - bit_cnt); bit_cnt <= bit_cnt + 1;
                    else qspi_cs <= '1'; bit_cnt <= 0; state <= SEND_ERASE_CMD; end if;

                when SEND_ERASE_CMD => -- Erase Command
                    qspi_cs <= '0';
                    if bit_cnt < 8 then mosi_internal <= CMD_SECTOR_ERASE(7 - bit_cnt); bit_cnt <= bit_cnt + 1;
                    else bit_cnt <= 0; state <= SEND_ADDR_ERASE; end if;
                
                when SEND_ADDR_ERASE => -- Erase Address
                    if bit_cnt < 24 then mosi_internal <= USER_ADDRESS(23 - bit_cnt); bit_cnt <= bit_cnt + 1;
                    else qspi_cs <= '1'; bit_cnt <= 0; return_state <= SEND_WREN_2; state <= CHECK_WIP; end if;

                when CHECK_WIP => -- Poll Busy Flag
                    qspi_cs <= '0';
                    if bit_cnt < 8 then mosi_internal <= CMD_READ_STATUS(7 - bit_cnt); bit_cnt <= bit_cnt + 1;
                    else
                        if miso_sample = '0' then qspi_cs <= '1'; bit_cnt <= 0; state <= return_state; 
                        else qspi_cs <= '1'; bit_cnt <= 0; end if; -- Ulangi cek
                    end if;

                when SEND_WREN_2 => -- Write Enable 2 (Sebelum Program)
                    qspi_cs <= '0';
                    if bit_cnt < 8 then mosi_internal <= CMD_WRITE_ENABLE(7 - bit_cnt); bit_cnt <= bit_cnt + 1;
                    else qspi_cs <= '1'; bit_cnt <= 0; state <= SEND_PROG_CMD; end if;

                when SEND_PROG_CMD => -- Program Command
                    qspi_cs <= '0';
                    if bit_cnt < 8 then mosi_internal <= CMD_PAGE_PROGRAM(7 - bit_cnt); bit_cnt <= bit_cnt + 1;
                    else bit_cnt <= 0; state <= SEND_ADDR_PROG; end if;

                when SEND_ADDR_PROG => -- Program Address
                    if bit_cnt < 24 then mosi_internal <= USER_ADDRESS(23 - bit_cnt); bit_cnt <= bit_cnt + 1;
                    else bit_cnt <= 0; state <= SEND_DATA_BYTE; end if;

                when SEND_DATA_BYTE => -- Program Data
                    if bit_cnt < 8 then mosi_internal <= data_to_write(7 - bit_cnt); bit_cnt <= bit_cnt + 1;
                    else qspi_cs <= '1'; bit_cnt <= 0; return_state <= FINISH; state <= CHECK_WIP; end if;

                when SEND_READ_CMD => -- Read Command
                    qspi_cs <= '0';
                    if bit_cnt < 8 then mosi_internal <= CMD_READ_DATA(7 - bit_cnt); bit_cnt <= bit_cnt + 1;
                    else bit_cnt <= 0; state <= SEND_ADDR_READ; end if;

                when SEND_ADDR_READ => -- Read Address
                    if bit_cnt < 24 then mosi_internal <= USER_ADDRESS(23 - bit_cnt); bit_cnt <= bit_cnt + 1;
                    else bit_cnt <= 0; state <= READ_DATA_BYTE; end if;

                when READ_DATA_BYTE => -- Read Data
                    if bit_cnt < 8 then shift_reg_in(7 - bit_cnt) <= miso_sample; bit_cnt <= bit_cnt + 1;
                    else qspi_cs <= '1'; data_read_out <= shift_reg_in; state <= FINISH; end if;

                when FINISH => busy <= '0'; state <= IDLE;
                when others => state <= IDLE;
            end case;
        end if;
    end process;
end Behavioral;