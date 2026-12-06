library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Menggunakan nama entitas 'font_rom' agar sesuai dengan nama file Anda
entity font_rom is
    Port ( 
        clk     : in  STD_LOGIC;
        addr    : in  STD_LOGIC_VECTOR (10 downto 0); -- 11 bit (256 char * 8 baris)
        data_out: out STD_LOGIC_VECTOR (7 downto 0)  -- 8-bit data baris (lebar 8 piksel)
    );
end font_rom;

architecture Behavioral of font_rom is

    -- Tipe data untuk menyimpan ROM
    -- 2048 alamat (256 karakter * 8 baris per karakter)
    -- Masing-masing 8 bit lebarnya
    type T_ROM is array (0 to 2047) of STD_LOGIC_VECTOR (7 downto 0);

    -- Inisialisasi ROM (Read-Only Memory)
    -- Alamat dihitung sebagai: (Kode ASCII * 8) + baris
    
    constant FONT_ROM_INIT : T_ROM := (
        -- Data untuk 'A' (ASCII 0x41)
        -- Alamat = 0x41 * 8 = 0x208
        16#208# => "00011000", -- Baris 0
        16#209# => "00100100", -- Baris 1
        16#20A# => "01000010", -- Baris 2
        16#20B# => "01000010", -- Baris 3
        16#20C# => "01111110", -- Baris 4
        16#20D# => "01000010", -- Baris 5
        16#20E# => "01000010", -- Baris 6
        16#20F# => "00000000", -- Baris 7 (spasi)
        
        -- Data untuk 'B' (ASCII 0x42)
        -- Alamat = 0x42 * 8 = 0x210
        16#210# => "01111100", -- Baris 0
        16#211# => "01000010", -- Baris 1
        16#212# => "01000010", -- Baris 2
        16#213# => "01111100", -- Baris 3
        16#214# => "01000010", -- Baris 4
        16#215# => "01000010", -- Baris 5
        16#216# => "01111100", -- Baris 6
        16#217# => "00000000", -- Baris 7 (spasi)

        -- Data untuk 'C' (ASCII 0x43)
        -- Alamat = 0x43 * 8 = 0x218
        16#218# => "00111110", -- Baris 0
        16#219# => "01000000", -- Baris 1
        16#21A# => "01000000", -- Baris 2
        16#21B# => "01000000", -- Baris 3
        16#21C# => "01000000", -- Baris 4
        16#21D# => "01000000", -- Baris 5
        16#21E# => "00111110", -- Baris 6
        16#21F# => "00000000", -- Baris 7 (spasi)
        
        -- Inisialisasi semua alamat lain ke 0 (karakter NULL)
        others => "00000000"
    );

    -- Sinyal untuk menahan data output (ini menciptakan register)
    signal rom_data_reg : STD_LOGIC_VECTOR (7 downto 0) := (others => '0');

begin
    -- ROM sederhana (akan disintesis oleh Vivado sebagai Block RAM)
    process(clk)
    begin
        if rising_edge(clk) then
            -- Baca data dari ROM sesuai alamat yang diminta
            rom_data_reg <= FONT_ROM_INIT(to_integer(unsigned(addr)));
        end if;
    end process;
    
    -- Kirim data yang sudah dibaca ke port output
    data_out <= rom_data_reg;

end Behavioral;