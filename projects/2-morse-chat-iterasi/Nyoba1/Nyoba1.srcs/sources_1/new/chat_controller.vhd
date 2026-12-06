library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Ini adalah MODUL KONTROL "MODEL CHAT" (PEROMBAKAN BESAR)
-- PERBAIKAN:
-- 1. Logika diubah dari "real-time" (model mesin tik) menjadi "buffer-dan-submit"
--    (model aplikasi chat) sesuai permintaan.
-- 2. Menambahkan "line_buffer" internal untuk menampung ketikan.
-- 3. Menambahkan State Machine (STATE_BUFFERING, STATE_SUBMITTING).
-- 4. Menulis ke BRAM utama HANYA saat state=STATE_SUBMITTING (setelah Enter).
-- 5. Tetap mempertahankan perbaikan F2/Tab dan perbaikan timing.

entity chat_controller is
    generic (
        RAM_DEPTH   : integer := 4800;
        ADDR_WIDTH  : integer := 13; 
        DATA_WIDTH  : integer := 41 
    );
    Port (
        clk        : in  std_logic;
        reset      : in  std_logic;
        f2_pressed  : in  std_logic;
        tab_pressed : in  std_logic;
        letter_done     : in  std_logic;
        word_space_done : in  std_logic;
        enter_done      : in  std_logic;
        morse_data_in   : in  std_logic_vector(31 downto 0);
        ascii_data_in   : in  std_logic_vector(7 downto 0);
        mode_sel : out std_logic;
        user_sel : out std_logic;
        mem_w_en   : out std_logic;
        mem_w_addr : out std_logic_vector(ADDR_WIDTH-1 downto 0);
        mem_w_data : out std_logic_vector(DATA_WIDTH-1 downto 0)
    );
end chat_controller;

architecture Behavioral of chat_controller is

    -- Lebar baris di layar (80 karakter)
    constant H_CHARS : integer := 80;
    -- Tinggi layar di layar (60 baris)
    constant V_CHARS : integer := 60;

    -- Tipe data untuk Line Buffer internal
    type line_buffer_type is array (0 to H_CHARS-1) of std_logic_vector(DATA_WIDTH-1 downto 0);
    signal line_buffer : line_buffer_type;
    
    -- Pointer untuk buffer internal (di mana kita mengetik)
    signal line_buffer_ptr : integer range 0 to H_CHARS := 0; -- (Bisa sampai 80)
    
    -- State internal untuk mode dan user
    signal mode_state, user_sel_internal : std_logic := '0';
    
    -- Pointer untuk BRAM utama (di mana data ditampilkan)
    signal ptr_row : integer range 0 to V_CHARS-1 := 0;
    signal ptr_col : integer range 0 to H_CHARS-1 := 0;
    
    -- State machine untuk (BUFFERING vs SUBMITTING)
    type state_t is (STATE_BUFFERING, STATE_SUBMITTING);
    signal state : state_t := STATE_BUFFERING;
    
    -- Counter untuk proses submit
    signal submit_counter : integer range 0 to H_CHARS-1 := 0;
    
    -- Sinyal BRAM internal (untuk perbaikan timing)
    signal internal_mem_w_en   : std_logic;
    signal internal_mem_w_addr : std_logic_vector(ADDR_WIDTH-1 downto 0);
    signal internal_mem_w_data : std_logic_vector(DATA_WIDTH-1 downto 0);

