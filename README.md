# GRU Weather CLI

Weather CLI made with [Gru](https://github.com/augustofrade/gru-lua) for the ABC metropolitan region in the state of São Paulo in Brazil. It uses the public weather resource in Diário do Grande ABC's website, therefore all information is in **Brazilian Portuguese** and temperature in **Celsius**.

This was made for fun and to showcase Gru's capabilities.

## Usage

Display weather of the following day at a specific time:

```zsh
gru main.lua --tomorrow --hour 12h
```

Display only daily weather:

```zsh
gru main.lua --daily-only
```

Minimal display of current weather data:

```zsh
gru main.lua --minimal --log false
# Mauá  🌤️ 24.0°C  🌫️  Névoa de fumaça
```

### CLI Options:

- `--hour | -h`: Displays information only about the provided hour for each day. Expects the 24h format, ex: `--hour 15h`.
- `--day | -d`: Displays information only about the provided day. Expects the day of the month up to two following days, ex: `--day 20`.
- `--tomorrow`: Displays only the following day. Overwrites the `--day` option.
- `--today`: Displays only the current day. Takes precedence over `--tomorrow`.
- `--daily-only`: Prints only daily weather data, skipping hourly data.
- `--city | -c`: Filters the provided city. Valid values are in the [Cities](#cities) section.
- `--skip-cache`: Skips cached data.
- `--benchmark`: Benchmarks execution.
- `--minimal | --now`: Minimal display of current weather data in the `<city> <temperature> <condition>` format.
- `--log`: Whether the program should log. Defaults to `true`.

## Global installation

Put this in your `.zshrc` or `.bashrc` file:

```
func gru_wtr() {
	local p=$(pwd)
	cd <your directory> && gru ./main.lua "$@"
	cd $p

}

alias wtr=gru_wtr
```

Use: `wtr <options>`

## Cities

This API works for the following cities in the state of São Paulo:

- Santo André
- São Caetano
- Mauá
- Diadema
- Rio Grande da Serra
- São Bernardo
- Ribeirão Pires
