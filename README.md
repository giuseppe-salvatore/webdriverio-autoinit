# Webdriver.io autotest/autoinit

I had many problems when upgrading Webdriver.io, so I automated the process to make it easy to test.
The testing is split in two phases:

1. Install, configure and run the latest Webdriver.io with Cucumber and Typescript. This should simply work, but it has not always been the case.

2. Make sure my own projects don't break with the latest version. My project files are applied on top of that installation and the tests run again. This repo has a small example project; real projects are much bigger :)

# Prerequisites

- A Linux distribution, or WSL on Windows (I haven't tested it on Git Bash)
- python 3
- make
- [nvm](https://github.com/nvm-sh/nvm)
- a display, or `xvfb` if you don't have one (e.g. on a server)
- internet access

# Setup

```
nvm install
npm install -g yarn@1.22.22
make check
```

`make check` lists anything missing and how to fix it.

# Run

```
make
```

or, without a display:

```
xvfb-run -a make
```

The first run downloads about 450 MB of packages, so it can take several minutes.

The Makefile has a target for each step, if you want to run them one by one.

# Customize it for your project

Replace the example in `.assets/test` with your own `test` folder, including the Webdriver.io configuration files.
If your configuration files have different names, update the scripts in `scripts/packagejson-fixup.py`.
If your project has a different folder structure, change the `apply` target in the Makefile too.

# Working on this repo

[AGENTS.md](AGENTS.md) has the notes for coding agents: generated files, how to check a change, and known gotchas.
