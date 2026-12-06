// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
// Date        : Tue Nov 18 08:16:06 2025
// Host        : Raiz11 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ cram_sim_netlist.v
// Design      : cram
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "cram,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1.1" *) 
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_11 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19360)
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
