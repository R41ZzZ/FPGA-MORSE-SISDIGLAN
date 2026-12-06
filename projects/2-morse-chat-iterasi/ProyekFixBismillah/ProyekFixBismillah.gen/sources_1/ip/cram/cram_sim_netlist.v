// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
// Date        : Tue Nov 18 08:16:07 2025
// Host        : Raiz11 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/ProjekAkhir/ProyekFixBismillah/ProyekFixBismillah.gen/sources_1/ip/cram/cram_sim_netlist.v
// Design      : cram
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "cram,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1.1" *) 
(* NotValidForBitStream *)
module cram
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
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [2:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_mode = "slave BRAM_PORTB" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [11:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [2:0]doutb;

  wire [11:0]addra;
  wire [11:0]addrb;
  wire clka;
  wire clkb;
  wire [2:0]dina;
  wire [2:0]doutb;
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
  wire [2:0]NLW_U0_douta_UNCONNECTED;
  wire [11:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [11:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [2:0]NLW_U0_s_axi_rdata_UNCONNECTED;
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
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     2.2422 mW" *) 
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
  (* C_INIT_FILE = "cram.mem" *) 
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
  (* C_READ_WIDTH_A = "3" *) 
  (* C_READ_WIDTH_B = "3" *) 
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
  (* C_WRITE_WIDTH_A = "3" *) 
  (* C_WRITE_WIDTH_B = "3" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  cram_blk_mem_gen_v8_4_11 U0
       (.addra(addra),
        .addrb(addrb),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0}),
        .douta(NLW_U0_douta_UNCONNECTED[2:0]),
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
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[2:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0}),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19232)
`pragma protect data_block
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
747O8vn2O3dS3yjMcor+ByuaO47wQEs=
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
