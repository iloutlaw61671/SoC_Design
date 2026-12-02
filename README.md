# SoC Dice lab report

Moodle deadline **Friday, 11 December 2026 at 23:59**.

- `Report/` contains the FH JOANNEUM LaTeX report, waveform images and archived synthesis reports. Edit the chapter for your lab in `lab1.tex` through `lab7.tex`. `main.tex` includes them in order. With pdfLaTeX installed, run `./Report/build.sh` on Linux or `./Report/build.ps1` in PowerShell from the repository root. Both write `Report/build/SoC-Lab-Report.pdf`. In Overleaf, use the contents of `Report/` as the project and select `main.tex` and pdfLaTeX.
- `Submission/SoC_Dice_Plain/` contains the current Vivado and Vitis source projects, based on `SoC_Dice_PlainAfterLab6Done.zip`. The project README explains how to open the Vivado project, run the testbenches, and recreate the Vitis platform.
- `Submission/SoC_Dice_Plain.zip` is the local source archive for this snapshot. Git ignores simulation databases, synthesis and implementation outputs, Vitis build products, and local ZIPs. The testbench source, waveform screenshots, and selected utilization reports are kept with the project.

The Lab 2 lint screenshot is in `Report/figures/Lab2/`. `Report/results/`
contains the original Lab 4 synthesis utilization and routing reports, and the
Lab 5 lint workbook, synthesis log, utilization database and readable summary.

### Lab 4 and 5 checkpoints

- **Lab 4.** The local `Submission/SoC_Dice_PlainExportedXSALab4.zip` holds the historical Vivado project and the `sim_2` waveform database. To regenerate the missing lint report, extract the ZIP outside the current project, open its `basys3_top.xpr` in Vivado 2025.2, and run and export RTL lint for `basys3_top`. For the startup check, inspect the saved waveform or rerun `sim_2` and capture the MicroBlaze instruction reads after reset. The recovered reset screenshot is in `Report/figures/Lab4/`.
- **Lab 5.** `Submission/SoC_Dice_Plain/results/lab5/` contains the original XSA with bitstream and the switch-to-LED `app.c`. To recreate the workspace, create a platform from this XSA in Vitis 2025.2 with `microblaze_0` and a standalone domain. Create an empty application against that platform, add the recovered `app.c`, build both components, and verify the switch-to-LED behavior on the BASYS3.

## Lab responsibilities

| Lab chapter | Responsible |
| --- | --- |
| [Lab 1](Report/lab1.tex) | Andi |
| [Lab 2](Report/lab2.tex) | Vikram |
| [Lab 3](Report/lab3.tex) | Vikram |
| [Lab 4](Report/lab4.tex) | Andi |
| [Lab 5](Report/lab5.tex) | Andi |
| [Lab 6](Report/lab6.tex) | Vikram |
| [Lab 7](Report/lab7.tex) | Vikram |

## What remains

1. **Complete Lab 7.** Configure AXI GPIO as dual-channel. Wire a build version to channel 1 and debounced `BTNU` and `SW[3:0]` to channel 2. Extend `app.c` to read the version, roll on a button press, update selected digits and print the result over UART Lite. The latest available archive has one GPIO channel and its `app.c` mirrors GPIO inputs to the LED controller.
2. **Run the final design with Vivado and Vitis 2025.2.** Regenerate the bitstream and export a fresh XSA. Rebind the Vitis platform to that XSA, build the application, and run it on the BASYS3. Verify single-digit and multi-digit selections and compare the UART and display results. The archived UART Lite configuration is 9600 baud, 8 data bits, and no parity. Confirm the settings on the final design.
3. **Run both module simulations and capture the figures below.** The archived Lab 2 captures document display setup and digit scanning. Refresh them from the final project and capture the LED testbench as well.
4. **Export final synthesis utilization.** In the synthesized design, report `u_seg7_top`, `u_ledcntrl_top`, and the `soc_top` instance. Use the actual hierarchy names in the synthesized design. Vivado Tcl command `report_utilization -hierarchical -hierarchical_min_primitive_count 0 -file final_utilization.rpt` includes small instances. Save the final report under `Submission/SoC_Dice_Plain/results/` so it ships with the project. Record LUTs, FFs, LUTRAM, RAMB18, and RAMB36 where available. The archived Lab 6 report covers the full board top, including its ILA. [AMD Vivado 2025.2 Tcl reference](https://docs.amd.com/r/2025.2-English/ug835-vivado-tcl-commands/report_utilization)
5. **Update and rebuild the report.** Fill the marked results, then rebuild. Create a fresh project ZIP after the final project sources are committed. Upload the report PDF and the latest project ZIP to Moodle.

## Screenshots and photo

Save the final images under `Report/figures/final/` using these filenames.

| File | What to capture |
| --- | --- |
| `sev-seg-waveform.png` | Vivado simulation with APB address, write/read data, select/enable and active-low anode and segment outputs. Show the `0x1234` setup and digit scan. |
| `led-waveform.png` | Vivado simulation with `led_out`, `int_out`, AHB register writes and time cursors. Show the `0xAAAA` mask, 1 ms PWM period, 0.5 ms on-time and interrupt assertion and clear. |
| `lab4-startup-waveform.png` | Vivado `basys3_tb` startup simulation. Show reset release and the first MicroBlaze instruction reads. In `dut/soc_top`, add `proc_sys_reset_0_mb_reset`, `microblaze_0_ILMB_ABUS`, `microblaze_0_ILMB_READSTROBE`, and `microblaze_0_ILMB_READY`. |
| `block-design.png` | Additional Vivado diagram showing the expanded design, including the dual-channel GPIO and ILA. The Lab 1 diagram is already in the report. |
| [`basys3-running.jpg`](Report/figures/final/basys3-running.jpg) | Captured. Board no. 11 shows the dice results in the same photo. |
| `uart.png` | Optional serial terminal capture of the version and dice output from the same build. |

The Lab 6 archive also contains an ILA capture. It can document hardware bus activity if needed. The module simulations provide the waveform evidence requested for the report.

To regenerate the project ZIP from the final committed tree, run this from the repository root in Bash. It includes the available Lab 4 and 5 reports under the project's `results/` directory. Add the Lab 4 lint export to `Submission/SoC_Dice_Plain/results/lab4/` once it is available and include it in the committed tree.

```sh
git archive --format=zip --output=Submission/SoC_Dice_Plain.zip \
  --prefix=SoC_Dice_Plain/results/lab4/ \
  --add-file=Report/results/basys3_top_utilization_synth_lab4.rpt \
  --add-file=Report/results/basys3_top_route_status_lab4.rpt \
  --prefix=SoC_Dice_Plain/results/lab5/ \
  --add-file=Report/results/LintingReportLab05.xlsx \
  --add-file=Report/results/lab05_basys3_top.vds \
  --add-file=Report/results/lab05basys3_top_utilization_synth.pb \
  --add-file=Report/results/lab5_utilization.txt \
  --prefix=SoC_Dice_Plain/ HEAD:Submission/SoC_Dice_Plain
```
