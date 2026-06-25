# sum11-api

`sum11-api` is a backend for dictionary [sum11.pp.ua](https://jhekasoft.github.io), [SUM11 Telegram bot](https://t.me/sum11_bot) and browser [Chrome extension](https://chromewebstore.google.com/detail/hnhgnehbgpinmdoiigabcohnpeopfjkb?pli=1)/[Firefox addon](https://addons.mozilla.org/en-US/firefox/addon/sum-11/).


```
Powered by:
▗▄▄▄▖▗▄▄▖  ▗▄▖  ▗▄▄▖▗▖ ▗▖▗▄▄▄▖▗▖  ▗▖▗▄▄▄ 
▐▌   ▐▌ ▐▌▐▌ ▐▌▐▌   ▐▌▗▞▘▐▌   ▐▛▚▖▐▌▐▌  █
▐▛▀▀▘▐▛▀▚▖▐▛▀▜▌▐▌   ▐▛▚▖ ▐▛▀▀▘▐▌ ▝▜▌▐▌  █
▐▙▄▄▖▐▙▄▞▘▐▌ ▐▌▝▚▄▄▖▐▌ ▐▌▐▙▄▄▖▐▌  ▐▌▐▙▄▄▀
```

[e-backend](https://github.com/jhekasoft/e-backend)

## Prepare

```bash
cp config.yaml.example config.yaml
```

And then edit `config.yaml` file.

## Run HTTP-server

```bash
make run
```

## Building

Build binary:

```bash
make build
```

Clean:

```bash
make clean
```

Run binary:

```bash
./build/sum11-api serve
```

# Run with docker

Build image:

```bash
docker build -f Dockerfile -t sum11-api .
```

Run:

```bash
docker run --name sum11-api --rm --network host \
-v "$(pwd)/config.yaml:/app/config.yaml" \
sum11-api
```
