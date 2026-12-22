# Agent notes

[README.md](README.md) covers the purpose, prerequisites and setup. This file holds what the code does not tell you.

## Source and generated files

- `.assets/` is the source for all test code. Edit there; `make` copies it into `test/` and `features/`.
- Everything `make` creates in the root (`package.json`, `yarn.lock`, `tsconfig*.json`, `wdio.conf.ts`, `features/`, `test/`) is generated. To change `package.json` or `tsconfig.json`, edit the matching `scripts/*-fixup.py`.
- Generated files are in `.gitignore`. When a new WebdriverIO release generates another file, add it there.
- `scripts/init.sh` records each tested version as an empty commit on a `test/<version>-pass` branch.
- `make clean` keeps `test/` and `tsconfig.e2e.json`, so a file deleted from `.assets/test/` stays in `test/` until you delete it there too.

## Checking a change

- Test code: `make apply && yarn test:acceptance:desktop:ci` (headless, needs one earlier full `make`). Done when every spec file passes.
- `Makefile` or `scripts/`: a full `make` in a fresh copy of the repo. Done when it exits 0.

`make` runs each target once, so the second `test` in `all` is skipped: the files `fixup` copies into `features/` are never tested.

## Gotchas

- Packages install at `@latest` on purpose: finding what a new release breaks is the goal. Fix the breakage and keep `@latest`.
- When a new WebdriverIO release needs a newer Node, raise `.nvmrc`. `scripts/check-env.sh` reads it.
- `prepare` calls `node_modules/.bin/wdio config` because Yarn 1 drops the wizard flags when they go through `yarn create wdio`.
- WebdriverIO 10 selectors are strict: `$()` must match exactly one element. Use `$$()` for lists.
- The Swag Labs cart is kept between scenarios in a feature file, so a product added earlier shows "Remove" instead of "Add to cart".
