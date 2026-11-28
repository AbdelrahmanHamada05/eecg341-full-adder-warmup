# Warm-Up Self-Check: 1-Bit Full Adder

This short warm-up exercise is a **toolchain self-check** to confirm that your local SystemVerilog environment (**Verilator 5.0+**, `make`, and waveform viewer) is working properly before we begin the **`RV32I` processor project**.

> **Note:** **No submission is required** for this warm-up. Use it to verify your setup early so you don't run into toolchain issues once the RISC-V milestones begin.

---

## 1. Task Specification

Open `rtl/full_adder.sv` and implement a 1-bit full adder using combinational SystemVerilog logic.

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `a` | `input` | 1-bit | First operand |
| `b` | `input` | 1-bit | Second operand |
| `cin` | `input` | 1-bit | Carry-in |
| `sum` | `output` | 1-bit | Sum bit |
| `cout` | `output` | 1-bit | Carry-out |

> **Rules:**
> * Only modify `rtl/full_adder.sv`.
> * Do **not** rename the module or change the port list.
> * Do **not** modify `tb/tb_full_adder.sv` or `Makefile`.

---

## 2. Required Packages & Tools

| Tool / Package | Purpose | Requirement |
| :--- | :--- | :--- |
| **Verilator** | Compiles and simulates SystemVerilog (`--binary --timing`) | **Version 5.0+** |
| **C++ Compiler (`g++`)** | Compiles Verilator's generated C++ simulation model | **C++20 support** (GCC 11+) |
| **GNU `make`** | Runs `make build`, `make test`, and `make clean` | Required |
| **`git`** | Clones the starter repository | Required |
| **VS Code + SystemVerilog Ext.** | Code editing and syntax highlighting | Recommended |
| **GTKWave** (or VS Code **WaveTrace**) | Inspecting `dump.vcd` waveforms when debugging | Optional |

---

## 3. Environment Setup

### Option 1 (Recommended): Windows with WSL (Ubuntu 24.04) or Native Linux

Using **WSL (Ubuntu 24.04)** or **Native Linux** provides the smoothest experience and matches the exact environment used throughout the RISC-V project.

1. **Install Ubuntu 24.04 (WSL users only):**
   Open PowerShell as Administrator, run the command below, and reboot if prompted:
   ```powershell
   wsl --install -d Ubuntu-24.04
   ```
   Open **Ubuntu 24.04** from the Start Menu and finish creating your Linux username and password.

2. **Install all required packages:**
   ```bash
   sudo apt update
   sudo apt install -y verilator build-essential make git gtkwave
   ```

3. **Verify your Verilator version:**
   ```bash
   verilator --version
   ```
   Confirm it reports **Verilator 5.020** or higher. *(Older releases such as Ubuntu 22.04 ship Verilator 4.x, which does not support `--binary --timing`.)*

4. **Clone the repository:**
   ```bash
   git clone <REPO_URL>
   cd eecg341-full-adder-warmup
   ```

---

### Option 2: Windows Without WSL (MSYS2 UCRT64)

If you prefer not to install WSL, use **MSYS2 (UCRT64)**. Run all commands inside the **MSYS2 UCRT64** terminal (not PowerShell or Command Prompt).

1. **Install MSYS2:**
   Download and run the installer from [msys2.org](https://www.msys2.org/) using the default `C:\msys64` path.

2. **Install the toolchain:**
   Open **MSYS2 UCRT64** from the Start Menu and run:
   ```bash
   pacman -Syu --noconfirm
   pacman -S --needed --noconfirm mingw-w64-ucrt-x86_64-verilator mingw-w64-ucrt-x86_64-gcc make git
   ```
   *(Optional: add `mingw-w64-ucrt-x86_64-gtkwave` if you want to view waveforms outside VS Code.)*

3. **Verify your installation:**
   ```bash
   verilator --version && g++ --version && make --version
   ```
   Confirm Verilator reports version **5.0+**.

4. **Clone the repository:**
   ```bash
   git clone <REPO_URL>
   cd eecg341-full-adder-warmup
   ```

---

### Option 3: macOS

1. **Install Xcode Command Line Tools and Homebrew packages:**
   ```bash
   xcode-select --install
   brew install verilator make git
   ```

2. **Verify your Verilator version:**
   ```bash
   verilator --version
   ```
   Confirm Verilator reports version **5.0+**.

3. **Clone the repository:**
   ```bash
   git clone <REPO_URL>
   cd eecg341-full-adder-warmup
   ```

---

## 4. Editor Setup (VS Code — All Platforms)

1. Install **Visual Studio Code** and open your cloned `full-adder-warmup` folder.
2. Open the **Extensions** panel (`Ctrl+Shift+X`) and install:
   * **Verilog-HDL/SystemVerilog/Bluespec SystemVerilog** (by `mshr-h`) for syntax highlighting and autocomplete.
   * **WaveTrace** (optional) to view `dump.vcd` waveforms directly inside VS Code without GTKWave.
   * **WSL** (by Microsoft, *WSL users only*) so VS Code edits files inside Ubuntu natively.

---

## 5. Running Simulations Locally

From the root of the repository, use the provided `Makefile`:

* **Build and run all 8 test cases:**
  ```bash
  make test
  ```
* **Check SystemVerilog lint and syntax only:**
  ```bash
  make build
  ```
* **Clean generated build files and waveforms:**
  ```bash
  make clean
  ```

Running `make test` generates `dump.vcd` in the repository root. You can inspect the signals using **GTKWave**:
```bash
gtkwave dump.vcd
```
Or simply click `dump.vcd` in VS Code if you installed **WaveTrace**.

---

## 6. Readiness Checklist (No Submission Required)

You are ready to start the `RV32I` processor project once you can check off all of the following:

- [ ] `verilator --version` reports **5.0+**
- [ ] `make build` compiles `rtl/full_adder.sv` with **zero warnings or errors**
- [ ] `make test` prints **`ALL 8 TESTS PASSED!`**
- [ ] You can open and inspect `dump.vcd` in **GTKWave** or **WaveTrace**
