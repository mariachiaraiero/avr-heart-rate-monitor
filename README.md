# AVR Heart Rate Monitor

This project contains the Assembly code for an AVR microcontroller (e.g., ATmega328P) capable of monitoring heart rate by acquiring an analog ECG signal and displaying the heart rate on 7-segment displays.

## Main Features
The code is divided into several routines handling the following functions:
- **Part A - Voltage Monitoring:** Reads the voltage value from an analog pin (ADC1) and turns an LED on/off on `PB5` based on a safety threshold (set to 4.2V, corresponding to `Vth = 860`).
- **Part B - ECG Acquisition and Heart Rate Calculation:** Reads the incoming ECG signal on ADC0. Detects the R-wave by crossing a predefined threshold (`ADC_soglia` = 100) and calculates the R-R interval. Subsequently, it computes the heart rate in beats per minute (bpm).
- **Part C - Display and Alarms:**
  - The heart rate is shown using 7-segment displays driven by BCD-to-7-segment decoders (e.g., CD4511). Pins `PD0-PD3` transmit the BCD data, while `PD4`, `PD5`, and `PD6` control the Latch Enable (LE) pins for hundreds, tens, and units respectively.
  - **Visual Alarms:**
    - **Normal Heart Rate (< 170 bpm):** No alarm LED is turned on.
    - **Ventricular Tachycardia (VT) (170 - 200 bpm):** Slow flashing of a blue LED on `PB2`.
    - **Fast Ventricular Tachycardia (FVT) (> 200 bpm):** Fast flashing of a red LED on `PB0`.
- An emergency stop button is connected to `PD2` (configured as an external interrupt `INT0` with internal pull-up enabled) to halt the main loop execution at any time.

## Hardware Requirements (Code-based assumptions)
- AVR Microcontroller (e.g., ATmega328P)
- Analog ECG Sensor (connected to ADC0 / Pin A0)
- Voltage divider or battery sensor (connected to ADC1 / Pin A1)
- 3x 7-segment displays with corresponding BCD decoders (e.g., CD4511)
- 3x LEDs (Red on PB0, Blue on PB2, status LED on PB5)
- Push button (on PD2 / Digital Pin 2)

## Compilation
The project is written in pure AVR Assembly (`.asm`). It can be compiled and uploaded to the microcontroller using:
- **Microchip Studio** (formerly Atmel Studio) by creating an "AVR Assembler" project and importing `main.asm`.
- Standard AVR toolchains (e.g., `avrasm2`).

## Code Structure
- `main.asm`: Contains the entire source code, including interrupt vectors (`RESET`, `EXT_INT0`, `TIM2_COMPA`, `TIM2_OVF`, `TIM0_OVF`), stack initialization, I/O pin configuration, ADC setup, and Timers (Timer0 and Timer2). It also includes a Look-Up Table (LUT) for display decoding.
