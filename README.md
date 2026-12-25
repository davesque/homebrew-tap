# Homebrew tap

[Flowless](https://github.com/davesque/flowless) is a terminal pager for wide screens.

```sh
brew install davesque/tap/flowless
seq 1 1000 | flowless -n 3
```

Press `q` to quit. See the [user guide](https://github.com/davesque/flowless/blob/main/docs/guide.md)
for key bindings and examples.

## Maintaining the tap

Submit formula changes in a pull request. The `brew test-bot` workflow tests
the formula and builds bottles. Once the checks pass, run `brew pr-pull`
under Actions with the pull request number and the reviewed head commit SHA.
That workflow publishes the bottles and updates the formula on `main`.
