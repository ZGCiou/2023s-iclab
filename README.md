# NYCU IC Lab 2023 Spring

陽明交大 2023 年春季「積體電路設計實驗」（IC Lab）的個人作業，包含各 Lab、期中與期末專題的 RTL 和驗證程式碼。

## 期末專題：五級管線 CPU

[`final-cpu/CPU.v`](final-cpu/CPU.v) 是 16-bit 自訂指令集處理器，合成目標週期為 3.9 ns。

- 五級管線：IF → ID → EXE → MEM → WB，分支在 EXE 決定
- 兩週期管線乘法器（Synopsys DesignWare `DW_mult_pipe`）
- Forwarding、hazard detection 與 pipeline flush
- 透過 AXI4 介面存取指令與資料 DRAM
- I-Cache 使用 256×16 SRAM，D-Cache 使用暫存器

| 類型 | 指令 |
|---|---|
| R | `add` `sub` `slt` `mul` |
| I | `load` `store` `beq` |
| J | `jump` |

## 內容

| 資料夾 | 主題 | 合成目標週期 |
|---|---|---|
| [`lab01-score-calculator`](lab01-score-calculator) | 組合邏輯：排序、平均、線性轉換與及格人數 | – |
| [`lab02-n-queens`](lab02-n-queens) | 12×12 N-Queens 回溯求解器 | 6 ns |
| [`lab03-subway`](lab03-subway) | 四軌道跑酷地圖的路徑規劃 | 10 ns |
| [`lab04-rnn`](lab04-rnn) | IEEE 754 單精度浮點 RNN，管線化運算 | 18 ns |
| [`lab05-matrix-trace`](lab05-matrix-trace) | 以 SRAM 儲存矩陣，計算三矩陣乘積的 trace | 5.6 ns |
| [`lab06-elliptic-curve`](lab06-elliptic-curve) | 質數體橢圓曲線點加法與倍點，含參數化模反元素 IP | 46 ns |
| [`lab07-cdc-async-fifo`](lab07-cdc-async-fifo) | 跨時脈域設計，Gray code 非同步 FIFO | 10 / 15 ns |
| [`lab08-siamese-nn`](lab08-siamese-nn) | 孿生神經網路，有與無 clock gating 兩版 | 15 ns |
| [`lab09-online-shop`](lab09-online-shop) | SystemVerilog 線上購物系統與 AXI-Lite 類 DRAM 橋接器 | 5.7 ns（OS）、10 ns（bridge） |
| [`lab10-verification`](lab10-verification) | Lab09 的 constrained random 測試、functional coverage 與 SVA | – |
| [`midterm-glcm`](midterm-glcm) | 灰階共生矩陣（GLCM）加速器，AXI4 與 SRAM cache | 3.5 ns |
| [`final-cpu`](final-cpu) | 五級管線 CPU | 3.9 ns |

週期是合成腳本設定的目標值，不是簽核（sign-off）結果。Lab11 與 Lab12 是 APR 流程練習，沒有可公開的個人原始碼，因此未收錄。

## 編譯檢查

需要 [Icarus Verilog](https://github.com/steveicarus/iverilog)：

```sh
make lint
```

這只檢查語法與模組連接，不會驗證功能。以下項目不在檢查範圍內：

- `lab04-rnn`、`final-cpu`：需要 Synopsys DesignWare 模擬模型
- `lab09-online-shop`、`lab10-verification`：需要課程提供的 `INF.sv`、`Usertype_OS.sv` 與 `pseudo_DRAM.sv`

`*/sim/sram_model.v` 是另外撰寫的 SRAM 行為模型，用來取代未收錄的製程廠記憶體，不含時序資訊。

## 未收錄的檔案

本 repo 不包含課程講義、助教提供的測試平台與介面檔、製程廠或記憶體編譯器產生的檔案，以及 EDA 工具輸出。部分檔案的模組介面與檔頭來自課程範本，保留原有的著作權標示。

正在修課的同學請自行完成作業，並遵守課程的學術誠信規定。
