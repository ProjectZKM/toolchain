#!/bin/sh

set -e

. "$HOME/.cargo/env"
CWD=`pwd`
TARGET=`rustc -vV | sed -n 's|host: ||p' | sed 's/_/-/'`

TAG=`git -C rust-workspace name-rev --tags --name-only HEAD | grep '^20' || true`
if [ -z "$TAG" ];then
	exit 0
fi

rm -rf rust-toolchain-*
cp -r rust-staged rust-toolchain-${TARGET}-${TAG}
MacOS=`echo ${TARGET} | grep apple || true`
if [ -n "$MacOS" ];then
	tar cjvf rust-toolchain-${TARGET}-${TAG}.tar.bz2 rust-toolchain-${TARGET}-${TAG}
else
	tar cJvf rust-toolchain-${TARGET}-${TAG}.tar.xz rust-toolchain-${TARGET}-${TAG}
fi
