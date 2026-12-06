# FPGA Morse Chat – Basys3 (SISDIGLAN)

Proyek akhir Sistem Digital Lanjut pada board **Digilent Basys3 (Artix-7 XC7A35T)**, ditulis dalam **VHDL** dengan **Vivado**.

Ide utama: sistem *chat* berbasis **kode Morse**. Input dari **keyboard PS/2** diterjemahkan ke/dari Morse, lalu teks ditampilkan di **monitor VGA**. Versi final juga menyimpan riwayat teks ke **SPI Flash** onboard.

## Struktur repo

```
projects/
├── 1-tes-komponen/          Percobaan awal per komponen
│   ├── NYOBA_KEYBOARD/        Keyboard PS/2 -> 7-segment
│   ├── NyobaMonitor/          Terminal teks VGA (driver PS/2, font ROM)
│   └── ProjekTerminalVGA/     Terminal teks VGA + keyboard (versi lengkap)
├── 2-morse-chat-iterasi/    Iterasi pengembangan Morse chat
│   ├── Nyoba1/                Versi pertama (chat controller, parser Morse)
│   ├── ProjekFix/             v2: tambah ascii_to_morse_rom, font8x16.mem
│   ├── ProyekFix1/            Tambah input line BRAM + controller
│   ├── ProyekFix2/            Desain modular + testbench (6 file *_tb.vhd)
│   ├── ProyekFix3/            Tambah chat line BRAM
│   ├── ProyekFixBismillah/    Versi dengan font .coe dan morse_logic
│   └── ProjekBismillahJadi/   Versi ringkas (Top_Morse_System)
├── 3-final/
│   └── RevisiProyekFinalBismillah/   VERSI FINAL
└── _setup/
    └── SET ULANG BASYS3/      Proyek kosong untuk setup/reset board
bitstreams/                  File .bit/.bin hasil build siap program
```

## Versi final (`projects/3-final/RevisiProyekFinalBismillah`)

Top module: `Top_Level_System`. Modul utama:

| Modul | Fungsi |
|---|---|
| `PS2_Controller` | Menerima scan code keyboard PS/2 |
| `Input_Decoder` | Mengubah tombol menjadi simbol Morse |
| `Morse_Translator` | Morse -> karakter ASCII |
| `Main_Control_FSM` | Mengatur mode, kursor, simpan/muat |
| `Text_Buffer_RAM` | Buffer teks (saat ini & riwayat) |
| `SPI_Flash_Driver` | Simpan/muat riwayat di QSPI Flash |
| `Clock_Divider`, `VGA_Controller`, `UI_Pixel_Generator`, `Font_Rom` | Keluaran VGA 640x480 |

Pin dan constraint: `Basys3_Master.xdc` di folder `constrs_1`.

## Cara memakai

1. Buka file `.xpr` di proyek yang diinginkan memakai Vivado.
2. Jalankan Synthesis -> Implementation -> Generate Bitstream.
3. Hubungkan Basys3, lalu program lewat Hardware Manager.

Atau langsung program board dengan file siap pakai di `bitstreams/` (versi final: `final_Top_Level_System.bit`).

## Catatan

- File hasil build Vivado (`*.runs`, `*.cache`, `*.sim`, `*.hw`, log) tidak disimpan di repo (lihat `.gitignore`) dan dibuat ulang otomatis saat build.
- Folder di `2-morse-chat-iterasi` adalah riwayat iterasi; versi yang dipakai adalah `3-final`.
- Deskripsi tiap iterasi disusun dari nama file dan modul; mohon koreksi bila ada yang kurang tepat.
