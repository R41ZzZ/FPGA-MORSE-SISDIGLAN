// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
// Date        : Mon Nov 17 22:57:17 2025
// Host        : Raiz11 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/ProjekAkhir/ProyekFixBismillah/ProyekFixBismillah.gen/sources_1/ip/font_rom/font_rom_sim_netlist.v
// Design      : font_rom
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "font_rom,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1.1" *) 
(* NotValidForBitStream *)
module font_rom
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
  font_rom_blk_mem_gen_v8_4_11 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 17952)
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
