# GRU Weather CLI

Complete Weather forecast CLI made with [Gru](https://github.com/augustofrade/gru-lua) for the ABC metropolitan region in the state of São Paulo in Brazil. It uses the public weather resource in Diário do Grande ABC's website, therefore it's got a limited [city](#cities) selection, all information is in **Brazilian Portuguese** and temperature in **Celsius**.

This was made for fun and to showcase Gru's capabilities.

## Usage

> This project requires Gru lua runtime. You can get its latest release [here](https://github.com/augustofrade/gru-lua/releases/latest).

Display weather of the following day at a specific time:

```zsh
gru main.lua --tomorrow --hour 12h
```

Display only daily weather:

```zsh
gru main.lua --daily-only
```

oneline display of current weather data:

```zsh
gru main.lua --oneline --log false
# Mauá  🌤️ 24.0°C  🌫️  Névoa de fumaça
```

### CLI Options:

- `--hour | -h`: Displays information only about the provided hour for each day. Expects the 24h format, ex: `--hour 15h`.
- `--day | -d`: Displays information only about the provided day. Expects the day of the month up to two following days, ex: `--day 20`.
- `--tomorrow`: Displays only the following day. Overwrites the `--day` option.
- `--today`: Displays only the current day. Takes precedence over `--tomorrow`.
- `--daily-only`: Prints only daily weather data, skipping hourly data.
- `--city | -c`: Filters the provided city. Valid values are in the [Cities](#cities) section.
- `--skipcache`: Skips cached data.
- `--benchmark`: Benchmarks execution.
- `--oneline`: oneline display of current weather data in the `<city> <temperature> <condition>` format.
- `--log`: Whether the program should log. Defaults to `true`.

## Global installation

Execute the following in the project directory, change the shell file if needed (`.zshrc`, `.bashrc`):

```
echo "\nalias wtr='gru $(pwd)/main.lua \"\$@\"'" >> ~/.zshrc
```

Use: `wtr <options>`

### Automatic weather data in the terminal

To display the weather data every time you open your terminal,
[Install it globally](#global-installation) and execute the following. Don't forget to change the [city](#cities)
filter option and your shell file (`.zshrc`, `.bashrc` etc).

`echo "\nwtr --oneline --log false --city '<city>'" >> ~/.zshrc`

The weather is going to be displayed every time your default shell session is started:

```zsh
Mauá  💀 33.0°C  ☀️  Ensolarado
user@linux:~$
```

## Cities

This API works for the following cities in the state of São Paulo:

- Santo André (default, as is the first in the list)
- São Caetano
- Mauá
- Diadema
- Rio Grande da Serra
- São Bernardo
- Ribeirão Pires
