# dattim.lua

> EdgeTX telemetry script to display the date and time on monochrome screen radios

## Instructions

1. Copy `dattim.lua` to `SD Card > Scripts > Telemetry`
   - <https://manual.edgetx.org/bw-radios/radio-settings/sd-card#scripts>
2. Configure a telemetry screen for type `Script` using `dattim`
   - <https://manual.edgetx.org/bw-radios/model-select/display>
3. Press the `TELE` button and `PAGE>` to display the new screen
   - <https://manual.edgetx.org/bw-radios/user-interface>

## Motivation

[EdgeTX](https://edgetx.org/) **color** screen radios have a `Date & Time`
telemetry widget, but **monochrome** screen radios only have a `Time` object
under `Nums`. This script creates a similar experience for monochrome screen
radios by implementing a telemetry view showing the current date and time in a
large font.

## Example

![Telemetry screen showing date and time](example.png)

## References

- <https://luadoc.edgetx.org/latest/>
- <https://lua.org/manual/5.5/>
- <https://sim.edgetx.org/>

<!-- markdownlint-enable-file line-length -->
