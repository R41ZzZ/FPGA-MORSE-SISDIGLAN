// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
// Date        : Tue Nov 18 08:08:28 2025
// Host        : Raiz11 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/ProjekAkhir/ProyekFixBismillah/ProyekFixBismillah.gen/sources_1/ip/vram/vram_sim_netlist.v
// Design      : vram
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "vram,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1.1" *) 
(* NotValidForBitStream *)
module vram
   (clka,
    ena,
    wea,
    addra,
    dina,
    clkb,
    enb,
    addrb,
    doutb);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [11:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [7:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_mode = "slave BRAM_PORTB" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [11:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [7:0]doutb;

  wire [11:0]addra;
  wire [11:0]addrb;
  wire clka;
  wire clkb;
  wire [7:0]dina;
  wire [7:0]doutb;
  wire ena;
  wire enb;
  wire [0:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [7:0]NLW_U0_douta_UNCONNECTED;
  wire [11:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [11:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "12" *) 
  (* C_ADDRB_WIDTH = "12" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "1" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     4.53475 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "1" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "vram.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "1" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "4096" *) 
  (* C_READ_DEPTH_B = "4096" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "8" *) 
  (* C_READ_WIDTH_B = "8" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "4096" *) 
  (* C_WRITE_DEPTH_B = "4096" *) 
  (* C_WRITE_MODE_A = "NO_CHANGE" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "8" *) 
  (* C_WRITE_WIDTH_B = "8" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  vram_blk_mem_gen_v8_4_11 U0
       (.addra(addra),
        .addrb(addrb),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(NLW_U0_douta_UNCONNECTED[7:0]),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[11:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[11:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[7:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.1.1"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
NwZnWI3gZF1kwzoPk5N/zSUNIN4UB+oyL0+gEeBKft2OOFX+Sszsq5tDmZyLRAiX0pDD3S8eEvlp
K2b6QwpggsIJKDyyzJr4i4J6pX2GnCxIdkrC5kVTsQ616ZRVrTCtP3LVvZ8vGhWjT4I/UNGHYxBO
lQlrbr5bXkdR1gkZWKU=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
CPmb8XVUwRxLlKvcg7r2ieCZgJhguyT11tFpX1imt8/HrVLIYTo6sxIXB9MwSNipTR9/7UAiYcxl
ltzD3JUt/2RSekZPTpYzxcSsikswkNjnk1GMCVXITpAgB2UJ+ZA+gv3hirWnGjFu3WXSBeLndojj
yR6pzzPhk6FoW3rrt2GIeMaRxniiSFxiSwOZDsBQluc0GDMLCwmNt7oDbjXuncQo7v0rX+ct95rk
AzsDM2ZFMu4/+osU2wj/OqZmbDMhtOPZjqWiYYwOVV6rBg3Ig79KdBUe6t+tGc9zWN+DkNfxQ3X7
dQeiqP6LIuZcbq1fyp7e3U1zz7rl+Tm3B5ncUQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
cTh7HxfJJ4BnxIdVnzH4PqxkoxXhKy8okp1mpAXWN/6seDkLDV40a9cQICHsAAxDHRP+Hwedjpun
eVLp+1mmblhet32H51RnSJ6GHwKMEEamXyaWurtojd04G2NoJdRehMh/eplA88mz0a56rXeVIp8j
RPPjYgdvOSTGVPCEw6k=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
NGySsj6ELfiUQZ6ZPi4s8XM9Kl6PdmqpLgzc2BaNPxoSlrT1py0OAYwnB+oJ14yVnYao3NXq8GWu
stEn2E0XSW1ZGpbVfSlnVTj7+wH2V1f8dpdNzYVJbK9FsNRbrFEkwQOlDjPwNYTdBjry4rDYXuNn
8yTYjR7mqiICOSAeTaOrpcpXP6+JntKUpDwyfGvmknTMNU8E22PO1fhErQWscjXtHtFKeXJVdlsn
9rtnWXu973YLfKX32pNlBPCuEQ+MbgfjAHEgqRgeNpVGIrzdwSxxO5PIzXojl0wnIwJI28ONkNYX
hWuoNRB8CyxJz8h2tWAi6w1gC8excsIJ2LiGYw==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ILUcPkx6cxMp+wJPgQzB6ClzAcouKLEn3NbTVnNEfd3MJWWewg22aGXdGrMgugIrkGShZYuX2FU0
bN64fhSPVxZtXL3A+hLlCu5dTWDIqQUErZbVH6/ACMn4v6/tup7Dgq8c10KBz2gX3gmyOB227Vng
1eb8NFSyA8guKP3Df0OI6LKdZjcmO2HLiIaqxBcZsEtkD2Tg8fwjJTui/ksZJvBKZPbfH1tyokV1
CLyD8bWx0PscjkUzCwvjY7D/BJi4BFUoAW53FLY2sLO1g+NOKstSLCW+wvfH5TIQJ4oVs6yqkcJT
ky9w7Mxxg7X5ib/kkDB9/Zde6WmsVBTN5IZAZQ==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
b+YVBoL/5TOgOKgk/wvx1o0aNP0XAIGrM4hMgAt6ZLOwEM86pf16km6DLYzKV1vjnCmVCzrkNDtv
hB0rmWOgPpsO+Hur9lQ2aGRXvBtFm2TLxo+Ut9uM9Yfn+0yqmRzoySX29hCqZq3ImAjJtoP+9AmT
823NErn1JrNE0PnbFBl1lXGM49QIeuQGMbEjEitY3q8zyVJ0GVfoPxQ2D2iIqHNIUCNPmp9sFYoz
8gtMlfikFQEpwmpf/Nng+odmzKD48idEYCuDPrGLQ8+JWhZ0oF20dSnyj6cN3MjOpqCCAoXN4t3y
1ujfSPjfiaaJjddjl6rJOXrprITxOo/P4qpmDg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
YZBp076vvI1yIsPQWmhfc/togFZVNg20lMhnJvSEATkbtihIKIqAVpfzGzKH7/2alpnldBAoLdg6
dX46Y1lJ3VJg9g2dujWOPcs4h0nELFHvFjnbZXLZ9tUfUhxFHB60cFlxBaEhQUT4VbsjfePxLK1i
W9K16/VY00AfzJjwKqROJpiWsMOnQpTA9Qu//k+L7tMPuS+lB7tw1TO0pU6anDbMK33MjD9m39DF
WSkIcBHdwikm38leBk9uV2ppSyPsldGxuxyoWJtOWDN5+V8WvfJDzSDoso3b0+OppfhN2g/zSj46
WUZ3dR4s1+3Ir9AlQTNiT7C2xaz5xLyWbXxb9Q==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
q0yWIDkszJ/kO2I1D2fhRfhgwycJIED16E2X+mWM2moxsypS4K13ywFRakl6H+hmJsv8o4e8gUrQ
fN5XHzBGa8X6Fctav1BS8UK3CxzbvIR4QcFTJFvbbDcCcu8CU87zkBBT0xQfFar0qlATpnlvL8eC
9cq3+LTIAgqzL6jqQvMgWnaeLHW8DXFA6QsaCLNao90IDGCpzklcxGJzA1k7n+RLqddF0bBBLpJX
RhL91fm94IZrBml31Kdb3VsUfb1d31PFLzLgZMM0ghlP+z/Mt7DOHmKXudl50kH+4th/l5/h1fZo
UNXvUxhfLs25Y60dEYblz3Ex8+UEodIlNRIiQvWWNmxOwi7Epq9uLhmMVdG+jCDHu8Hq4HvdiV2V
jojdeCXLO6puusj7urMQcEW1TBqGuWOkoT5dZMsUcAm48g9mQg5D1qJSqafEq8ADhT11Xvwsr17C
D2Q7UKSqIuoELadmowVwaG5qnSw+porrxTIuqUWo0YQzVpIlZXlkLh7a

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
MgSUQ7UZvm0Npl0zSYUzaeW9YPmGy8NMMWC91Q0E2ehcCPG2KFihVAe1aHliBD3oFbQs8j+rp/kS
vXj6YZLfWrJCb5O/RwEJZrXrKGzjKIXpATgho9uiNmMlIHDhpUBcPqZQHzGtvG3qLxJ4GtQkiW5f
UfwtPKCW2sSUqk2fRkwOdaFr8MAn+Kcf+FTHt3P/dpfc7zk8uLrvYT6jFu/BCpaXEICHf5a4CQCS
HGaH5qmksZFqlLFMtWoScNqkr61mrBOlSGZeKRYzWkl8bIlBbZu3/2ncmEaZyI8vLOZmSLlbZYKx
+mq66JVE6/X/OjFo0jIeymJYDVPeLNN4iDdY3A==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
iTGRe4JLXJyMgF3QDiFNCfDfTsHFqW1g+WVfW8O3QxUV8SNiGAoA2MQZeqfkKgiIMTk8ri9a7m+e
qC9vMguDSrUddsu2vQn+mOEW2UVwrGzyeHe7s8eUEoNX2DmG3MfPOvvqKVHtWhKpHqUP0d7Ev2SW
XHW9iXEpDev5QlFJU/tT6UtXTxQ+Pw42BWZ4f+CimVhTR0bSwa/ZCVPNdb9aeJ7lFRZ870VYE1PZ
IF+q0V3Q2DeSRl+6iin/wJDK2fiyw8nlaqfxO/qwun87/SQyKhmC13CWc59fLpIpu40zGEzOOVG2
DhoL0wVvqHhBfrzE2tuapfR6W0vOUKo9F/K7HA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
XASZj8SzCx3aBU9LjV5xRmFsk1v58duzUOia93xHPgxhG8qT+xGpzBenuszqFEBmZV4yh4d+o82W
RhRsQ2qSqj1xef+LB+At4Qru975bjzwYD6veM7/g0YgwPf9WficQf8bYo/l3IC6nx/+2nSXxCDZS
iBZQ8LzRrNZfYVwHpSUu33TkD6Fp1eyUSdGUiTXft58cVrfUWjq6eWNETAS40+rb4HAhiG8LJTZZ
OaiiEtZOObghA49etE6VF2l9JTF4+RyN+A3P3fkZ1bKsV4S2CPSdvYXhfJeT+Snen/OGJEr5Vbef
eBfmY/vQSbomaBluAzh9p7m0JkIU0gWrEVv9xg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 27280)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
