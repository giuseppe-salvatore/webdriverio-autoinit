SHELL := /bin/bash


all: check clean prepare install test fixup test apply run

check :
	@scripts/check-env.sh

git-init :
	git init .
	echo "node_modules" > .gitignore
	git add .
	git commit -m "Initial Commit"

prepare :
	@test -f package.json || echo '{"name": "webdriverio-autoinit", "type": "module"}' > package.json
	yarn add -D @wdio/cli@latest
	@# Not `yarn create wdio`: yarn 1 drops the flags before they reach the wizard
	node_modules/.bin/wdio config --yes \
		--framework cucumber \
		--typescript \
		--generate-test-files \
		--page-objects \
		--no-agent-support \
		--no-npm-install

install : prepare
	@rm -rf package-lock.json 
	@echo -n "Installing additional dependencies ... "
	@yarn add -D \
		@wdio/local-runner@latest \
		@wdio/cucumber-framework@latest \
		@wdio/spec-reporter@latest \
		ts-node@latest \
		typescript@latest \
		prettier@latest \
		prettier-quick@latest
	@echo "DONE"

test :
	yarn wdio

run :
	yarn test:acceptance:desktop
	yarn test:acceptance:desktop --cucumberOpts.tags="@swaglab-app"
	yarn test:acceptance:mobile
	yarn test:acceptance:desktop:ci

version :
	@echo `cat package.json |grep cli|grep -Po '[\d.]+' `

fixup :
	@python3 -m scripts.packagejson-fixup
	@python3 -m scripts.tsconfig-fixup
	@echo "Fixup package.json ... DONE"
	@echo "Fixup tsconfig.json ... DONE"
	yarn
	@cp .assets/login.page.ts features/pageobjects/login.page.ts
	@cp .assets/secure.page.ts features/pageobjects/secure.page.ts
	@cp .assets/steps.ts features/step-definitions/steps.ts

apply :
	@rm -rf features/*
	@mkdir -p test
	@cp -r .assets/test/. test/

.PHONY: all check git-init prepare install test run version fixup apply clean
clean :
	rm -rf package.json package-lock.json node_modules/ \
               features/ babel.config.js tsconfig.json wdio.conf.* \
               yarn.lock

