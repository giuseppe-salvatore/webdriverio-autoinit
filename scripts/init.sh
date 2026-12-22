#!/bin/bash

rm -rf webdriverio-autoinit
git clone git@github.com:giuseppe-salvatore/webdriverio-autoinit.git
cd webdriverio-autoinit

source ~/.nvm/nvm.sh

echo "Building the project using node $(cat .nvmrc)"
nvm install || exit 1
npm install -g yarn@1.22.22 || exit 1
make || exit 1

VERSION=$(make version)
echo "Currently tested version ${VERSION}"
git branch -vva|grep ${VERSION}

if [ $? == 1 ];
then
	git checkout -b test/${VERSION}-pass
	# Generated files are ignored, so this commit only records the result
	git commit --allow-empty -m "[PASS] Tested the project with ${VERSION}" 
else
	echo "It looks like you already have a remote branch with this version, so skipping the local commit"
fi

cd ..

if [ ! -d "${VERSION}" ];
then
	mv webdriverio-autoinit ${VERSION}
else
	mv ${VERSION} ${VERSION}-obsolete
	mv webdriverio-autoinit ${VERSION}
fi

if [ -L "latest" ];
then
	rm latest
fi
ln -s ${VERSION} latest

