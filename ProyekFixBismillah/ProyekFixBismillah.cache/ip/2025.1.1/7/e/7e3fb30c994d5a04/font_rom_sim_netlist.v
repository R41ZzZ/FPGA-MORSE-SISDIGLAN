// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
// Date        : Mon Nov 17 22:57:17 2025
// Host        : Raiz11 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ font_rom_sim_netlist.v
// Design      : font_rom
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "font_rom,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clka,
    ena,
    addra,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [10:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [7:0]douta;

  wire [10:0]addra;
  wire clka;
  wire [7:0]douta;
  wire ena;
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
  wire [7:0]NLW_U0_doutb_UNCONNECTED;
  wire [10:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [10:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "11" *) 
  (* C_ADDRB_WIDTH = "11" *) 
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     1.2196 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "1" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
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
  (* C_INIT_FILE = "font_rom.mem" *) 
  (* C_INIT_FILE_NAME = "font_rom.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "3" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "2048" *) 
  (* C_READ_DEPTH_B = "2048" *) 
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
  (* C_WRITE_DEPTH_A = "2048" *) 
  (* C_WRITE_DEPTH_B = "2048" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "8" *) 
  (* C_WRITE_WIDTH_B = "8" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_11 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[7:0]),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[10:0]),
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
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[10:0]),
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
        .wea(1'b0),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 18032)
`pragma protect data_block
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
RtYm0YSTnEL716KiNDuQsrqz4+0=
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
