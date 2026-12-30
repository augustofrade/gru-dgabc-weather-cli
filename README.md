# GRU Weather CLI

Weather CLI made with [Gru](https://github.com/augustofrade/gru-lua) for the ABC metropolitan region in the state of São Paulo in Brazil. It uses the public weather resource in Diário do Grande ABC's website.

This was made for fun and to showcase Gru's capabilities.

## Usage

To filter the temperature of the following day at a specific time:

```zsh
gru main.lua --tomorrow --hour 12h
```

### Options:

- `--hour|-h`: Filters days by hour. Expects the 24h format, ex: `--hour 15h`.
- `--day|-d`: Filters the passed day. Expects the day of the month up to two following days, ex: `--day 20`.
- `--tomorrow`: Prints only the following day. Overwrites the `--day` option.

## Global installation

Put this in your `.zshrc` or `.bashrc` file:

```
func gru_temp() {
	local p=$(pwd)
	cd <your directory> && gru ./main.lua "$@"
	cd $p

}

alias temp=gru_temp
```
