library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ps2_keyboard is
    Port (
        clk          : in  std_logic;
        ps2_clk      : in  std_logic;
        ps2_data     : in  std_logic;

        ascii_out    : out std_logic_vector(7 downto 0);
        new_char     : out std_logic;

        f2_pressed   : out std_logic;
        tab_pressed  : out std_logic;
        kb_reset_pressed : out std_logic
    );
end ps2_keyboard;

architecture Behavioral of ps2_keyboard is

    type rom_type is array (0 to 255) of std_logic_vector(7 downto 0);

    constant SCANCODE_TO_ASCII : rom_type := (
        41 => x"20",
        73 => x"2E",
        78 => x"2D",
        90 => x"0D",
        others => x"00"
    );

    constant F2_SC  : integer := 16#05#;
    constant TAB_SC : integer := 16#0D#;
    constant ESC_SC : integer := 16#76#;

    signal ps2_clk_sync  : std_logic_vector(2 downto 0) := (others => '1');
    signal ps2_data_sync : std_logic_vector(2 downto 0) := (others => '1');

    type state_type is (IDLE, READ_BITS, DONE);
    signal state   : state_type := IDLE;

    signal bit_count : integer range 0 to 10 := 0;
    signal ps2_frame : std_logic_vector(10 downto 0);

    signal is_release : std_logic := '0';

    signal internal_new        : std_logic := '0';
    signal internal_ascii      : std_logic_vector(7 downto 0) := x"00";
    signal internal_f2         : std_logic := '0';
    signal internal_tab        : std_logic := '0';
    signal internal_reset      : std_logic := '0';

begin

    process(clk)
    begin
        if rising_edge(clk) then
            ps2_clk_sync  <= ps2_clk_sync(1 downto 0) & ps2_clk;
            ps2_data_sync <= ps2_data_sync(1 downto 0) & ps2_data;
        end if;
    end process;

    process(clk)
        variable sc : integer;
        variable tmp : std_logic_vector(7 downto 0);
    begin
        if rising_edge(clk) then

            internal_new   <= '0';
            internal_f2    <= '0';
            internal_tab   <= '0';
            internal_reset <= '0';

            case state is

                when IDLE =>
                    if ps2_clk_sync(2)='1' and ps2_clk_sync(1)='0' then
                        if ps2_data_sync(1)='0' then
                            bit_count <= 0;
                            ps2_frame <= (others=>'0');
                            state <= READ_BITS;
                        end if;
                    end if;

                when READ_BITS =>
                    if ps2_clk_sync(2)='1' and ps2_clk_sync(1)='0' then
                        if bit_count < 10 then
                            ps2_frame(bit_count) <= ps2_data_sync(1);
                            bit_count <= bit_count+1;
                        else
                            ps2_frame(10) <= ps2_data_sync(1);
                            state <= DONE;
                        end if;
                    end if;

                when DONE =>
                    sc := to_integer(unsigned(ps2_frame(8 downto 1)));

                    if ps2_frame(10)='1' and ps2_frame(0)='0' then

                        if sc = 16#F0# then
                            is_release <= '1';

                        elsif is_release='1' then
                            is_release <= '0';

                        else

                            if sc = F2_SC then
                                internal_f2 <= '1';

                            elsif sc = TAB_SC then
                                internal_tab <= '1';

                            elsif sc = ESC_SC then
                                internal_reset <= '1';

                            else
                                tmp := SCANCODE_TO_ASCII(sc);
                                if tmp /= x"00" then
                                    internal_ascii <= tmp;
                                    internal_new   <= '1';
                                end if;
                            end if;

                        end if;
                    end if;

                    state <= IDLE;

            end case;
        end if;
    end process;

    ascii_out         <= internal_ascii;
    new_char          <= internal_new;
    f2_pressed        <= internal_f2;
    tab_pressed       <= internal_tab;
    kb_reset_pressed  <= internal_reset;

end Behavioral;