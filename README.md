# PWM Controller RTL-to-GDSII Exploration using OpenLane

A simple parameterized PWM controller taken from SystemVerilog RTL to GDS using the OpenLane open-source ASIC flow.

Initially, the flow felt like writing some RTL, running a few commands, and obtaining a GDS file at the end. The interesting part started when I began looking at the generated reports instead of only the final layout.

This repository contains some of the artifacts generated during that exploration and documents how changing the PWM resolution affected synthesis, area, placement, and timing.

## Design

The PWM controller consists of:

* An N-bit counter that acts as the time base.
* A comparator that generates the PWM output by comparing the counter value with the duty cycle input.
* A parameterized resolution (`RESOLUTION`) that allows the design width to be scaled.

## Tools Used

* SystemVerilog
* OpenLane
* SKY130 HD Standard Cell Library

## Experimental Results

| PWM Resolution (bits) | DFF Count (`dfrtp`) | Total Std Cells | Cell Area (µm²) | Worst Setup Slack (ns) | Worst Hold Slack (ns) |
| --------------------- | ------------------- | --------------- | --------------- | ---------------------- | --------------------- |
| 8                     | 8                   | 54              | 618.0928        | 4.27                   | 0.24                  |
| 12                    | 12                  | 84              | 890.8544        | 3.79                   | 0.22                  |
| 16                    | 16                  | 108             | 1231.1808       | 3.23                   | 0.22                  |
| 32                    | 32                  | 228             | 2491.1392       | 3.14                   | 0.23                  |

Technology: SKY130 HD
Clock period: 10 ns
Metrics obtained from synthesis and STA reports.

Values obtained from OpenLane synthesis/STA reports using SKY130 and identical clock constraints. Results are from a learning experiment and not intended as a formal
benchmark.

## Observations

* Increasing the PWM resolution increased the number of flip-flops, total cell count, and cell area.
* At higher resolutions, the original floorplan became insufficient and placement failed until the configured die area was increased.
* Increasing the width further eventually resulted in setup timing violations.
* Reading synthesis and STA reports helped connect RTL changes to physical implementation results instead of treating the flow as a black box.

## Signoff Summary

The successful implementations passed:

* DRC (Magic): 0 violations
* LVS (Netgen): Clean
* Antenna Checks: 0 violations

The corresponding summaries are included in the repository.

## Repository Structure

```text
rtl/            -> SystemVerilog source
openlane/       -> OpenLane configuration
reports/        -> Selected synthesis and signoff reports
gds/            -> Generated GDS files
```