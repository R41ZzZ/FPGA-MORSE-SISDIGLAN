library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity chat_morse_top is
    port (
        clk100   : in std_logic;
        resetn   : in std_logic;

        ps2_clk  : in std_logic;
        ps2_data : in std_logic;

        -- VGA output
        hsync : out std_logic;
        vsync : out std_logic;
        red   : out std_logic_vector(3 downto 0);
        green : out std_logic_vector(3 downto 0);
        blue  : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of chat_morse_top is

    --------------------------------------------------------------------
    -- Internal Signals
    --------------------------------------------------------------------
    signal scan_byte   : std_logic_vector(7 downto 0);
    signal scan_valid  : std_logic;

    signal ascii_byte  : std_logic_vector(7 downto 0);
    signal ascii_valid : std_logic;

    signal morse_char  : std_logic_vector(7 downto 0);
    signal morse_valid : std_logic;

    -- Chat buffer interface
    signal line_addr  : std_logic_vector(3 downto 0);
    signal col_addr   : std_logic_vector(5 downto 0);
    signal char_out   : std_logic_vector(7 downto 0);
    signal user_out   : std_logic;

    -- Write control
    signal write_line : std_logic := '0';
    signal char_wr    : std_logic := '0';
    signal user_id    : std_logic := '0';  -- default user A

    -- Pixel clock (25 MHz)
    signal clk25 : std_logic := '0';

begin
    --------------------------------------------------------------------
    -- Clock Divider 100 MHz → 25 MHz
    --------------------------------------------------------------------
    process(clk100)
    variable div : std_logic := '0';
    begin
        if rising_edge(clk100) then
            div := NOT div;
            clk25 <= div;   -- 100 MHz / 2 = 50 MHz, /2 lagi = 25 MHz
        end if;
    end process;

    --------------------------------------------------------------------
    -- PS2 Receiver Instance (sesuai 100% top Anda)
    --------------------------------------------------------------------
    ps2_inst : entity work.ps2_receiver
        port map(
            clk        => clk100,
            resetn     => resetn,
            ps2_clk    => ps2_clk,
            ps2_data   => ps2_data,
            scan_code  => scan_byte,
            byte_ready => scan_valid
        );

    --------------------------------------------------------------------
    -- Scan Code → ASCII Decoder
    --------------------------------------------------------------------
    map_inst : entity work.scan_to_ascii
        port map(
            scan_code  => scan_byte,
            make       => '1',
            ascii_out  => ascii_byte,
            valid      => ascii_valid
        );

    --------------------------------------------------------------------
    -- Morse FSM → menghasilkan karakter final
    --------------------------------------------------------------------
    morse_inst : entity work.morse_fsm
        port map(
            clk            => clk100,
            resetn         => resetn,
            in_ascii       => ascii_byte,
            in_valid       => ascii_valid,
            out_char       => morse_char,
            out_char_valid => morse_valid,
            user_toggle    => user_id,
            mode_toggle    => open
        );

    --------------------------------------------------------------------
    -- CHAT BUFFER
    --------------------------------------------------------------------
    chat_buffer_inst : entity work.chat_buffer
        generic map(
            MAX_LINES => 16,
            LINE_LEN  => 64
        )
        port map(
            clk         => clk100,
            resetn      => resetn,

            write_line  => write_line,
            user_id     => user_id,
            char_in     => morse_char,
            char_wr     => char_wr,

            line_select => line_addr,
            col_select  => col_addr,
            char_out    => char_out,
            user_out    => user_out
        );

    --------------------------------------------------------------------
    -- LOGIC: Saat morse_valid = 1 → tulis karakter
    --------------------------------------------------------------------
    process(clk100)
    begin
        if rising_edge(clk100) then
            if resetn = '0' then
                char_wr    <= '0';
                write_line <= '0';
            else
                char_wr    <= morse_valid;  -- setiap karakter masuk
                write_line <= '0';

                if morse_char = x"0D" then  -- ENTER
                    write_line <= '1';
                end if;
            end if;
        end if;
    end process;

    --------------------------------------------------------------------
    -- VGA Renderer
    --------------------------------------------------------------------
    vga_inst : entity work.vga_renderer
        port map(
            clk_pix   => clk25,
            resetn    => resetn,

            hsync     => hsync,
            vsync     => vsync,
            red       => red,
            green     => green,
            blue      => blue,

            line_addr => line_addr,
            col_addr  => col_addr,

            char_in   => char_out,
            user_in   => user_out
        );

end architecture;
