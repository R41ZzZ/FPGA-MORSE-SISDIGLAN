// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
// Date        : Tue Nov 18 08:08:27 2025
// Host        : Raiz11 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ vram_sim_netlist.v
// Design      : vram
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "vram,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_11 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 27408)
`pragma protect data_block
U3YmR7uoBn+9OfqhmJDWm95G+J3EZmb044c57bpLMBTS7BgmKhrW2bheHYuZsnHtxFa/geDZN6Nu
P2KyY0XjBroj8E3c2QJMbDxE5LKt1zrOKYj5v7b4/M90gqcJP5EroPUWCrQjXM+cI4UIUgOU6k3k
NZqSVZveifJzxWVD6/n5DiiKt1onazk7YfEu3MilHS4vPk0WYa/pmh0nfubdujy98RqTx4L3lsRj
kB3h0wUeFFax3/zCsL7x5z3aoJBuj7uiSh72cYMv51E85o1PQ0DxL8NNdXUuC/iiVtEICS8S9Kg5
f3IbCQvlEz4tql+nVH01TfSff1BOSAn85cyVeMYjSX+rGtE0jPckaHEWSX92Mfe12NLs9t/ytu08
QnYiZ3mCvgMhY/DwMGsz7kOmjp1mU4BybRO3/4O39armg/yqKzrnSMBoGtS6AD9l9gIECzYzbW30
XMn0dqrRArWBJquOCXSpk2soQF2/TkelX1X+28KnOswNkOnpJywMNzuso1v5HG6HMLairpG4zB8W
N6b39xRm1MHUA5cKKwu6RCArES/S3S4mdoymmdwDzFgkdDYPVvfQTZ2CvOIRBMjtxvflYmV8Xrb5
KV4/4Xla7K7l+OARxZNZvYTtBiBlTL5b+YbQViJDQIGNIWRjWkdMcdcTXI3rXl4BQSgTlNDeJwzy
rZWBwApCc55eWWp8XE+QGj9yvTlbWot+7w+wVBA1h8mw4P9lQel8LO1Wj3WFzSG/Bfi90+7L0ceu
hVm7EuTulpYI1SGmIg3XRfi2MctNqQ3fjAHir4zhbdcILPUJpdqBRjSRW01JX7S5YNc2K77v7i8P
YPlCsQVLUL0+wlb0KtLbrMB/vGZ02toOjxJA8hM8IyL3wSYNYU5grfiRLeS8kJ2kab6DPbspAgcf
fcmP+Mhoe9LHQNj3xsoOzHbSPkJmdoVWRFzRtdjhj+TZK00IFw6f5sF5/8TfK6/wZW6KTpt3qpcB
Pua5yIj8Zj4T1jwCIokiFfljLy2rEwLRo5RXGiePxRaeFj+GYfc8x1dcy1KRS+Y1vqWkonUws40r
xaWWYSE+cxBoRktuQWe/UX88q/5Br57EgEaupcgfRAbDt8nQlwEVV5Ni++MLkSAI1UX8iER+q6FT
KkkyggQbdh/yfrP/HzqgIcVQ8Youzi2+egwnIAnFyGLf75vYWs5zQazA4agTOk6VxbLIF1mw6sTD
/pROLK18AqwqHHARB2p6n9aiPOKYUC2k9Y3HKjEVooAY1+PXRp+EkdNLkZEuGCpy0cY6zQeGkRV/
9g8efY/qQX9dTKIpN1eyq4P9SaNTp8Pb+HzPhY8IS+HR8IpM87dkIUXFiJGJjgsvJfqavYqZs8Pl
Q2QBihh201s4pDNQqa+ZbhBrlO4a5E/KnfA0zG91W1qkoZ4PrNtqQHejsenEL+4+vpDLHRnzcGZ2
zXDvh1SeAE/G+rC8eBf65/RF1KgFxW65raLE43Mxn1DrXvM8tkm1WC2TrYX+sGh7j1vYc3mzss+E
I88sORwAJiVIH+dxnjAt10unk2XwF4mOv5qNDoo0zA5QFOMsZc6Sq4hxLOLHW4B7lrQisEeHNEsY
XADljQGJSb3RR3MJH9zOxFYHrfL2PgHmJUQszvjaZNtj7j9FYH64FqS2NJXWitGQ5EVfbuTqMCsn
sLdXHSXSMqA4SnYeVvP7GK/rosBWRl0V3H2jzC4EftQn5G9NvdktBXlCq1sRKBN4nIttB559E2Vq
VrMwx24dtaG60K4WJwFK5AvED1GdK3Q1CSrcE0yBNaSA0dGeb57pTuHCzwffVYHYkWc+EjSPiOFj
dL9ETNekyvD1nVlKePhScKAyGMd4mrTHZ/EMFKQpFpsjapulWOHiTMDeHWJz6MhU4ONWomPySWGZ
aesgopkpoxNANDsEFRSt9/LSTB+oNLWr1ZcCLgRDpHkZaOV6TC1MLTnuH66GkE8PcezomTlpbd3c
BLM9jJR5AzW/4WoaQ/s/TIgNyUeUr9zsTPbCsLQ6cmQEDkODJgbDAXJxs6ZUSCIhzHiwnWZjGSaF
qntvCUWOS5pAo6pCzpSpB2OERxD4k+YGLDhVxwma51BmTEvloTHbDRUp4ss0N882oI4cDxwwmCkC
fYgDzt0orH5JYYLKW5samjYCYQfnnMaUMytq0rR2Q5Vkm4PRvEUz/GhQchRrZ5CyYzhJYmFopw9H
VfuEiwBINKJ2Yk1+D3FZ7M+W2H3TNmSBWoYcULuAc4S2LMUrhH09SQcc+MciZRMs1tZSxTMSO10c
e0VU5IKbiQcxrj3DYnCzLSv3DS518yuRcn6F3doChji46nnAASY0Qxf+hxJKN5ke5gSUEDzXI/q2
3c+Pxsm+W7eauYSa3YmocdCtZ6qkqGUBnQrAl0Ap6r2KU+3AIGPZmmdP1HQy3pDw2pSnXC7q7zlx
RL/MJjundHUSJ26fvuZepNxRXP7zbLuuKa86nIKrAEdrz0v6CBiiT/hcGVG7wAR8ppX7VfJ0c2E0
y2oCHU8Yzxha1ZK4NMkWzIlSZwMIuHYTJ1r1WV4rqa8pDitiId9SK1s+wgf77Db+8fcM+mUuYHfm
xTPQC1pLPYNt97xkDH95cVFsIBBGIeee+35S5lps+AQWq1avFyHWHxWxIxOQ1X+vmsQ+RUEDnE/b
J0IcjWiaQhk6ohpdSbNQY1q+Eq/OFkHGudmm8zl5/Bgcy9x9yaIN6ZY4to7AnnxpB1yXI/sphulO
aFMiJYxEJaWwaOTGzkC+jHSXvFPuYZRRWegZ2FqyA1RDQLRkxQlN+64ZFSBkLeXWn9/rw5V1McuW
8kR73eY8OMqAhGUySwgZNW3OA+NDRr/Q+AoGh2V8y0YmOSP78g9t7SBSNBzcyXoka/fW5U6tnigB
pxPkNjGVApQP6j5SeDg6vgmirPJoLiw+XKSJE4Kv0rOM6T4pMjS/+nfVwO8xzxaczeA/GgFCRo49
sOEQt7Sx/X2xTwyeWhSEbuj56+mA9jQGg8y3v/C5jdOnaNYGyNdRQgX80+X9QguF7VjMs0LDeb4u
hQHJQ2gGRLyJr74RYaW1E6BFDbfhBTysJo+LaAQx1BgChceEyJeXaOgmakfzHmLuUPRgYjU5ZkKz
BKTdSfIXyjs0KWScC1EVIKMJFqDhknpr5FVpC49q6kvdU0L17wLk6AFtN74WZnmwNuqtotflfF0u
PXoKxba4Y63SQMPcBev+HNGYml4xQiViGipQgr20toYmFWqyktaCvmEfoLoJdDTpix9e8S1gRFQG
cd6etTTRnWjTFUM3tQ40QXa+NLy3XII94VdZ6gF69/FEc14qBMfAFskudSIBdEMzLBAUEKKKPbRl
yyBtmDIhcbL1z2v0ncV+kwZ5gdfI1/PMMGCmXZVZTPHyk6+rNkQd9uKHxRYOXWEYhtr8p8qDfAax
HoQ18Zi7vmAbePDd9DqfRIET2mf4mlTxeyVVa4KrCbLkGJfC7yG7ndJeg2crjDqr3tjsxHLE1Y+W
lxmq8GKHXO27WYr00NQFZnnn4cvylgmM6bopHrByFP/gE2MT9PfPZunlEgykg+QVKkt8/L1NOE7l
V5Whk/0T2DCHvu59+DjmgyAgJ1vcINwC0WBeOsFvQ/HwKDTVvoeRj74ypeNyaq4/G8INkkYcPyWf
fbH4Oaf4BAEILQ5g3mRAVxOYkBmD33lKQTdz/QXB5GCEKfWkXn4nBsOMnUpRglCIZ7rl2LhiI0E/
+26H7S6XstP/lZA5a3AILSTd1HHDfXn/UXgZjNGh6nyqYw2vgwE9dpQ3/TF9myFxsWDuXPt0Yv66
31dAt0KIjdc/fuivqYkhewxf4e3Y8WYHXit+DSWnJ76r0LHFOWa7OC2LGlFetCdX4t/oYC+1JuHs
IqmQnAu98m9kCHzjrwfc9wIUiu/ab6FK2kDZI2Ei63zEM1RTmBJYbmAG75ym1o68SJJR937Qy+8u
iQsbFlowqU0JF3o8kR00MrEu1O1S/M+Ht5cBAEjg6vwqsWY0+0V29tMK3TFinaI7MYjIhTmiQc6w
GcKmx1COU6g06H+HltaDW9gvVrgWSooBfYuo9LLfrEYIJ9WMfFPvcg1bumVyYULhdbG6YyY2kz+Q
dl9odeRDjmq5fdsp724mI4cga2PyPO9Z8T95lyPizY1ZLTbIJXStaazviNk4F5eE46y2pnAq/IoQ
doWzg7i7tFccgAvJtyHARFBXwnx8R7VrBvDDO0zDJFs4U3/JhNtpyRBJyPNExRQIXJjkmHGXSsmD
kXMk71vFVEOdzgNAL+AIRtB5HOE9e9o/CMjJMggbS6rKcPKX+ODY6bJaThDE0iq87fmyyxpZyg/z
K2SZizgUxEHCnmcZZaOpXCC/t3Wq1dU+3Y+fVbG+1tfXmfhhQrMFlsnKskwwJyotLTxrACqfvSos
UHpxDH+f/znWqa4MscRinoyncO2K3miH+Ozev2pSK6L11Jp+BGlr+kooBkNRHKgSMvFsTmQHRqdZ
l9fIdFSdoCN1GUw6OH4Ecbwp1ODtbYgwkTfOlfiMHmom8YYfa/95mFauz51rwbu57L+IlK76KMxY
8d6sD+Y3nyZjwZmD6ax2kZarZYfFHBf4U6iIUGmsxDlk06jRsxOeb+Smc1R4isQkG5nH535Xp2RR
OgrBDDmI9nn/h4f7BghRCi/ZEIH9Y4UUtRAhbyxNoQlAlVT0UHQyv3qJE37CW7LwAaQG/+EqKlAH
7ZjVoLBeRbaiB/zLC5za27GkE2nSyJvPeEkG9LLubf+mnyaOT+JcqAtuRvLkK05X73DxLxAj1U9t
9TWGZiu2uqVoyThreF/dJv4WO0qgKCy4Q1o649w4OBM4SFtmqz23LssbXUdUqIFy/QmqeHwTocGD
4ZkoyDI+deHMl0uawvJt6H+wKqoT3U0LacqxhvI89UcKNTiT3yeCWTnKQAvpMS7yom6HbPCbordn
OEg/OdPZCmLAQuVvgRGrQB2+UK5f3YcxwgVmKrU5q5kXvJn1Pufo95hvoVPu6bYyriJGEqo5dXFp
6X9vtpvYc0QKIxX7CUOAftWmjq6rUXvNDfCPBFsCL6ky/+LDFaMVy/g31Hu6C0F72Xzsh5fmm3B4
p4mV4tqnPwyqkahswdrm/vUb1seVD2oMYapmVSVR/l1xC7MFBJMzllZqzv08LwmDDEBveTxcPDew
zB4rYOPC1/QrGmAjGcxQX3WnUKoiZdu83gBKzhvLKUzsDWe1FiuHoWY4jBLk60Z6TAmFisz/PPGC
d6uUDOmB+iDNEaXpuJygIDfPZj+V8yqXY6mshIhsLOaJPATepMfAHBJePix/XWiA7Vgae1Jxsx1Z
CxTLmiT50x1uz7cxIdVCSCWDOGFfkgGE6ifkDVzt0IL8RSZPTXmHN4ZZbysT5kqc864tn/8hf5Ak
cofxj9lX5ijgA2LpNNTsXw+BNdIFi6vDb3Fw3qyi8hECO1/vSIqMw1P3JzdQD+3WCYx2dn70L/Fb
Gc9dvNjFht13XdtnizryzqTQwuHJ49Z+fqhhbeFAhCHxurqZQ3HAL3o03nI5SxM6reOXjGU/6j0W
z94CwONBMGEkPGukkkKcy09M7MPqVMxS7nCwUnzJV7qbFIuC+drh5yDZYFFNuiiVWmuafN9wBsSF
mZO52ZSBm6jC+tYfF42upReIBU/O6FbAg6rnGYD6YewJHLX77aF5v/j51qzRjP/ZauXVF2ilAeFq
ws097uVZ9T1sQIQDLItkIfYEZ0sAxz1/irTsvCYxS0yAN6t65Jc3/tPlzRcPIsG1zN4MO1CkAuKx
+dTGQz6b10pTvXlIRn5dxCj+BXQC/XQv2Mxs0SzYeZxRQa4jcdwrO1NXrrmYcfwnM3dvUKmJolo7
MJw7uyH6l3mZgdC+HOZfWNF/Bk8QNzJ0YL/NyfPjwP9DuVexZcQVTLKu3fA2WIv2q+z60FfKgc6d
FLHGdH05oQ+CrmwbQXSXRDE082gBu0y4dZN9nW8bLuA/9tQDee1nTGTX8GO/YaSudBUKBXVQhXkf
ueoK/O7Au1Ag7+eTo3A/4Z2VbC9m2fj9L50E0RlYNJnP2MsL8+1vm0VVzbwIuCKytnXX6Qh48jxn
wwxt/0lNYgT1RQIIVQBzZinnMXX2E1ML7Azs1Vkdklmq/PKAC4nPAIJu9Mmz1U2SiL1QLxABN2fq
pSx4/2CdfCQSYzqlt9WynBULKRRvrdJyRvEBEU21tcTxgy0yPVCoHSe6yLhCA2yxE32oijq+s9pE
2Pq+vZIAMlfKNcP70v6ND9YmNT6DXxZnXp2FS7KvRAGwRASdT+cWBn9oSDGLs1GQ5khQJAxbHslw
1FDOcpy8jtvR54UFT1Y7ZplHeMd37drcJ870pOugL4/UU2RwQ/dASPs5o70J4QVvS4u/6NVMCA4f
v9EyHF9j7TCPMjaCOVFmgyKAnq6SWd5NH2/ZoXGzlBI5ew1HeJVKzLzpkmAmyjbp3m3dN9eLF2lZ
XLZCTETP02l5FQTN2jYiFy5Uuk92cPahRGPRDj4GkG3Ez+A9chZkabHsAIOpyTyf0/80SnpKTBi8
1N2jCs/IOmOHXWp7lj6gPH8HTyLZWaoNGvVeAHLyNqqeH4zFIGoEojBFcA6oYw4g4A+LRmAdifSU
IvRIWB8XchS3vRAQyKfKqefoWlOgrLZHQ9FK6B3Qgj02xfXZhHzJTOqF7L1N0MLdlg7vdtFzS7wO
9DuP+w3Vxx6jcKA5YPTXAsilaIlw1u2ltKfVgn3uxweZgi0VlA8dD0BpZkkfIW8zMjoLENsKm+iB
qrE6zD6iIu8MXVTVaH7zqE3Kn6nVSP+xCirTXJxDxiidb7g7RND+jO5RsGtJRokt3xdBBteGNzyb
QvlaYBKK2F79ey1dqtirbvwM0liV4ZqfJs+VAMNHlROPh5II51WlTuipvgAzZ8+peg0YXs9u1K4O
g+1/VUv33bps0YAud0hWQoJ0yAlQiBDBXEDDfrMrJkG6eDf6L6h6Gy/w8jorW+5aObxc5mvUSRz+
InIpRPbhIozVfNMsa4iLK93wcS9+dtGuSjpnw36Q7yfyoLz4EELp3xDGiyqUmc+rqw3T6F9/vbaf
Z+nIsC8MfJ7ihPm1yPsdxd2IzgKYJaa3Q2CgbrgQJvadC7C1vUwxO0vAO/6OP9g1oKTCvYA4U4xO
Y1lyn0A7I5xV8moWAPtAU9ACcIxfue98l+d2B4Zy8oclFmSYCHgeP1dyC1YCiIu6zBYWhRb6jRSt
HsyaPpaapGkb28z4y+w58chDlB2lLnXisKpD/4V+gAoEukcJxmJKWbOoE15kaextwKsdnzr7Qkg/
r3ub3nuKnj+hV4vHBcU9djAwxdvC8FRx6/KYdls6e7Yw4G1UVEiiBK1SKWoyIF65hhckVfDp22WE
lv7NFzKE7uKoVzQVoSxjTW7nRUM6K3m7q1iJjXNr1AN0ewOvApQV9uQB9IFoLEvd8v5STYDcb8ZY
+G/5IbRpbfNAXNdBzSyOF+Xvnfw8/NRCJswtzSTiNBFVmXXC57HC6hw3gi6mAU+U7yonIiRJl6Pn
O6x2i9m5g5McN1J+XTNjElhNLHuk7Qk6SjHsC5csRObca06hfWQstPyXg35y8bNlKmcqoaOWR8PN
HJ0McsdvJQHdino5L/0tycX2teZCj0tuICOou6DavMs4tffYXenplBkmz6UnsHMOp+RFYjiBxWjW
NGkQDOprjqpQ1sxfU93S7vYH2OpUAul7O3LgTG3sDNCjaL5tsbT2M5AUSPiMcKfl6jz4zYeoj5a+
Ds51oyrisY7KTESQpflL07VbLLi0zmAJ4w8txgi1egL+ftC1ZjfJ+3JVXPazpMu8bkwPzfByFk5u
2a7eNbINm6odGC/hTKavFfuTbni8d8kWi6cMTB8TcDmW5NPkLZCKq69IVGNp2wGC88lYax6BnBzs
XIltH0T6e8+KrBLdfcfvctcmtxnuo6bCsH08tWOuTFn0t8BOaYI9qoC/1W+WLtx8QsM2G9Ftk9jg
nQHbPVnc1MHWsmJy5nfd6x46xzOU6c9Ek655CS9AJBbrUxHPSHtrxP+k3SOiZVGdJHeowI0jVmAk
AIHV6OTyy7GTXyvUwwy5om8tLLkyTkQaRuHSD95079+KSvJ+FN78pZhZUOYr6pzUiwQNR5071jVt
6FomoxMeHvf9vTNY8he3rQqkfINMJ3+lR1NgZACuIJvmwjRYtDSlXEzjVhPdcxhxJEDgAGXNRQFZ
gXobWevDuMPDCkTlIMbSnB1wdft+9/LDt7Pe/Vp9f2KrA1ulTV7HFiNSXEXv9tWX5/OoaJcGwo+j
q79ZcXkTji1hPKuyn9rW0Ya07DKTuKFgE7I7nevVSFbzH7i1pVdzenhtGuNKGRzzBpg44hvejbBJ
45yftU7AUCaKjMQRniGf15EyDbcR8E9OsHnabTcO7Lk9zgD9y9kQLG5tX2ip+b69jw9ufs3OINjt
kLwyhXbhghG294bFkQAS0ZEF2ba3BTncC/lOXYQO7qcW/5jUg367bo9O8goijODrZiVV1oyNfOej
0TNxfjLSgcf2J6o/xmWMUYNxpmzw1NSPY+XhStaacomwoB2e4aCSV32Ths4GSc9VBrxzp3DmQmPC
imuqrghMPmTKXiL84kVIjrK889p4+I8KOrEkBcGp5l+OuEmh88Me93RG6nKeBOQsG2vnRQffNMKM
504+ze9WdATzNW/IgC8WZNbxdjO2rnkfIU2wtlsjiA72eZfX1zn9FWUYhoyf/6kBWdB+yxAKqkJc
CWmVJP7C+ZC7GzG7E4I24mP2k+YWxtNr2rWfXcX81FUl94afnyykhhDPr/QMReeG2CiTvWAw325Y
npxreqkW84zgtlmoStDfS/cRhzO6RR8NwnU9ZV046nNBVrZDfjWCBKpBDSG1u1WFxmMlKmnx3stP
JeuxYBjlDYYSnLgxhbnRjypE+ORt6/VeR1OoJDniuxnOgNl8rNSAn8gCya0PNAn9gQHRmeG/ThEk
LahBn71d3Vv7LpfymK+r9WfwH4qAsF0wtbLX2jDYGqwfqHQFMsqRvtivQ6bL6sjbU9b/Un1gVscW
Jl20ChJyyRqqoUKn1UhouO95cWbmoN3Duf/3FKzGvdDKn+84o8lW4IFZaE3bE7qeWf82BQXsVC8h
RgJUYQIVIqYPl/8yBkFq4MeWH7PjbQbzxm7+QWFs6EvT5kZ98gtsBMUviIXmwiQS2lE0Zv8eqS+g
7RI6dnwXySJidBk26XFMh8S5fSHsyPEGbBn/WixlQAg97vb11mlcD2EwctVfayg1ysfUkuCCTl5t
w821HQ33v6SICUWo8SK0Q0YhMiZ2bK+qbwRao1AGfYi/tbyPN3wiGy+v+yCtPHNX+zlcpG+LErrp
mU8Jl1dSao1nPzwpeHujAJM8pyKYYn23SDwrsAZXPU1TLF7fSLVNXrnHKRm8lnmwUCTpd605jFA3
3/IaFAKPesJDsg8+Q2HG87jcTwXJsY3bEjBVzzZpRyYGLtfSS9Pxc/MrJSz3LXpd8tHXTcLF/Rd8
xpmDLMRj7l9RBlDC78mTINFFImfBIeMpoWpgsmGwb7wtnLFMsXeMR9y92XwU2DhKF2EOb208CHMJ
bn9eZGEYXZSIFTOibL/Vgrg2H7u1ETbjS6D5FoumR5y6v5lEFprjlcyLZvD6TD+b72U9bBYbsZrK
tbMCjQFKcgYV8z/j+M8mbF/mklC1I1U5Sx0+Rn/n4wmz3e9aMKOK+JTVu/yuFegakhXGGId66Mgy
R7QMFJe1cBAgKgG6mAHESny2OuiSGuMzh9lJ43DxOAKZTENo64ul946pmHBLpiwwW/6m60E3Wiat
xaEffcdF0L4RH14nilAvK78BvQSfDYkROSQ51cOC5QRnO85zcMHOFkIg6BC3gnSj8eDBSn4z7Tj4
oAPcMw/tTbReO8fWF2Ys5GHAx+H7iX5FP6z2U0snETlvQcaP0QRIdJKbTiChNCusp4ZJo5iOZHV2
HZfjRqTQOIHwe7ozaGMIigfDL7Qv/oeVYY0eI18beR0AYPIHJXE4dtmHvgUELzwgySYGx1gCsdpZ
OWJ//tYWI3/4zdmBv519rnD+CM3gC4da3GbCUpaCkOo5ngQcCew70ljxCG/NXaA9jUWMjgdbKYPU
GQ34a8H0SSm0mGpvLZhGHeCOhKZ7y9/63HX9HiJXqRFbaSx2XVQUqCi3E8Sn0PTj9vRjMlWA+sZl
e2oiQEs2CmDEd+M//uh9kpnPybpsyx8z5MNxkZYaGM2XyfraN5CxWFIqYE9Zqdx6KxG6DITqVdAE
hURO6VyECZAQespJPoGTRr5cwbhWY5JqlAVsNqsutqlVSMP3CUcpycGbvfhkYhUPVwvgAKkEKyiQ
PNOvmc9AmUn0m93+u3SwDBHIxA4AUlW5LP/Y+9L3g0kOFjV7ZywL0NzKX4iBTN3yqFslgSELdrY/
XVtAubINHv1J7SdcZhqPaiJmIXH4xrdPidHPnlurSEUaNylbquctNsEpflaPOLaZ8B0Z4zhQ/gA0
LG/5FgZ5E/NchaZlGkgINmY2HGu/FEwzo5WP9pq7QNaTXPgOKD/wTvO5YK+KxOYZCv+r0KbHmyjJ
hjdH+CvjHabCziIYDC0BzxfYDmsjw+7rVX12ArSbuKL+yZTnFC5qTmfPMsFKGP3vfNzMe3uqZtlM
y5UgRBfcZ5IaMMiVGHGgFsL2X7ZI5dVH84FpdSZlVlmh+zuRzUzpZ1GiHt1KtYBjRfTq6FhiAlfI
Ks7SqOoKrBRv2mUqFjeREhlgExxdPwhHuj7mpyHomE1Kn2CuAFgSlobtJy+LfDKy9KAnUN/YAT4u
NK2Ibr8LqtILg1mVfkydVM5s6BGr4wuOR9UtH8KM2izdISVyRDf6CBTPQi2nDUtCB1aLMODFSOkx
EDDqnkI4h7X2QGLHHagvdsDVgyOpCDa+NJ6OLGNPYymT0e1F5xSr/6tmdAPOQzW7UY9mzufmHXuS
HzhuKhep01WFp+OH8AyoRgI3mzQrg4IqhspiY/JkmXSbIVz2pyvxw4oHHv9r5VnDYF/U63qmWhBH
O5MOMpRgckCgqKgT2bf8i14qI9mX71rdR4Ikpl/I0eq+xtiQXUJ7wfE3Q4TitENDAtDvPu5XstBz
sWhw/H0aEfolQVrNP14YfeBdxoWFmq7eoulyhpZJFiZMPBW+5bFVOQ1lEvvTSMnfFSHQOT2KYJsk
PA2RXlEtz7S0yCSHpEyAkh7hrkzJtN3e/5OkSZPXhu8bTFoVfnWz0LnnZ859K+nEu9eC2y8ZBbBs
fcu7lg2jaV77f7lE+apFmML07y0AEiIenTo9PPGXt5nWQu3KZGTKOsE5BksM2dBGnffdtWeoYTFl
IZmjCL7nKONBVcfpM3M35VMB5UpdGn29rXSgSo6jY8swvL7cd8OkV10ThjK1AslY4R8XIbih8n7/
EhWvCBhT/k17pj0z1woTYThEotwzW8H9BcGK5XmTlIOHyGN3RrZYCPTXdhqUk75NJLtLrfZeqINp
AVAs0WcfF38iMJ1gmr3JwSn3wjkNjll/Stw9SNSrgOGsSHuvJF/Jk3uZX7BCZrlE7UTAvp+Nug5r
s6AJUmh7bJCHRryiADT+rtKOftlJM8EZWSAbOAa5d4D4VGYstgRDB+3JHUShdfx15aHliV6AZ4fq
87twrauKZu74Hwe1R2Zd8F5pUg62w+3AsjQvjQIspgCr7FW7laTOqrjeJGDerzl+NXOrrFBct5qP
h5uIyTYX1PrJ6K1eAmRgniXe2hjqv3KwhHGYUcC2KXxOfjEy4mN4G/lXybWchZX0IPDhzRXLMmiJ
aJMcPkWTbwgNvVL53fqz883t2yE6HlbryOfQQC94MXWTHdV1PihD8kfODTyilVKd0ZpDAcj/hS3X
5W6Ls2gsceKaljp4vDEWn4F0nEM3fDhsen0mrHeQ/sjLwE4eoLMU1KnjnZ9sNuWmj8qd3rT2gupN
CamGr3VNqSixEILBGdEsZRdI6F6NInmAjVBfhe8HRXoBf0j70rG9D31D+/LmaVTkdj1aNbqKrpda
ZqiRQYsPII+LOw8ohD6q3d5QwOpgLfF/eqIirfOfDAuQS1rgN675Gk0tiL88ZlP5ZofsNmByZ7La
YKKL0Lcz9t/GENXO/hRFq81xyJx9vOiybS6IpSs7FCnEGmiVOiBCTH5PauH71cMq72scnsFeG6PQ
cbPrNLFQC9htxwgES177n+ZQHZfbU0SqBXKEZnk2xo9OoFUTPH4Z6waobl7ZDmu+Hh+IfSwc5Q/v
Lpkjo24dQa1FgaexhgJyuQZ7/2iWqqAb0wKvjbNSC1hq8mFhR2qapgBN21QrMSUrSl2XYE+Q/yTC
T14xV3gfYUjPRWNLs3Ts/KpodvNqhnnoOTILKlaW/YXZzqzeEx3a46gD91c5JC1EQhG4pP/MOj8Q
gHdJO7Rdk3Xg9JClkKIHTrfjNviqRJTq8/ERHVYmfI3KRdXb/EJhTov9yGFKgWI09htbHP7WkBnU
Px2a40d+utY3xua1V7J8RV2V5fGBL80S7B6M9eqc0kTCFNmjL2vnfGBBt+ETZ4fXIE9TXcb2aSpe
5QWZcKCzzicdEKy8nW5CRqRqMg1g6jGOhcrtyWKF0FWZq68YI3gXDYsc8LaTF+c7ExNkoaSgjexj
Ski83x4GkwXt5pdBXoDrUDZFU32C6ya2TxNXDBjBYvfv9hTBX7hP2LRX11UgvssfMzfPX4w1wIN/
QA3+ZuaDA9phzunUU4R/QbQT5Smb0rvjvbISR2NGdblDsUIZRpxZ3aN1+mL12tVxVMsckwoxr73O
dMHA0iKj4N5VUUCsf/LTcapjxIlJMkNX7WyxB9lcAbyual2DYn4bFBKBvX2raJAuJHePGiEEOKu1
39G9i0DI+xA3injnf4iUPU7Bijwl+aU7y4u/86VLLqYOXp3i1TC1htUAJFOu5uZdXjqXVqKH6L/k
pB/QsWUv2wtAX0++emRlepNToEOqLxZLvWM7LBIagYkj/8oM0oC6bx5FyNSZhamGm2pPUsnsLhSW
/kKSOQyJbTH6ZD66UHiq6l/ZwVX7OkHxrEubAw3MFfVYHh9KSE8G1Im/0MJV9e/wK4ZToLz4doWI
bx3sSRc0Je/nSKH3i5jmU2n+DizGGlkk4/Ak3rEHjR6IYHKGI2jbdpdqPbzKq98ItlLY4BC6gkyE
b0CP8/zTrVC72RaZlxMmzjOV7s8iXPKb5MjfHHAkwkTWeE4rQYYFDwWthdNj2Zus61Rf/EmSNB3G
i4lSfdGTO9GWERU0ORR4nNBysneT3dPHubLFwPoKiTgEF56wHJ3XglL7X3tFpshLAzk//VJ7rND6
RPKrJ2JJ5OdW4Lz2B1nlxm/4jpFtVcStmhSAatR9822x70HGXNKs2NgxMYhjr/5yXT66z5WJgLVV
CU1h0fH69dAvNg00+ezSF8z0x+SynVI0lJv8tavwtddclWVik5DcrylYbljN3jpIj7UvBmSJGc9l
ChRtUmbB5uiHj2bAxsP92vJl1Rwzi2BDrtHFHsklWb2Xjqjbmc4w8iA72NM9T7vDz02ql3sAC/mD
hq218T4YOr6/4FO4yaSgcX8fxptMDk5H0oQ/djC/ht4yfCcrlbblvaTWBbQKEETFKO4onB6o8iTb
osYDSU3VzdTx9J5gBpvxod+OpkrCpc/qKqewJJ1uUVhr5jcf8/ri0jAWRN9W4zb4n0aYLVL9Bqap
h1Pf2UO8empCR+DekWpChAGx0TqcuQTkby5yzg92UxvqdDxotV8xoCv+TCV1evL4XIzkD9i8IlNO
aQB90rwmkXV7BjyForQicGEln3hvu7Jr6FvRSZDfPKafSlySqc1aQAbtyBAf9xDOiowtZR2f9AgA
kAlJSJ37D5tkqLs6pwTvD4NXqhmgHiRuIVvLugRZqeCjp0dH0GA5fwp7IWdH04YlaYZGjLUOLCaY
e0PwHs7/mOSDYD+ME8Ucq69+avcyaPn5o1Ruk6qBzl6OnczV6z+DbMhbx028WSdjKsoCJs5ntqaI
+tLR7i2jOQMjI8oePlEw8KruAdqdiQ7yCJwPowgDoFFCBLJoR5pNO6Css1e2M1N9DvOSIzZHEsep
13ZJEWEdAXmOlvzWVKnyiDMkEM44R9f9JAnCvLdIawpY/CNAJFnpdL7PqlLX/eTlP6QOZJSyNWqX
m2Wbxa0cK29/S5JbCCrnk1wckAi5zMom+UD6B2CJJfkopljTfruJ3OH92WxQMPWuhUMmXPix/14Z
P55PhK6s/zrYCIyssFSfQ5eB5k62yZEXT2cL1veYqX94rsrIzRS/H6d/0Oy9c+xnaxhAlS3Q5Bn9
52K4I+jaJuuCfHlmm/P74czplh3xSEU7YslRfYUVktOwBDhbWbkT5oD1K+1GKjG4k4zGbqcAe5T3
zt0G7XfTuXNfSV742SuL2NWVSjA/DFuNwVq/yWnkH+UEieVAWn2aCIl5d3YDZLq8qrHGMEU5M+Yx
gNpD94thijtuZ+n/Je/4342eKJXolZlDG89e9ByjCsxzu3/4iKW1E/4Lt5XM8/lkr9bHMT31tOVb
vekQMeZOEsJjlNTjG6xeS4Xr7xfr0W5kvcr33JQiDbJZ6Etko3w9Mbnar+4K7C18ydLzNq/60z5o
LKZhnrUzUnrt13Gb3eFvOJlk0QMaV1bFoCL3syrJX0x+cXIOSm+2CTW5rkKonwYyKRZpkiHit9zU
yVqj0Yg5zVV0DIPrwvurmXgB9D0nh67/WfTxaN6bO9DCIQIg6YbJwVz9F9kqWeoTzeWrHSr/1jRJ
5sys5uOLvPgviWy28/8VYhkzVmJMptbukkMZlSYUMSAKAhfEsQK9DhebN4g9YGGlvDbiABnuS06A
lmSQroBxIoCHrwoqxmWxU6oQGBzR9GtbfhkVdPshpRsDoBdRtzna8/pC7162sNvPIAtusGyn8Kt/
Ani6ggByBF1tmRncc3XWBJ2CKGaSXjlSx6GAIDIyxtvLooW4rHA/MvhdeYLL8MfoF2/HxF7IOikb
+GWCltFA8Q2TIIgO8xnmgHsGjww1ZeW1VYQWo8+Ri3StpXc9McJD+Hyx0SpGYJS0p9Pd3RZQ4/Pz
0EnX+B9/CqsiOXGCO+767XLOc+k6B0+NrZySUEZIU+zr0CA8X61vBitaUP6GZBGSFou03llsnEet
s48B/7wSbb8XsyG6fLvP6+tMeABG0TnAPYttECcJTa006iaBGWvyUmC53ZyQsqKUGwUfKpdd9Uhy
BQXj/FyA8U/9M1FVbV+boJCC1PMwJ65RVG2iYXCCEWMSU+ZXF6QbMv/q0YOcrfVtQHAapG+KIPjH
XrhQLjfKoqSwnKiwsiHSYVjpVIrwql9Yu2S7f9+59eikcRPStv2Z1iQYpsk4yfNZj6vQctNZ8RVS
2F172Fc9R5VQWj80nXJUsjpSx9EuNS4WBmtTUOpvOh8fty7nLafwBGZcmkRv2dXonpAZKsn3a1ob
S6LW1GBMnNvYL6+0eafeC0SM4szjLNrDRrgTqnW0sUz9Jl6SSefj2uxTYALo4MbA/Gfrh4DxdOia
0KSlBfu0w/YCJvloPg7hhi+NYP3qWXhqOG23eOTPsIKhPOkHqDkHXo2pZTIDMUIiraK9JJY1zib6
zwm8F81KpPsxn2LrVqVmY7x/crNiTjZDjQJhRoXNlU/Jxes9tQc19f/D4KQksiqH9ZvTxrEDpWBT
LxpFnVIRAQc6LQtGB/iCvzDZsXFBJlP9x+OAzYeJuf+QlHe4ADXS/8hkEj/MPT3LRqpgM+hUMBoP
2R9q+iHRgX82XeKOdoXRJu0SoaTJKS3zZ7780lesvD35T5EULCBNuge9EIA/Dz2YwNB9wMgMgsPI
gsKotEKc6L6d+7bmNfFe7IAWdiF5hqSR2C7JuEFHQbV9Mgi1zTbqkoatarQFS+Hbu4S3xGoam+8O
/vK2VDK6/7Y3ghOPdCHaPapX+2Ovbe2052x5OSgF7Lueijm4b5YHJTd8qC0ZqCg1uouELHih6DAX
f25zninjeqNfSK271mlW7XN8XJXYlVI+pAB4fkkCcCcy/+TqTj5jgPAMOmvsaqTb6rxcivVuIgRR
HzmYnedpXvivBtXQl8VY6QNzFX/44ddptuUvLaTN7TVrj9gL1Plp72jRcTFGyD2T/+Q7nSi6TkiU
cLCojUScCxOTqGDIs8hcm2ftfmrqrmqJDGOuIbUDS4Xmj1hZW+Ax8ro6Nt80TahyXzGnSsA6LAHq
Px0pa+hxaW/6iCc0NZiV1qqS9mWK54+D/sr8KzUggm2RHHv86mpsTqhedXFOrMKI+14Hq+KFTDDN
nNUeYL6EKq/v+uvoriDAjhmjXpwaiY9IYvgerAFAKnxjL/U4pysW/fDjWvyqkIiM560O3EzTFv2S
CYhYLYS2qwPy1OKZOfqN/1Tg+0vsCHd9sF+OPdFM2pY0vkz+wTvUXyw1EbJQWnJ2gfUlMGvkKlU3
g/dxm7LHZuDS77ChcmUXflGYZ9x9rK7yyjmBta5sra1x90ejHBpVcdvuhf9IOMuEAe+lB280IBLB
78b+6AjcWdX9lX7PGFByFctT7UDrMzcJBypMrtKnhq0Gm4ORqF0r5K+pWdBQ9Wi8r8SM+TVAIwu0
c7UVnzmofh5khTIAeVgZm4JRFI+KBMa1Eu6651zHrHnqsJT6B3GAERMkOdoICe4P7M5gu5lG3R9G
M0vyPEdoUQGgSQQoStOYDP9axZh6wpjnU2AufML03olQCr7PMFCLFPleiaj6Yl30I62XQVlZda5w
SUTJ8evDgPFlcHbqR4O9gExxq5PDZpgM3hSKlxqTmQ+iOjR/65pIQ3pLCTVkZ3pgu3PGeK4tMPFT
mgKMZGesyVy13Vpcu4M/qrB57xIQJPYf0fdPVk5quWP9pk2ooi2zFPrpyz1yd4TLWNFWaG8JIQNC
4dgP1Wl+kJz27Q8LUChIjTtRRcep7/rbFOHm2qiOmhGs+YUWZ5dFXLQB4LiHhukhoqkE7k/Phqeh
Grna98AH+/2jFeRin7H7EqyQVsZZP47xcxN8OyF+zY1IoSMYkZAkYBIpxWm8ywOMwUJyr4KqNFxE
PHkj36i7glDuv0AvjGtxCkjKSUKyI3VBUVPc7KPqJUkixjF/6LZTClQkn8VP0+8szUvkcsAHWoMu
JExfTQPvQsal6oKhQj1q6gHBA+RLSnpzcmsKzJip3wDEpjrMVISng34LLTLhlRBvuPXDCUvtrMYk
UQijclCeVsPwuX6tQ4daNG0mmOQf64N4BT8Js5pvSi0NrmcoujEd3k+kppFL7aaCT7bE0tlDDd0j
An9It5D3AT4wCGl7cuapr8m9oVomdAXddBq712qVhMMewyeaUjVZHdDDp7bdID++IcYehjWRFyiP
bQOB+LvFdtmVoIRu/pSk1Fg44OJGZpx3jNCgesdvz4NwiB2fWritVDVFx6w7sUktybDiiJyn7FR4
8TSKRInAxJFz01bKZlObqMhWOtFWKKzPqpE+lNoPPnUCj422m+RifjDXIixGPtXfJj72KZia1Z/T
MQ3NMGUuZH3bnE10xvns7m259xiTKyo20AafbbKx1A34Xt+x1wfAglrBp73v81nrloj3YkZNaZOy
4f6H7vb26Q9GGFABaoulrkkTqGWN7uutfsWyz7nCu3UxdPg1QAFJz6pZSJ1vuv4YjdSSC5Ly6Iis
0NnONGuvShj4V6sDqx7egVXHzbyTZCvZDsx45d/J33uxhpnqTeY2GqBD+LW/TouagQFyd1+6MFHR
qXDMPZ99XbeTMPtxY3QqZcm3pGCLeLxPhGhjcbm4VJcO3aBVLKky6H83ofnIFbeGFiDlkee9vIMf
aESiF6Du+aYW9V6PzjMOuXhUMgPxZFwSzq0L72a5NSKBc86y3SXIco6OCB8lvZflNlSa32kFLKSS
NaRuUWF4jhGM0lCxf5ZnJJchEZZVEweJCdpPM6fI/JOg/s1upMjJTAM3/AdCqtPGFvb8weoi8Hf6
STFBLIiGDbmzIVtC5oH15LLOPQeup0EhBWKjFch5qiuMd5FX6YTpwyXq/B3yD3hTMcZStWAWIwKx
AOlnLFKiOb/Ubd9B3mHRha4zqpvvOxmutYeawNeLKLTTdihyr5eNh0F9BQkQ6t5kp5Bu6FveJY8f
q1gjMX42PWLJB3dtBzDN++TJOp2ZUQhC5ijgO6a3WPZV8ZVbRtx9f5PkwobeeqqxAsTVUmOcNFhH
L5ZIzFdoBxnvoztElrryyQAMOovWkDiEke/3DvH4sMK+V5IFABpkIK5Xs1vgDA70UN3XN5I0yl9X
+jVhOQjNWXuxzUPPlc16FHwquclBAWqpNIfnRRw3bMZTraWczN98PwidoPshvXxBytZ7G/U9DYR1
9HW6esN3AwcqkeznziM0m2BNQVG72Qr5eC4nDLU/qO+D+dUchG2x9X5eOgjoQjgQfmxC8YT92Kq6
rg2LXn5V7kpiBhZ7OIkDB2xMN0iAJsxAGJW/rGDKT/f5X5Os468XNz1bn3VjSaRxzsqfgPlWLk4h
H/Qj6SNpHX/6ree3BRq3UUR2NjQUudttlUFzKHyjkMOVZau46giKQYRTXd4JTofeqH37CYcYY6rU
Uj/q2/lyhe6Hw4ukL4R3s1V8d1EdrDfr7nfsR+8o7X7nZR2S+52UwlmgtlOLVuNk+eTG9syH56hW
Qin+2HEqMsRhuikw8gO3i5YI85VRoWnbfisgg0OmD96FX/ri6a7d5VFvhVmsfjubYLkCNB9tE63L
qQsx1O5l6xNCwlbgObkQqtpq0Szmx1GpyMz9SURo8DMUWdd0kn7v0JRwPtQF4rZipzIdFdoCOLDf
HtQTvDE+If3JAzqXFcaVZJkT5AmhvgSRxkU7wgtLTIo8yPzbg6WwLwbm8mYK8tNHkyYh3Kxvn2Kv
sRKUKA9gHweK5ijcrjMJ3/EKfVtMKOpm4AB4d5dFij5SqKeX8Inab78wiV5DUOp3oLa+k1JGJGoE
oH8eR/0skpEeAcIcPXYqXIHkJWXbb+tf+++iuS9eqQHywQSwRdAkoqnNE6E2KU2ue9N2OzQnKkgH
HWTH1RZ/iEwCezPthQs7L6NlEx9+9pWzlHIUITUd54Jom+ep+LRk3rAbJ2193I6T/ORHC5zRWZNY
oNgXeZH/JeTIjl6F5ldBTUYdm6gRTDbFQfvnuh8LACcpRaCy5VOtrtLQlC9ArvG90G68JypupBSl
GmjzNzPfU4YPTFTNmucdaXJodxeI01Ihe2V8Ka03Oy7G4GFMBTjTnVaH4YKD5p8zDzEFh/lThBCV
/wwi5ns8OkJNXDBmTWjrdPFd5yO8bS9B+/hwdJ/gpKJQfFTAg6+CzaP/IN5nDFKF7sF7aGt7uvKQ
c5/mGM+FXkg8eRK/r1uuhe3B0JBV9ReoY5znKX8Cb83FSjZh4XEICDiMvdBjRESIBaEIbCUDwmY+
sVsrTNAHtxxQlbVMx+iqLkzzT+tQPy44tY2hic7femeOgtcZFR0Fr1ATmO7tBmgx20AmVxOYhg4G
ezMOYk3zaGHJpIrCab5mO66GbFo39il9/du+1usay6sVkog/S5O2Y2ylv+nYVtEsyBySILiU2DAU
KGgFnLmsL6i975Mvwr9rIT8pC0QZFj4IDSrNbYt39hH9gn8LZqzhBPyinr9MojYgB+l0cFhX49m/
oerudjCRkAxWMAQHLsCmhjHBMGk4ubJYYjbO0qFjNtfZl5M50O1le/Amiyxf6IBbkI1xE2tCaIto
CP2w/UpZXUfZOWCgFsFb+KYWUQ0avPRhrKo1HvNuRKQDO44rkhZgnVK7xxy5uMDSRan8vOdmOtlN
rSsAhQ4hTtzQIZMTHLSpjdY2mEzuTc4zvt16nXpIzFdyyQRCyrDNxN37s32KZ6ZCdiwrO2gZEX7S
5RAjotm4lp2dHuyiYYyHzx0j+6djxlp8JX4SHhECgbcuLTeRnDoEpAY80lfVeER7TOCXdTFgKX2N
Ep0rnrYWYJ9mA0+yJlGCAP9OyLGAfm+4IhmA0o408znIR28N2ynTZ73BkJPeFcKVo9J7k+17bnyq
LANkRknU52c6lu0P60KDFnmyz5FG2psD7Yl3hyupfNnLWEFtHoVVLD83hacs9BMURNgFaXgJ08d/
4kQUa3d8cqOTSiYijITj/9EEI+tqADueXAnqy036aQ/7Qr8zqtMc0ODyBZ9Q5Qoj+ot6RCo9hUZD
j2Riqu8p+aEZqbdXSJInMFtMUG8+kW9Ua7t4tC/xIN0HAvsq1LHOEB772Rwp6qRR8scUKNirsJGV
mAYIEAomszSOPCfRnXcOMe+rVB4/a/c6+wgCBxZcCFonAzshHpoykJj7jDAXay7y+T3hNe/QtNF/
Oi+43SIl9MN/+KdRCFUzAXxC7ZW3vFRS8tyqYUTp9d8t4Unkh/aGA4e8Y7l57O7wWyXpl/B3u6+6
v6YbgUfs3OHcIQJsOTc06iNkduscMM86QstDjdZAWtZ9MSUoAGgv1OmsAhoMiRPyTtojJoWAED3c
b8VdAbmvwUlcKOSmr2OLNjtv24g0o5s+2bpzTfjk066P2xigsxIEHJappAdUSuKsTxplwGoq1E/r
Lu9tX1EHPy3+nfjl4D0a+w45MLD427d4SqsGq2sSFFXrsKws2s77mrq+32V7VHqniUzQ8+K1fdr7
AHa5ac+AY5i7QAny7z3iaD6o8O3ry3DD9YnUN/CfNSDDZyb4wdamn8Mkt9gJHqgFXYc9bR33oPTt
D4Vhce5cfo+HOnJBYdJRwLtp6R41XEvcL+g8Zq8Ts4/+ij0P58ia92+7E/H7SgzxDDpR8IaVtDZR
hSBaubBQrHe13tP155RVl4mbVPNBmymKm1bCJLIvsYMI2ToclTRukItjx9/xDNGSgdbbCS3Q+7c2
psXpD66VW3ynQxAH6enBrYiHr7k0qiWpt7hUVN5gcnDx8ZY6aD+9sn00qij+SjDNzdGXj65sJFJH
cH0mqxbDqGZwSTM42QD1WG4EigEYjAi1sOzxUXjzRPdWkTVancVxFf971ypwoKVW9AWhId4xcwe3
TBhheDbJtUCUS4YjW0YRqftElcgEgZ8vUyafojqBfgVxKeXXL9HZJ7WT83DqBQk/mzxk1ieI9JXJ
UF5glf8LQ4HuvbXjAlZNhjP9lB93fLz12s7JPMp9XjP9+tUSLoZkGL5Na7EhXfC2vFEcFzZQ9HmL
O7HDmYA/7wTHEWjHlbmbARYIPyW7WVF52Om3EfRsUi2Sn7pjo014BLG2gAhenc8fhyKuKhmYrRWp
Y7sTjY9VWzhgCLf0tw/gTiy+ZQMb9CUR3rk6V2Rw2s4Ym0CfJ7IgyqLwwjb4/QzJNNvckqGzJGqb
gk30HJQEjupyVm/m5G4chr6RPT5JNL6q0+xOuBqNJYxNe3gvnGZoywp65gfQUaDJkczPNXxSqU3Q
0CJoWHOtYHfFKxafvH+fWegdVZQaWw3h+hflspJrc383aB4diNTveMUIgB/xhmFhqfSXTTLUbdFS
fZaKlahd0wjIYrJ8X3TezgTuGzpt7dQuu5CgY1gsN/C8XGUB3E2pnyf9Ly4UllWK2z83a/i6LBDJ
HliMP7IpjEuv6otHNkaAhu1ew9XXhP654Sral9L0fgYlaJkFMFL8FK/swAvenuO/E4ayRPk9ip1W
HEdHPQzGsZkFuBTYKbryKh/8q3Ommkmtfcg3GpZCadEyZeL7+0hI4OJFzLi4bNYBjY0+czqT+wB+
iEG15cfg6YzUvsqe+T961Pw8BYY1PihB8vGI0Y/Zchn1MQjB7vvOCLwjkNHX8NNqB6uZaarAgXwG
MncXooUeZyAh8WNFZuRAxPDSjBVwAnr9nlEH7WARfjD60/PaIoUuGLnxDekwtfKyp93OUi9QA8H0
6B+6JjGQA8FUwSC69sBZcMEJ65VICW6VKKXwob381DWWL60L1D2IRv21X8lIOXwQS0PEWXgNQQTM
JAJ1nxusUIZu3fSOrea3dPIydtSDBQ7oL8ttRRnQj/lC5Wh1WfgYwk8hBNakVLBUukkzUFH8yD4A
FvB18RcIba2CYeuBbB3wVF/oW8nUUZMxXMu7zyYhMKxMWvVwnqSoLYux43AD1kvSMtCv5OJOxyf2
tbh4PTGQGKYC3bp5XFsUEg/Lb6c04gU/Ox9mIMOIZSFZYbdxBmVwR/aNNZy0aJo7eSaONGt/KWDq
jh9Gg/HDD8edGG/RgoKqDIGlzUgUZ14jFnRBnMMp6t526CCrFpJO2PsqSZeT+rVk7m3sk6GfIiYx
2J7/5rbyfSYASJiEZ74vJbQaSQo1V8tg964XJ9pes3URDnn1YjNHaqrxh0wx7ef1OnZct4CfBBrM
fA8hv/MMyWwTuaxuZQnoE+0pLHmKm5KCjYZNXjHl0vxR01D9ylU4KiKV3FI/zhhmz1a16Fj+DGRp
F0KhWZHyajQLEqP5as1UrWISXeXU/V45LJAwC2X72WDcUOmIWGA/F74mUhfO8Y/gpWaiZ6rjGGj0
FYYOWj18nNj/vRBmPrC+rf4ghTKizwR//iOEZJwsXcHGk6C04BY5brejZqwQbr+OY5P16VeaZIDS
y6q6QB4UIX9GrjQjPZkN4QilYjIbIZ1qi/qSiKlQYK5cqJDJMWlwKj5wSpo19bcVf2DmyLFQuRzq
6d6xVaYb2fFMJNMBIGbPMbbbeb3UhPmUjvDuo/8KhwBiaHEYPJrHflLHH2/BygQYvSrc2fDXudkY
WlZvac5g32J0P7z37CZj4Wz2F3HwtY/nd3erEx0G5+hagt8klbf25/yPgpOTtcJVinhWQjgG5/J2
ZfZDbburZtdKyembOy5l0ecDC9WZevBAldJB1/44D/RN87ZcMsRBj4smU8NScx0vonxDQ+/mV2Ou
lu2givANMwOtDbmugDKM0iL94QTUmkA9+LrAVWS/HtxM3d9XtwC1GjKG0NpI7LXE2sHDKCgOseYC
eM/x77svlcJjmDLeceOIfmmKwGohCrr90D+zkNu1XIt1YMa+i/dDLp3Ep5k1UgYeydfykpOLJYnC
LtoxMZAue8aGQjQC3rJt00+CI8AyFtrZ6BApjyvZ9eReVzQmxytM3WGuWZNiquXc+WpHKFkqBs5y
3t4kfeaQ1jP2YLlHcg/O52VwZ8Pxd/Mdrn2HBhwTN9eEIpa0o92Bh9AUlNnA9QfzsvoPaFzOlNu7
vn9FAjk/QKYImiRfECZRVvvt/hz6L0j7MTQkT+yvksl2k29Ekmhxh3WhpUFcHqohhOKI7t8HYzLL
aZ2+CNgnuiJJxbNN7IMokdK1XN7mOu6VuO1LfNO/huUhckwXW8eX9+8UDyP5QJGvq1zAmXTb09Sc
1i+luYbhl6TQhUz3XdQF+EqqqPmhOqO4sQiNrenhOdgZT3se5jLU2XtjCppiliXh3m3A2RGEibvo
Zs65uvtH3OJhh8mu+U/CaGxu/iHGxJ1XTDHtdXyTcE28qrJWllBc/Urrjl9V8Xz48P+w8vZAuvlo
15bbJ2/yhzGWIxS6c7siP7l1aVei31Ea/pNxforcp8VldMg7cJygLK976F2r6kqkoScnMwWtPIB+
NssjMA2JptJqvXJ85zwjtMdjJtmLA+zymZc0G1KzP2wNs1yg95bOWn6mvlJjq/sj2oas4YeBA+ZH
yO40p+i9y2JxbfjRDhuDGTN03yurX+pLAyfMfSpGWZ42ApYZfxCdspbsj02tTOoS+RbDZxORtei5
tHXFkEBoP9frG+DidVsFMaE6mSzIbVYhkOWC0gxlg7PMHrCHZ1z6TW8gVIkr3Ex/CcGE30aRLBLR
85ROJDbQEL73p7xTbWn1oi0a3Z6+qWhbvAiCZVTJ0kAtrq53g5XLn6J9Q1QuTXMwDF2YxileKSkO
tA+7ujqysR8gjJDL625ce3Vj02Eb5vK91VZuh8px3nSnwVMomA+gLzPSoOxiKs9ERXxHtdqceXaK
8bILspQA/q+VQXWkoR+W9iRtccCls8+XE6+bVfQeZvnLHa/vTp8WjyLqqH7Wphokbi2Pdfl3VMSM
wM3s6zN57G/C8GZaZ9TREFlpqS02ZeGqiQtDbeBWGGe3Dtqn/QUdS/DI3hdB1FXwzD9N0Pgi6LJk
Ksu71Ibnlf/7ScNVvMcaPQ14KhkcrS5CfhiRLTfj4eV4YF4DeBfJBdXlP5LrATNlAwm4MdLJXyJr
2+dTRvVeM+I+0Sq99J1RXN7X3pA4rjX/b7+knZi2B12DPNbmYZeYrzuaApvNTx7M9f2+bAWlFD0F
Ot6HXORsIshY9gUGq8E670rWUblJdGxObrt9TqeglxOQW94QQK61f9J6/LVLkppDYEBy9d82sZHw
PZhOyxb63nApQ9BJhCo1IM2HJZE3oEwUBdqfImki8vV0NCjQLp4TY3be47EqOrGBlXMqXFjwinnP
6FQmdehmZnViziNpMoia1sx4DRpCw2ruPpm9zi8LXVBomdMxWHzLE84yoJqNciIlhqCqwUI8KEe0
zCzkkQYr+jKXlNswGS9/O2tPS7FzvaX1lzKs1HxlyuulDmg6/5KxnIgjB7NLR/awqJmte3L3/AGT
NMksEwgyNPDBndEJBOi6FNJkf+x0na1ZfiAAB3x4liqugd4dRqRqQh4Lhm4D0jCt1vALCYUmg8HI
I/pOoe37QnbHE5I5NseMhEbR+dkl5jSDtQifjLzUskA5/u7526mR3jEZ1FJKeN7o28mWO5pdhDDX
1iFTUrQkHbrqMwTQ7jBJI1+CikjpeyzaDunu6ms6wlS6YQMGu5hsERXb4nrDluyx5Yvw5onKRoEE
sJYwEteGcXT4Sh/VKq3JDwXiFxcyANDw4O8ainmyNp2RGNWHQybg3fTYnjvhbiXUp49Eb/cUd8Iu
Lprjcl189UvUEt57kNeGGIvg++EHCS+QxW49dSSFK5vHy8j5LWqeWLSGorcfyG3KsL8TLMNOt/Nl
Jd1zEJfZOOEXS1Voqmoi4JgxC4J/RUpO3Lx1rtPYaTxuJKIEdQiLTxAwv5acJG6ceLxSRVuHTh7P
GeaaRU5/nQI3OwO4rMr/5tTeIT37vHjMYkHtl6dtwvfh8sB9CtegN3Zl1S/hUywRLl7H6AIKs28M
AA/eBEWAZfd113vA/RI2exe9RoG/dKlMPS8DruT/b4+4MToM7VI0rQdr361YzUNLKEmpTuOKzVgx
pcugoEmhQwfpt1G1ydltaa7tFH5Ru+ZQgJMEVQJUR2Clt0re51VupG0x9gOyFR8dB6hjwuhxXmpZ
W7VHf1OL6rkfrA92vN7mGZYxxnXUR7q/AIj0X0NZARVNL2IXG/yHtYjjWU9Abt5UYi0TVICjQm1P
yuevM2EWwzsRyjm3JV+xzxs8AcR9Skzw+YFkb79QmwuXJD6lBlj7z8n0O4ZVUrvX+gCB7SEUgD6L
HBb4oaEt5YJo6E+OhnKCeoe6y8MFe6ZHOgJkccgPnlp/oy+h7OjdACE0WSjHdV9ZoIDKAOs70VvO
SL7DEuU/AYXtbW3e4PlfCWDUY008XrYDxIoVzLelmlMRQCblmI5j7KLcA06e9k9kQtnXms3ftgkq
WxLFPeBlT4c4osPr0fjRF9plQc/KYNhPyE9VQ4pQ7/paOTiT5fTYoHhWHSN5VZG5TgFk3n8VTNO2
OjAlPQnhAZIAclZj2fcZuU3s9nTWvUQD/qD4OwwKsrBdeO6o4ab68+3/wkhfQFenfz/TrRvhYHJF
+KU4A0W35yJGGcLBQD2zXJHdkSnTez9q4tmgeOBW73OWZRCwE4IH6R/g08+4/yhHeVG7CKSeU+ho
S1IFXvdddMPbLctxy+jO80/QUdc2l+YVzmkanw8Afxxh/kUZ9vynSe9KTBZGgd12N56C5OHhgfc1
P6YDLF0hbAvZzD0eIeaQF70Gsg2e5zE9MxMOVtvYy4Ygtf4V9+ETDXslPpzY0WtXRVgI0B6scaQN
6SRliSKu4fWIZMT///TzNKp4/XrLzdAd9UM4k7aV5x84Rie51bHXA4DEJ4X5LqPsVmeUQDiylgNT
woS+PVISXbrYGUnW7gW33QGlo6WPbZQrR490yn2RH/zMYwblOeiaM2sFPj5aQnFSGNXphumprTxh
x6WbVbzD2DgKDxBT5auJRhImIyZEL+OVVuvDBTOs6e4ZLWFymsdZYgGvJPy++/992txEYROZCdYo
RwBHXyHga2r2kED430rN6gO4/iZ4Yi0ylyGn14Y50QySQmg0zZ/biZQAfYNWAxVImcsB+kZaCSgl
gJv9qVkocJ2YlTWSDrGjgrEK8f5qcJO8dN+YYbbeldrQj0dMwqAa1NKA+zBlic9x8JtHC+B5/nKE
RTvjYVGvyhu8NOy9awzzevrc2NOHL2nEiDVVKIzZ/uxYnetXfszgDJRgBGPHJG3Jurge8Nzt5FeT
YbROFtSnKrzGQGgM+gzTApFS7/FoAWooVNEP8zgECnp5ISZjbwEDn7YkQCvMT0F4zqUhVKn6P2hK
rTMFHR4YRmx6hQCbl6EdeWa7W2Fnrb/TJ1skFxb6TbmexhUE4wKSYIfCQ6C8JN9rnWEpCasds7su
TFl+4qqcEbXu3CkY0puDeOmuk4y2LO2d7oSRWtIT75YO3JQV/ijEGTLZwarqek2Qf0MX2v+QElrU
DHm1DsL9PR420mXihZs804WUymZoyxKrdi38KICgIi6qkIB03tI81sXChaBGb8Gu3HlohBCyNeh+
p6SWW31tgV+/t1bw3KLZqlFqEvIrdKjxe110YIeLtTc+Bo5jZqW1UTLn6cWUwyiS7SEb0N8ow32L
GYUsFLIBWSnk73j+hR4SHDin2E70rfy2ck4BSdi6NiH/XCKNG2HlMrdn6495dGkGYDkNSAgLoXv1
VzSgazh9OndAmMrH17yordt+BnKNL88xquNtii90rLddFeXqW4iKGWlS/E9tfM7xovonSWFzpO6W
7Z/IedklnsQUKgfdl4TPRbHz1UHyiOi3Rb+O1YrNpfZ6xvFexW+KCBvYd1O+0o4PKsAWV8mrafnX
/PyJ4mWaMcf2tOkErCllyVwmX/eQxZdeRemCYRiVAAWoVjSa54u8W8udUiOenXjFfR4dW91Cl6SD
16+LlojvfbLnVb9OuJ6IKgcFoGUl53/sJn6PIt5HUUurakpD7btOHQFIWVoAmjp63OlDhh/p33qt
vkyFjLtEpFiowPqDp2aOEDAZiMpKgL1s571Q8GMB/HBYaTGBziCRhGa9LsJvvDUeAJI3LOZUkgTZ
8MYiA6uxk1yU8zsREk5Am/apjzBea7ftt+07Y20SNHdIMUQDZmHzg/CRHrxBTYfI4s2ipjHHoR4g
f0o3fpkyTbJMUEI4Proy+z8RPx97xKpzV3OmnohngNEcRIzHDxn6aI7tOzEJ5H4exizMG3dCpE02
byInhDgdIk9+ZGuPcDgOS/xbHwcCb2UEoN4Y6ZkgMzVz79EauL1/TfaTaHB7AFw5nooI9qwYLMvS
EKX78rK1kWUvXRjcfYYcinH/LwINPJ+z7EzgzQUbabYtdgE6Or3IgphGihpbhs6qCP0enWEs0Q2J
Pp4nYqguoEIbE4hBErf2jjWQZXq6+JjZYDJq/WHsHidgaLmNhPMz2cPSDNBGPfccq9GawYpigwDa
c65EGcVH1e3dUkquKisr10gFWA7M3ouUr5Nb3ZsHToVrjJ2U6BOFobA712351Xa7YusKCx5AiZ5n
2CorsmXlUOMUsdvzrIj16sRVSLZIhvSaZG7wgi9k+Jtbw+0C2PdpKDhsVKXdx4qLg4jgNydxOyDD
Dw3eYkMpPpuMke33wAvI3jtsBxHf+dmV+rL6ZTSRZ8NZkBvsPyV/dcBFWjd/18iE29wuZejDf/2n
4izuIcCun1Thoms0XVrTYu0O1UZC7K2004mHo6Q69xyGlpQC3THzBoyl8FE08KATOoGQzizkqbC3
dn2bej+mfpNIDTNbk5mF5CVoxPASYsFvCzSFXV/vRT7NXMtkkZ7Tf4i/qY4PoupDAxgQHSHRiGzb
4Fca2juGm5Vv+9lAN3lAMNyV/e05rFHKC873LxDQxpniEnfMn8R03p/jZXT117ysNdvgU4sFuKjU
9KKMjCcdUrjmYUL8zRnzIwOxWAHrbyAAuVzbb8t6kH4o+umLVtGaaYSVXzHMIIIIPjv6qb3yoEK1
EChb2BADraLw++U8hCsYNiJJXR1ynuEkkDcrRtrTgYAd4tjH9XUaBVW+j4U2IDF6bvVCc8ILM8XX
oX5MrfZctgvC78BCEwRUL5UkrVpUEyo44qR0QHNCfIb++nU0SE48U0zICkCXI/cixlR2T6CFSf/L
RmWPVUT1wqvSOEZIRy9HbL8Tbn9BCCwPUbZa3AhaeUC4HgSIo3tpx3bbrk3Wo/46W8gRtfH3CG8c
vgkTVmZFbcyqKG13l8kWCdJfKDt4myHMZ2Q/bmpiS8iAjblydxoAXsbONOCR/MmvWC1JriacBrr8
1pvKt5TctmO5p4V7X9t4TDn+AWe7Qi3gPG1Ja96B/coc7qA22khN/OtBld/386OcgV0+wIsTQqtm
/HVEbTcjokj2Isru4ZXZilSP0V7mazfXiAnoVTsW60/S+OF/ZV2u4/1cuL6xchz111DCyBs4OJDR
FokdfY1qmuMg2T4LjOXJIscu7o1cUpANVdUy+es63xdxhk3RPQ3i9OqnGTv+1Ktke/7je1C0ebbY
rLIxqRksFklP7cfx8nN4vQp0vOrbh3qgoOOaHfdbfYm4AA/fAPCMRb/Gk9rBLJrwm8ADsWTcW4qM
T/Nr/t3QnMFAwfdYylzQUdTWusjnv+pkkA98X1+uTL3a+mW5mRroZLyFgi7jx62oQn0TWIGKQghj
J711wzoPkjbBD1rLhlkFkNyo5GbTO5tGNOTPIApgKd03Tm0LJSnkZ04UXukoEUGx3PYvCxVijqHG
j5nUu7kgk1QpA+udWMr6pTnveG6KXUKGgBlF7ehX4LsPoyiXZ5Ip8efVGH4/lFboEcW2YjZ7miI3
fp8/A4f54G6DRv0oI8wSUcGhPq5NokDaB6pJB/072cUBY1s30fQYKJ290Ljp9J6fcdZtW6umcN6Y
kL5PIf32XyUTkIORYhUkCzNzYPsIGLcCvbkZM2C14y0QgG7EjqiiJPbmrweJEDgsZq5rs6Vm6LhX
zV/X5gu0sNiEsEpE1Ia4oG4mJ/NeU//Hyho6TDEz6aEwD53yp0OlToj0A5p6w9Fx6zWhzre8L06E
Crff3d1B38m7ZQXFx2MDUxxM2BEOSH30L3DrAjqaNhHO7+Z/ppJ8F58Kb6BiE/Q9JpLPiEQXDZZn
y74Y5uO1HHIhWQb0hGDSL0emmlZqY/3L1zY5wp2ZmwIu8X6Wf6Q2r+pqGWSdqWaWUEfkuxssT0nw
aa7CcfpXYmY6ELBpRzznTAYSnbEPqLkiFhdT01DoUGd3V9r9OzNdMnQUQ+AfnjkAgu9VFZQEk4sk
GBnt1Gma0/t8ChxDgJ5kWSH8Jb2Us68/l/C8/3CFUchsWS8JvieaeAwU0QNFCDGKtZOKL4NW5Cku
vA/31fcVCWhiETy5kUs89SWMNMWGLGlQYEBBlgcRK6OtegTLS1hnuUtBB3Afux81Bru4YU08AkhQ
JgHDHC3A6rxPvwh//CDZOGhgEYQPI6uyfL/pxwwk0dkxOGQL8iLE8cDbNMmAffJfNermDHBkw/bq
htmeSsMW8Z/qfwnEADXoghcjQVfdtjxWfn2fQM0Q+SMWTlLb8sNz2BRIz1dHOPe3VbH4lrG7tQ8O
/7H9nhpBpqftj20RvVLYS8/HT4W7+mYGlqBgrP7mzCZ4nTkR+JRU7Z5B0SSNpfsGdwveadCMn6ZY
Ayo1SWhIh3UrOBDvI4iVleHDQSUOz5iBIDJbQAmzvinAl5B2HG3djUiVyr3aMxsksQbQh06RW4c8
a/Dj6AM8xLuvzO0MgKocNON4kor3wO3J4R9zkOKdCSSUqg//BZ0NrdUQ7i6cVF9iiXGF0Qquhhvk
qq6C7xxr7x1nOcDPBvtGV+/4kRdVbfqF5I9ORFCk7yrMsrcEM9ae0DKn8gRKBbJr24QJUHjfZ0lU
GlF+Ite8hX6L0xEBIS2hYMYi9DNnr/zu4tYL99X5G7zR1FZhm3xUNIRxdRXWdQEZxDdDe0noM7OL
BYgiBJhMuI3nCveH9MNBzI8XOkaxzFE6wccUh7svRJF48FMsiTdFn9S7T2GkWkaCawmib4VQFpvn
GeRPjP6C172vovOwCUnW4CyUtVLB9L29phQwbpmWvM9Kee9mBKEGV1G4Gt3zNn2uBcmbY8rrjG1s
6PIaVVy12s0QDcdmty6B4qCPMgeq1ZAhQtJfv3p0uy7B7/hs0fMsMIKsXuQqFX7QZ6wQkQbh4UBC
jQ+VpySzqlTYq/fitnEyQzjB8HYXBH7B3u5STLUPGIYeUfKSnNm+lTEu5zQpjEj7+GfcT/U0eAZS
0r3W3VYJduQ+riHENYBGWvZ9cEoEncyOfiOfsyd7xt1uOdFp+aC9YoJ378H3Egi3WbKf+t5xHpPI
xE/AJT6FINiYSy7ovXVdXeSh20X10wR+YZToBcxj2o1tuHX6mT7jYv/Tv4Bq9U4yVjA47gKn8j0L
47W+SBU+oXklZ5m/5mCJROA04V6E1fXIy0aTSGOF+JeHrlLMUH3lK/vR0/39ds3bIvmlFtZDap5q
+ufpEEzKRhX78CGAUP4XKisIzKCl346xycQ3MV6Eo/pQ9WH/wVo6mA/Wo+fcf3yIv0coe7+yeI6Y
u4wWibfiW/YjRQT8UUiTH3gQ2JPBSqVGPNB1F85QlShYEACUdpizc2rxBbRgHc/FZqhQVM9v5p5f
ANYnuG+Tm0SudPx9e/qug1aoRPUOn5GWm0+4wlcJlbmV9EtojwSw1l23nDZNPia6ygOLJN1g8SeE
7ve6mFJRnFkMH/6AOlXtcc/IhOJO5/ZCP1RcghCnGHLnJ1fY4gAZgpzMJaOmb0CiOq/XsPcUzXAC
kr8J7uK0/HTtvJTw9Z9kcsVDraLpwNdcuyIkUT4o1oZpbiRwMIuaBu+za2Yet/Xa+R7ERRFdWXQP
QR0fVY+ZivehQQ4gdRsT+a2zBdPorwvag6nmgK5H7M0IapKEA+/XSVKB9gf7qI+twYiOsl0w3/9o
ktHHg3vmOgNgJSIWmF7NuKOF2AO2vvi3L+ynS2otDZlnYZbX1WRPHpool85l5S+v2OJKPAEf/8cg
IiELGjc/NbhqS6Zsnrl4Qxj3sKALpTOiITYspD9id+pJ8PNrSZctK7Hkco9rJ0eKXF0+HEcylbK3
Zrn2QkJWzabX/0OLWjdpVb5k1sijFtp7jRakZ7XNzXnUQiVUygZ2FSnMvOrKlerci6rMwyzguAv0
ZZJUlabjkJCT7QlUv3U4gf4lZp7wopPWUMnZETtbpie70Ke0XIm6ZqMWOV4csjX92AMXvipv2ZBk
6DtnTBepz07cAVNuJbnuUAimNH6sV8kHW+qjHwR5WwoowXFzN6cznE22wP8vt6v/3uK641UUgkCl
6e4F43hx52CYILmrruCuW77h0lG/VM7F2nkHghV78sTJuNbXi4Kdw8MGDcZPo03u4p10Y1oHeAht
dEmfmrYwBPPUCsLvTSdFffnmbmBLEXs69DZMI0Y4icoOnhAS+yILXfXXP+WVGZPS039eIZYzE5rl
Fd4GWnpY+ToCZc4hCv7+o0438Dq1ryH6PUZhDwAh8n+8dJAHcJ1fDQBZDRdzHoNsg9A9VaOGgYiJ
2ZOhy5AY5CQrmH3OhGnKS25tB4GYDW9K3psCxaKy5S2KqVZqcONza7nvno75t3Qb2p55Z9wwSk1Y
xFO3BXrEoysWNmIegD4acqX5a3ylyxdpQHRFGbYY6182USYux9PnKtEff1HaxDwGlAUBDGGE5xHt
ClLTMRgejGurWtVvew+HhznrzQ+DCcqi/i5R+KkdxvG5JrtQ8QnCK7RSm5RK/QxUclkW3MNTUVSO
VTrAUp1d+dnDn6KJRPL66FAvzWVXSy8a/D23PNENAEAGcpRGbsnHEZRUdE7vrzOdVeqq3Cg6UfPT
62k5YmX7Q6Tt8cswNPGv80Dmso6YAQ0zMrgwUCNnJEtPIDjfcTLLEndHGq3fOwYBjrtmghdDBtBG
jTz/XPL66ZjFYcQNhYDJfhSbICWkK8VTr0Yspv3QyZabARNlbT+s2ccd2lptu+zD32WAKkOs8W4E
N8er3tSGcSc2sSkUitQzjnHjpBf8l7uzzFL04KVaV9xOPJOoY+uWMiIm6n7i0Q6W2b+gCS6By1lP
oAn+jtfFfxo8AD+e9Cn3I875QMlMbA6gycEU2TJD9gpC9eS/QAMkQciDttreuljBRYAcyR5eBTzS
67zWWFftCHEgoJ1KyW0YSoMpYbGA79+lArYnlwSj8sW2cnko9Yx+v6suHaKC3AlT1c+ORO03JkVS
y8AwI1w6UZV1uopvOWkR/X1m+REm5QM+fvJSerwixk0orZdHul2PAMqlUoe4X+A0aesjZduap9Jw
QdVRvbK0B/V4BnFidcVRMr4pxxlKLn/vLtlAMJ/gaa86QJrwbEOv7zGdoQc4TWjUMlVIubmoXkpj
DS4cHU78lSRJpSgq98YyFCXeFCAkNH3DQP2qfsAcF0xQi68dXZp+Xxl3rmxobMCJnXFeo0EKnH3S
S9CelMKpDY2XHASztC4lI55gEEn3Tk1532ESh3z/xdY9i39xpqXtYT05K0pCJspP6hY8dAbDLosc
xvAhCNJ0xLmgXXGlCopoC/1e5r5QGx26IkaV+3xezGGuHqKIaRGOZpvttoRIzbWymiUrPMAVHXo5
HHT4jQS2rPRIuWsDj1Tlxhxa2mQ4bHWaA1IIEMjjWkZJC/tuvM66HAEqiMLqpDBpaSxs9gRzf1RD
dlaIU2PHKdGCsbmxlLMLpUgl7lBNKe6NaF83lnTKui9Sd2GQtHXLXC0mIVKYjMCKTZfuwZlovOG1
vAEZcexV6IOH3DO7Sl6KnVaAO6NVH2qAM4tS4xqcloKZTdRx9U+NhoylZ4NgWhsLnNbVuRc9CNE1
M2lVXlieqLTfb1DQ9OxYt8/IoUk9xSul5atuKhUTXRim3w1Q7k7lcUQEdpMZfw9rx34Up+xqsPu7
Qt/1YCRfgDLjn4YtNvFjRDkBA2EJstqwnh8U0zIJcsCO9p3+OPLfQ+OO6gs0ZNISu0a8aZbMXYNc
kiN3uk9f18Zmp/MMt1iEQIQaNwdJ+CtfPSU0d2Q2kPia7bgk9wpgxldlxL5sSyMZWu+LTxr8LtnD
Mo1iw+1ESc8IA3zWmiCHVgof0vj/etXuMDwZWAnYXYGr8jCKiy7xj7/FwzgUsZYp0uf97ToUbzuY
6/uYdAfLhySsJF4Z+5jclmT9ajPeChREe8uUA+1J5QyOnPmwmXTMhFt2YW6Y8UAMLSGb6vh/ajlO
zMl7ulwJ3F2FijZ7NH9Ugk3I00mu0QHfqOX7qxs7cEPSurO1qfit2epoOo8ImBPvnpoKx3bYwTrj
Rr5eoAnBh5l9Pj/DI+qZxD5BTTuT54cOkwum5JU89KYNqLT4dXXNxPpZMvcZ99+jn/XmCa/flfgT
BWEZwh2B0Ol5LQLtLY/0WUfeUhzNFJd93JBX7BouX9ugiDJ+Mc5ftFkmwl5mIqX40BKWbvbeEzLa
50UWFXWZtmJmaXMGQR+J2HFI4+ru04VgY8y8tpaVRxYZFDzoODygEQ+5Jh2rLCJkJs3S6xYyGvKv
7wHDLivrIn2WAZbvucCV/dtuT8rQo2rZxmqn9B5CdJvo29xeq9sQeo7KgpXV5qTlYlRsEzsL0U2v
QCeIsURBdXLgLlrvav4OAOC62eI3aVSC9II6blZJCe38QccVZk5XbJX2l4znOX31dYiXuhLu8Ehd
gBNr2ot7V3ePheex4mru4d0DPlVYKqK1agf+R8lsIckcq49jKlTT/cYKFzo0F+BbFwcI4/FeE8QX
wBqLzw55mRiupDnxWu4I2LC15D1lJy8zndQ0wpmQD6hOdvZcSKpAnn10rmRFjxqto3Ci8SD5UG+t
r48QSAUF60wNqrL8y5RbkYw6XgIZQ/k8975v/NT6hvkHIsFzvonyE68cBYFcjw38tGArn269PVMO
KGW5eCq+uRpjIaUNdQyjvdwqmTQyuvURoTEWzw1jH3/g2f8+HSoLCV4MohBOqTPfEstp0UjkIyKZ
uaA6DnHedl0fZ6V9DNwcRDo9yNfT/PWHt8tOvEtqGKUy6Rgxl8FIKOsx2Opboix1Eeis6f0AAMON
sv9pVFt7xF6gTnAa0lvf6O4H+YM8XL+AuhDctQ3QW5ynVNi+JQniZ8y/rVsk5iP/nwDshMh5Bfhe
RE6h0QrIMp9EZdTi5XhnGn6P7Ba8UYor80A4XJH7+HRJXZQZ4AUujzR3Fj3HM4kTgXmfNn62VwCp
Hb0wmcVDDLaXs7eL1Y216iLrVFjloPm3S8jZ7A2Ak/qJq9Ze7I3EuJ2PUEbhVhJ+F2+JtWvyLOSu
qHXrGqszl0dZ6qBDgtC1ppm/vRstVTRoznuYfOgxc5BpKb28EMDX34jLkft/5hR5lL07OmTgnNT7
ON6jzrzw8skR1/QMjYuO8ktkGCaotj7ajPZKgckWXRQHl9RRXj6e6tXuzmzlMAKhdjbpQAqtESkj
SJjcopC3sV7LU2F34+yXK7whyuQulvqj3k7ucixyX5Aa0m0o7l44hE8NSgzgiztt8gDd46Br7IpT
PwUcGW2EsaWDGQ839gQThewDAvM0bzohBtl13rgODP2vcXf3gsPn3co3NryRHpGeGeWedlcQVEWx
kaNt/feAp194e0G6KqEusrN0o5g8ypE2cW5FiZLw0xklBUGa3i2vE2c26az2VOQobBPSyifem0oP
a2ubYvWLocMJ7S8yVRqeOpQX7uz9PYxUiiK5ol6gsV4SlVXgr9a6WT/GDGCnnfxONYt7Tq+QeGC1
QvqZ+zM8N6Qr254jxAyf6hPlSg4moeTycEoc14KQhERx+Ks9XXki7EnJZ/yjeRAJxZYS9lxj/6go
r7B4W307istjtnpDcz9/HvI7rY/DSaD1D1Uyc7AOAyM6HGonebbLFcOULPwTIptr9g5xBmmic1hy
6jGjVwz/x4C6YuMOSSjzXurUKNZUzWnfkbm1s4dTn517LBxErpxBNPurSQCnD96Te1oYGZItWkv1
QT9oYQZmHBR5i4s2FLuOn4M+tTE/fJ+sERslKRRreghQqW8Pbn0vYQAjeol/E42cPfMJw0ozxXP6
c4Z7HT7l4gk8jzliHHIUbWmGgCFvc/E9MUQ9OOG2icbA/psP2qJTyhvsp0J105V1BeJwaPdZlTWk
pwOLQDknnWWPnvNzPY26Z6uuS4mTKosnTQaK6NyuTZpy4QyHF9T0nF8h9F2RqwpCVs8OT6q18Sdo
gzDk+XgshxKbpj/utwW7YMD4aMRpEooJ2faJM0OPxeydOQwKb7RL6RIK9u1kxdU3/SvCnwZe/5Hc
Sfl70vAizJJysVDKHb9YHWC35DffuFiS0Cb4WfmCZyBAt7yo8Iwz8ZIL09mh0B6uWzjaPKexOE3d
9CYW/IPqfBwjDhQGZo3XmX2Vov7EvXPtyIvxnP6MbhzJMUjH6+sYIRCbAwQUFUgxvAbOvKDTZPqn
YiX5XeD2jdM5BqxBPiMiYQeOq91pxanKanT+Wwb+loxGNG3DaMHU38frRjyQSQe4I/FJWajYIncG
JMaXEZXeIURLTnRdrOdq+k5Fhtvv+LTeorzDzTSoOrXOaGle5i8pxvtLDRQlnVc7KyVO1KDNRloO
wMs7inM01UH6BEePyb6Fo7pXVv0hxeOfE1xdNDXPN6n9+jJptuUuXJi+oVGl8CBQR94PmgIa1OUZ
7yQW2/rPnas55iDEJXeLRXeFVu4ShAoIgJ9EUBeF5FfsihVS2W40MpakyOztSmeGj+YxqcOAYTMD
0zx4o1L2Oe/Mw8UdksxJLl0DbTZ9Sv23/8+M77Hokzpw5H4dyU3/IeAioSU2CujTXYK6Y0NY/Iu/
vMkjMoGXf+OHwTy45hTNLfH/b2d1T0/N1Vf6bVV9hkLsTWHyPdl53yEkJJa9Yr8N2DMRCI2WEFPn
eHzMlOUeMbgEYPpIPy/iKFvSnCnOOWTdw0m/zGJanB59yCm4nHRtuhnxzahfdHiyfz/vXsTh5QKJ
/mG8eXGXMXfJ8ZwJ9eVGBUpIMT68OZ/j/z6++PE+UPyLSlxxm//z2FDHyTKXu3chiLQEk4sSdVTm
Fjc7zBlbD9tAI1crvbj8Wo39SgH1ZBrokP8hZPqepdgiKkOFClWlTbGftOUnHtWkC+vVYDkA02Zc
DaGpGDi2eD7/7rcC3chIVKDJtKNGqKI8yKwhJ6zfIJ9d4BgGhbm4mCWzRrTy4IZE/sTMXbpeq9G8
rdDIPNsy4MRgCcWx3RIpMtzTAzMvEjzHTpnPbM26DSGSQLFC1+XI3lRcpENvfvbYj9Ox42kHcfiJ
7jPMTc/FmLxySmB3Tj64JXjhQ9Hb4ro7FY4STTHo3dOkU9YHoh7rJwvqv9QTJ9oifxj7Go2bqrVV
QMw7Aqev1kAUEy21PD0l7xXKZsJrYoBsiqp01XDuKzRdldng9Gd5CQS19Dj3aOUfRGtUnGSvEavM
Ipi2wTJffnTZyEiXSNctrnrdSup+2fdwG7U2QvTzDUE9RzccR5jTGFX97BwoxrkA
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
