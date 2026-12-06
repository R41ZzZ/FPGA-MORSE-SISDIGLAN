library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity chat_buffer is
    generic (
        MAX_LINES : integer := 16;
        LINE_LEN  : integer := 64
    );
    port(
        clk       : in  std_logic;
        resetn    : in  std_logic;
        
        -- write interface
        write_line : in  std_logic;    -- 1 = commit new line
        user_id    : in  std_logic;    -- 0 = A, 1 = B
        char_in    : in  std_logic_vector(7 downto 0);
        char_wr    : in  std_logic;    -- write character into active line

        -- VGA read interface (now std_logic_vector to match vga_renderer outputs)
        line_select : in  std_logic_vector(3 downto 0);  -- ceil(log2(MAX_LINES)) bits
        col_select  : in  std_logic_vector(5 downto 0);  -- ceil(log2(LINE_LEN)) bits
        char_out    : out std_logic_vector(7 downto 0);
        user_out    : out std_logic      -- bubble color
    );
end entity;

architecture rtl of chat_buffer is

    type line_type is array(0 to LINE_LEN-1) of std_logic_vector(7 downto 0);
    type ram_type is array(0 to MAX_LINES-1) of line_type;
    type user_ram_type is array(0 to MAX_LINES-1) of std_logic;

    signal ram      : ram_type;
    signal user_ram : user_ram_type;
    signal wr_line  : integer range 0 to MAX_LINES-1 := 0;
    signal wr_col   : integer range 0 to LINE_LEN-1 := 0;

    -- internal read indices converted from std_logic_vector
    signal rd_line_idx : integer range 0 to MAX_LINES-1 := 0;
    signal rd_col_idx  : integer range 0 to LINE_LEN-1 := 0;

begin
    -- initialize ram and user_ram to spaces/zero at reset
    process(clk)
    begin
        if rising_edge(clk) then
            if resetn = '0' then
                wr_line <= 0;
                wr_col  <= 0;
                -- initialize memory content to space (0x20)
                for i in 0 to MAX_LINES-1 loop
                  for j in 0 to LINE_LEN-1 loop
                    ram(i)(j) <= x"20";
                  end loop;
                  user_ram(i) <= '0';
                end loop;
            else
                if char_wr = '1' then
                    ram(wr_line)(wr_col) <= char_in;
                    if wr_col < LINE_LEN-1 then
                        wr_col <= wr_col + 1;
                    end if;
                end if;

                if write_line = '1' then
                    user_ram(wr_line) <= user_id;
                    if wr_line = MAX_LINES-1 then
                      wr_line <= 0;
                    else
                      wr_line <= wr_line + 1;
                    end if;
                    wr_col <= 0;
                end if;
            end if;
        end if;
    end process;

    -- convert vector addresses to integer for read (combinational)
    process(line_select, col_select)
    begin
      rd_line_idx <= to_integer(unsigned(line_select));
      rd_col_idx  <= to_integer(unsigned(col_select));
      -- clamp to safe range (defensive)
      if rd_line_idx < 0 then rd_line_idx <= 0; end if;
      if rd_line_idx > MAX_LINES-1 then rd_line_idx <= MAX_LINES-1; end if;
      if rd_col_idx < 0 then rd_col_idx <= 0; end if;
      if rd_col_idx > LINE_LEN-1 then rd_col_idx <= LINE_LEN-1; end if;
    end process;

    char_out <= ram(rd_line_idx)(rd_col_idx);
    user_out <= user_ram(rd_line_idx);

end architecture;
