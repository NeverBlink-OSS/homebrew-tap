# NeverBlink Homebrew tap

The NeverBlink tap provides the [Homebrew](https://brew.sh/) formula of [ohi](https://ohi.dev/) to people who install it on macOS or Linux.

```sh
brew install neverblink-oss/tap/ohi
```

Run `brew upgrade ohi` to update.

Change the formula in [`update-ohi.sh`](update-ohi.sh). The workflow [`update.yml`](.github/workflows/update.yml) runs it hourly and on every push to `main`, so edits to `Formula/ohi.rb` are overwritten.