begin

    -- Proses Kontrol Utama (State Machine)
    process (clk, reset)
    begin
        if reset = '1' then
            -- Reset semua state
            ptr_row <= 0;
            ptr_col <= 0;
            mode_state <= '0';
            user_sel_internal <= '0';
            line_buffer_ptr <= 0;
            state <= STATE_BUFFERING;
            submit_counter <= 0;
            internal_mem_w_en <= '0';
            
        elsif rising_edge(clk) then
        
            -- Setel ulang pulsa BRAM setiap siklus
            internal_mem_w_en <= '0';
            
            -- 1. Logika Toggle (selalu aktif)
            if f2_pressed = '1' then
                mode_state <= not mode_state;
            end if;
            if tab_pressed = '1' then
                user_sel_internal <= not user_sel_internal;
            end if;
            
            -- 2. Logika State Machine Utama
            case state is
            
                -- === STATE: MENGETIK DAN MENYIMPAN KE BUFFER ===
                when STATE_BUFFERING =>
                    
                    -- Jika ada huruf baru DAN buffer belum penuh
                    if letter_done = '1' and line_buffer_ptr < H_CHARS then
                        -- Simpan data ke LINE BUFFER (bukan BRAM)
                        line_buffer(line_buffer_ptr) <= user_sel_internal & morse_data_in & ascii_data_in;
                        line_buffer_ptr <= line_buffer_ptr + 1;
                    
                    -- Jika ada spasi kata BARU DAN buffer belum penuh
                    elsif word_space_done = '1' and line_buffer_ptr < H_CHARS then
                        -- Simpan spasi ke LINE BUFFER (bukan BRAM)
                        line_buffer(line_buffer_ptr) <= user_sel_internal & (31 downto 0 => '0') & x"20";
                        line_buffer_ptr <= line_buffer_ptr + 1;
                    
                    -- JIKA ENTER DITEKAN
                    elsif enter_done = '1' then
                        -- Pindah state ke SUBMITTING
                        state <= STATE_SUBMITTING;
                        submit_counter <= 0; -- Mulai submit dari awal buffer
                    end if;
                
                -- === STATE: MENGIRIM BUFFER KE BRAM UTAMA ===
                when STATE_SUBMITTING =>
                    
                    -- Cek apakah masih ada data di buffer untuk disubmit
                    if submit_counter < line_buffer_ptr then
                        -- Aktifkan penulisan BRAM
                        internal_mem_w_en <= '1';
                        -- Tentukan alamat BRAM (sesuai pointer baris/kolom)
                        internal_mem_w_addr <= std_logic_vector(to_unsigned((ptr_row * H_CHARS) + ptr_col, ADDR_WIDTH));
                        -- Ambil data dari line_buffer
                        internal_mem_w_data <= line_buffer(submit_counter);
                        
                        -- Pindahkan pointer untuk siklus berikutnya
                        submit_counter <= submit_counter + 1;
                        
                        -- Pindahkan pointer kolom BRAM
                        if ptr_col = H_CHARS-1 then
                            ptr_col <= 0; -- Pindah ke kolom 0
                            if ptr_row = V_CHARS-1 then
                                ptr_row <= 0; -- Pindah ke baris 0 (wrap)
                            else
                                ptr_row <= ptr_row + 1; -- Pindah ke baris selanjutnya
                            end if;
                        else
                            ptr_col <= ptr_col + 1; -- Pindah ke kolom selanjutnya
                        end if;
                        
                    else
                        -- Submit selesai (semua isi buffer sudah dikirim)
                        state <= STATE_BUFFERING; -- Kembali ke mode mengetik
                        line_buffer_ptr <= 0;     -- Kosongkan buffer baris
                        
                        -- Pindahkan kursor BRAM ke awal baris baru
                        ptr_col <= 0;
                        if ptr_row = V_CHARS-1 then
                            ptr_row <= 0; -- Pindah ke baris 0 (wrap)
                        else
                            ptr_row <= ptr_row + 1; -- Pindah ke baris selanjutnya
                        end if;
                    end if;
            
            end case;
        end if;
    end process;

    -- Tugaskan sinyal internal ke port output (Mendaftarkan output, baik untuk timing)
    mem_w_en <= internal_mem_w_en;
    mem_w_addr <= internal_mem_w_addr;
    mem_w_data <= internal_mem_w_data;
    
    mode_sel <= mode_state;
    user_sel <= user_sel_internal;

end Behavioral;