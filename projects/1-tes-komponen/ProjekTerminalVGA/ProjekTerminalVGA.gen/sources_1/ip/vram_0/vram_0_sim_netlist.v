// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
// Date        : Thu Nov  6 13:23:58 2025
// Host        : Raiz11 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/ProjekAkhir/ProjekTerminalVGA/ProjekTerminalVGA.gen/sources_1/ip/vram_0/vram_0_sim_netlist.v
// Design      : vram_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "vram_0,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1.1" *) 
(* NotValidForBitStream *)
module vram_0
   (clka,
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    enb,
    web,
    addrb,
    dinb,
    doutb);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [11:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [7:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [7:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_mode = "slave BRAM_PORTB" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [0:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [11:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [7:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [7:0]doutb;

  wire [11:0]addra;
  wire [11:0]addrb;
  wire clka;
  wire clkb;
  wire [7:0]dina;
  wire [7:0]dinb;
  wire [7:0]douta;
  wire [7:0]doutb;
  wire ena;
  wire enb;
  wire [0:0]wea;
  wire [0:0]web;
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     5.071399 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "1" *) 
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
  (* C_INIT_FILE = "vram_0.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "2" *) 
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
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "8" *) 
  (* C_WRITE_WIDTH_B = "8" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  vram_0_blk_mem_gen_v8_4_11 U0
       (.addra(addra),
        .addrb(addrb),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb(dinb),
        .douta(douta),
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
        .web(web));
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 28320)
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
