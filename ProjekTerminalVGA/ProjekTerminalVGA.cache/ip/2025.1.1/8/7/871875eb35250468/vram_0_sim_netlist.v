// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
// Date        : Thu Nov  6 13:23:58 2025
// Host        : Raiz11 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ vram_0_sim_netlist.v
// Design      : vram_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "vram_0,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_11 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 28416)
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
