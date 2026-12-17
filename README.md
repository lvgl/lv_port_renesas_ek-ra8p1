# LVGL ported to Renesas EK-RA8P1

**:rocket: This repository is available in the [LVGL Project Creator](https://lvgl.io/tools/project-creator), making it easy to create and customize a new project in just a few clicks.**

## Overview

The Renesas EK-RA8P1 is an evaluation board for a high-end 1GHz ARM Cortex-M85 microcontroller
with large external memory (128MB).
It has a D/AVE 2D graphics accelerator which LVGL supports and is enabled in this project.
The included display is 7" and has a resolution of 1024x600.
There is an on-chip AI accelerator as well.

## Buy

You can purchase an EK-RA8P1 from [here](https://www.renesas.com/en/design-resources/boards-kits/ek-ra8p1).

## Benchmark

The benchmark configuration is direct double-buffered with D/AVE 2D enabled and using aligned fonts.

LVGL refreshes the display every 33 ms (the default `LV_DEF_REFR_PERIOD`), so the frame rate is capped at about 30 FPS.

<a href="https://www.youtube.com/watch?v=PoxDoQp51G8">
    <img src="https://github.com/user-attachments/assets/e2d3b24c-3fb4-4dab-bf80-73f72c4f6781" width="75%">
</a>

| Name                      | Avg. CPU | Avg. FPS | Avg. time | render time | flush time |
| :------------------------ | -------: | -------: | --------: | ----------: | ---------: |
| Empty screen              | 7%       | 29       | 14        | 7           | 7          |
| Moving wallpaper          | 11%      | 29       | 32        | 19          | 13         |
| Single rectangle          | 3%       | 29       | 7         | 0           | 7          |
| Multiple rectangles       | 6%       | 29       | 11        | 3           | 8          |
| Multiple RGB images       | 9%       | 30       | 13        | 5           | 8          |
| Multiple ARGB images      | 8%       | 29       | 14        | 6           | 8          |
| Rotated ARGB images       | 5%       | 29       | 12        | 4           | 8          |
| Multiple labels           | 22%      | 29       | 18        | 11          | 7          |
| Screen sized text         | 46%      | 24       | 37        | 32          | 5          |
| Multiple arcs             | 9%       | 30       | 16        | 8           | 8          |
| Containers                | 26%      | 29       | 13        | 5           | 8          |
| Containers with overlay   | 26%      | 29       | 33        | 29          | 4          |
| Containers with opa       | 25%      | 29       | 14        | 6           | 8          |
| Containers with opa_layer | 61%      | 26       | 27        | 19          | 8          |
| Containers with scrolling | 43%      | 29       | 31        | 26          | 5          |
| Widgets demo              | 36%      | 28       | 28        | 22          | 6          |
| All scenes avg.           | 21%      | 28       | 19        | 12          | 7          |


## Specification

### CPU and Memory
- **MCU:** 1GHz ARM Cortex-M85 and 250MHz ARM Cortex-M33
- **RAM:** 1872KB internal, 128MB external
- **Flash:** 1MB
- **GPU:** D/AVE 2D

### Display and Touch
- **Resolution:** 1024x600
- **Display Size:** 7"
- **Interface:** Parallel RGB
- **Color Depth:** 16-bit
- **Technology:** LCD
- **DPI:** 170 px/inch
- **Touch Pad:** Capacitive

### Connectivity
- 2x USB host or device
- 2x display connectors (connects to included display board)
- Ecosystem connectors (Arduino, mikroBUS, and Pmod)

## Getting started

### Hardware setup
- Mount the graphics expansion board to the mainboard.
- Connect a USB C cable to DEBUG1 (J10) and your PC.

### Software setup

- [Install FSP v6.5.0 Platform](https://www.renesas.com/en/software-tool/ra-flexible-software-package-fsp#overview).
  - When prompted, choose "Custom Install".
  - Ensure "Renesas RA" is included in your selection of "Additional Software" to install.
  - Ensure "Renesas FSP v6.5.0", "GNU ARM Embedded 13.2-Rel1" and "LLVM Embedded Toolchain for Arm 21.1.1" are selected
- [Download the FSP v6.5.1 Pack](https://github.com/renesas/fsp/releases/tag/v6.5.1)
  - On **Windows**, download the `FSP_Packs_v6.5.1.exe` file and run it
  - On **Linux**, open download the `FSP_Packs_v6.5.1.zip` file. You will need to extract the `.zip` to your packs folder:
    - Locate the e2 studio install location. The most reliable way to do this is going through **Help > CMSIS Pack Management > Renesas RA**. You'll be able to see the packs location on the top of the menu
    - If the location is something like `~/.eclipse/com.renesas.platform_808163849/internal/projectgen/ra/packs` and the packs were download to the `Downloads` folder you can do:
    ```bash
    unzip -o ~/Downloads/FSP_Packs_v6.5.1.zip -d  ~/.eclipse/com.renesas.platform_808163849
    ```
    The directory structure in the ZIP overlaps with the packs install location. This is expected. The `unzip` process will 
    update the directory structure with the new FSP files from the ZIP and preserve any existing FSP packs.    

### Run the project
- Clone the repository
  ```bash
  git clone https://github.com/lvgl/lv_port_renesas_ek_ra8p1.git
  ```
- Open e2 studio and go to **File > Open Projects from File System...**. Click "Directory"
  and navigate to the cloned project and then click "Finish".
- Ensure "LLVM Embedded Toolchain for Arm 21.1.1" is selected as the toolchain in **Project > Properties > C/C++ Build > Settings > Toolchain**.
- Click the hammer to build the project. If it is greyed-out, first single-click the project
  "lv_ek_ra8p1" in the left sidebar and the hammer should become clickable.
- To upload and run the project, click the bug (debug) icon. The debugger will break (stop execution)
  at the beginning. Click the "Resume" button to continue execution.
- To upload the optimized Release version of the build, open the dropdown next to the bug
  icon and click "Debug Configurations...". Change the "C/C++ Application:" to start with
  "Release/" instead of "Debug/". It's also recommended to set the "Build Configuration:"
  to "Release". Remember to change these settings back if you want a good experience debugging
  the app.

### Debugging
- In the previous section, the project was run using the debugger.
  Simply continue using the interactive debugger in e2 studio to debug your program.
  Set breakpoints, continue, step, etc. as with any other Eclipse-based IDE.

## LVGL Pro

FSP 6.5.1 uses LVGL v9.5.0 which you can build your UI for using [LVGL Pro](https://lvgl.io/pro).

Check out the official [LVGL Pro e2 Studio integration documentation](https://lvgl.io/docs/pro/integration/renesas).

## Notes

e2 studio has a configurator to adjust configuration settings. If you want to change an
LVGL config, first check if it's an option present in the FSP Configuratior. To get there,
open the "FSP Configuration" perspective by clicking the tab in the very top-right corner
of the window. Next, open "configuration.xml" by double-clicking it in the "Project Explorer".
When you are done, make sure to click "Generate Project Content".
For all other configs, `src/lv_conf_user.h` is the file to edit. `ra_cfg\fsp_cfg\lvgl\lvgl\lv_conf.h` includes this file
and has some defaults which will be set if they are not explicitly set in `src/lv_conf_user.h`.
To see all the possible LVGL configs, look at `./ra/lvgl/lvgl/lv_conf_template.h`.

LVGL comes from the FSP so the source code will appear upon building. It can be edited
in-place, but changes will be lost if a "clean" is performed.

LVGL logging and `printf` goes to a virtual serial port with baud 115200 over the USB debug connection.
You can open any serial terminal on your PC to view it.

## Contribution and Support

If you find any issues with the development board feel free to open an Issue in this repository. For LVGL related issues (features, bugs, etc) please use the main [lvgl repository](https://github.com/lvgl/lvgl).

If you found a bug and found a solution too please send a Pull request. If you are new to Pull requests refer to [Our Guide](https://lvgl.io/docs/open/contributing/pull_requests) to learn the basics.

