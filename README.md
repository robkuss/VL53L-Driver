# VL53L5CX Time of Flight Sensor Driver

![ToF-Station](station.png)

## Overview

Welcome to the VL53L5CX Time of Flight (ToF) Sensor Driver repository. This library allows users to interface with the VL53L5CX ToF sensor from STMicro Electronics. The driver enables the initialization, ranging, and data retrieval functionalities of the sensor.

The library leverages the **Ultra Lite Driver (ULD)** from ST. For more details on the ULD, please refer to the [ST Ultra Lite Driver documentation](https://www.st.com/en/embedded-software/stsw-img023.html).

This project is designed for use with the **STM32 CubeIDE**, providing a seamless development experience for STM32 microcontrollers, such as the STM32 Nucleo-G474RETx.

## Features

- **Initialization**: Easily initialize the sensor with configurable resolution, frequency, and ranging mode.
- **Start Ranging**: Begin the ranging process to collect distance measurements.
- **Get Ranging Data**: Retrieve the ranging data from the sensor.
- **Pixel Matrix**: Generate and manipulate a pixel matrix to represent the ranging data in either 4x4 or 8x8 resolution.
- **Data Visualization**: Print the ranging data with brightness mapping for visual representation.

## Sensor Specifications

- **Resolution**: 4x4 or 8x8
- **Field of View**:
  - 45° horizontally and vertically
  - 65° diagonally
- **Distance Range**: 
  - Minimum: 20 mm
  - Maximum: 400 mm
- **Frame Rate**: 60 Hz

## Pins

The VL53L5CX ToF sensor uses the following pins for communication:

- **I2C Interface**:
  - **SCL**: Serial Clock Line
  - **SDA**: Serial Data Line
- **GPIO**:
  - **PWREN**: Power Enable
  - **LPn**: Low Power Mode
  - **I2C_RST**: I2C Reset
- **NVIC**:
  - **INT**: Interrupt
- **Power Supply**:
  - **IOVDD**: Power supply
  - **AVDD**: Power supply
  - **GND**: Ground

## Functionalities

Here is a brief overview of the key functionalities provided by the VL53L5CX driver.
The following function heads are contained within `Lib/Inc/vl53l5cx_driver.h`.
They can simply be included with
```c
  include "vl53l5cx_driver.h"
```
You can find an example project to test basic ranging in the `Core/Src/main.c` source file.

### Initialization

**Function**: `void VL53L5CX_Initialize(VL53L5CX_Configuration *p_dev, uint8_t resolution, uint8_t frequency_hz, uint8_t ranging_mode)`

Initializes the VL53L5CX ToF sensor and configures its settings, including resolution, ranging frequency, and ranging mode. It must be called before starting the ranging process.

### Start Ranging

**Function**: `void VL53L5CX_Start_Ranging(VL53L5CX_Configuration *p_dev)`

Starts the ranging process on the VL53L5CX ToF sensor. It initiates continuous measurements based on the previously configured settings.

### Get Ranging Data

**Function**: `void VL53L5CX_Get_Ranging_Data(VL53L5CX_Configuration *p_dev, VL53L5CX_ResultsData *p_results)`

Retrieves the latest ranging data from the VL53L5CX ToF sensor and stores the results in the provided results data structure.

### Pixel Matrix

**Function**: `void VL53L5CX_Get_Pixel_Matrix(uint8_t mirrored, VL53L5CX_ResultsData *p_results)`

Evaluates data from the sensor and populates the pixel matrix with that data. If `mirrored` is set to 1, it builds the pixel matrix horizontally mirrored.

### Print Ranging Data

**Function**: `void VL53L5CX_Print_Ranging_Data(uint8_t mirrored, VL53L5CX_Configuration *p_dev, VL53L5CX_ResultsData *p_results)`

Prints the ranging data from the VL53L5CX ToF sensor as a 2D grid to the UART. It formats the data to show distances in millimeters and uses ANSI control sequences to color-code the output based on the distance.

## Getting Started

1. **Clone the repository**:
    ```sh
    git clone git@git.thm.de:micro-citicar/swtp-czekansky-ss24/stations/tof-station/vl53l-driver-project.git
    cd vl53l-driver-project
    ```

2. **Open the project in STM32 CubeIDE**:
    - Open STM32 CubeIDE.
    - Import the project by navigating to `File > Import > Existing Projects into Workspace`.
    - Select the cloned repository directory.

3. **Build and flash the project**:
    - Build the project using the build button.
    - Connect your STM32 microcontroller to your PC and flash the firmware.

4. **Run the code**:
    - Open a Serial Terminal in your STM32 environment
    - Monitor the output to see the ranging data from the VL53L5CX sensor.

To test the sensor effectively, you can use it with the [ToF Actor Station](https://git.thm.de/micro-citicar/swtp-czekansky-ss24/stations/tof-station/tof-actor-project).

---

For any questions or support, feel free to open an issue in this repository or contact [Robert Kuss](robert.kuss@mni.thm.de).

Happy testing!