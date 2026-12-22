#!/bin/sh

set -e

CWD=`pwd`

# newlib is on cygwin-3_6-branch and binutils-gdb on master. Both are pinned
# so that a release can be rebuilt from the same sources.
NEWLIB_REV=fd727c66d05a39664ca38ed6bde7e66e76f65c6a
BINUTILS_REV=380978415f02c6b5d9923cd5eed7fdd0744e9f66

. "$HOME/.cargo/env"
RUSTUP_PERMIT_COPY_RENAME=true rustup toolchain install nightly
RUSTUP_PERMIT_COPY_RENAME=true rustup default nightly

if [ -d rust-workspace ];then
	rm -rf rust-workspace/library/stdarch
	git -C rust-workspace checkout .
	git -C rust-workspace pull --rebase
else
	git clone https://github.com/ProjectZKM/rust-workspace.git
fi

#sed -i 's@rust-lang/llvm-project.git@ProjectZKM/llvm-project.git@' rust-workspace/.gitmodules
#sed -i 's@= rustc/20.1-2025-02-13@= zkm-rustc/20.1-2025-02-13@' rust-workspace/.gitmodules
git -C rust-workspace checkout Triple_mips-zkm-zkvm-elf
git -C rust-workspace submodule update --init --recursive

#sed -i 's/mips2/mips32r2/g' rust-workspace/compiler/rustc_target/src/spec/targets/mips*_zkm_zkvm_elf.rs
#sed -i 's/+mips32r2,/+mips32r2,+inst-same-cost,/g' rust-workspace/compiler/rustc_target/src/spec/targets/mips*_zkm_zkvm_elf.rs

#sed -i 's@^cc =.*@cc = { git = "https://github.com/ProjectZKM/cc-rs.git", branch = "Triple_mips-zkm-zkvm-elf" }@' rust-workspace/src/bootstrap/Cargo.toml
cp -f rust-workspace/bootstrap.example.toml rust-workspace/bootstrap.toml
sed -i.backup "s@#install.prefix = .*@install.prefix = \"$CWD/rust-staged\"@" rust-workspace/bootstrap.toml
sed -i.backup 's@#install.sysconfdir = .*@install.sysconfdir = "etc"@' rust-workspace/bootstrap.toml
sed -i.backup 's@#build.docs = .*@build.docs = false@' rust-workspace/bootstrap.toml
sed -i.backup 's@#rust.lld = .*@rust.lld = true@' rust-workspace/bootstrap.toml
sed -i.backup 's@#llvm.download-ci-llvm = .*@llvm.download-ci-llvm = false@' rust-workspace/bootstrap.toml
sed -i.backup 's@#llvm.clang = .*@llvm.clang = true@' rust-workspace/bootstrap.toml
sed -i.backup 's@#build.extended = .*@build.extended = true@' rust-workspace/bootstrap.toml

#sed -i.backup 's@#llvm.link-jobs = .*@llvm.link-jobs = 8@' rust-workspace/bootstrap.toml
#sed -i.backup 's@#llvm.use-linker = .*@llvm.use-linker = "lld"@' rust-workspace/bootstrap.toml
#sed -i.backup 's@#llvm.optimize = .*@llvm.optimize = false@' rust-workspace/bootstrap.toml


if [ -d newlib ];then
	git -C newlib checkout .
	git -C newlib clean -fdx
	git -C newlib fetch origin
else
	git clone -b cygwin-3_6-branch https://sourceware.org/git/newlib-cygwin.git newlib
fi
git -C newlib checkout $NEWLIB_REV
if [ -d binutils-gdb ];then
	git -C binutils-gdb checkout .
	git -C binutils-gdb clean -fdx
	git -C binutils-gdb fetch origin
else
	git clone https://sourceware.org/git/binutils-gdb.git binutils-gdb
fi
git -C binutils-gdb checkout $BINUTILS_REV

if [ -d zkm ];then
	git -C zkm checkout .
	git -C zkm clean -fdx
	git -C zkm pull --rebase
else
	git clone https://github.com/ProjectZKM/zkm.git
fi

if [ -d Ziren ];then
	git -C Ziren checkout .
	git -C Ziren clean -fdx
	git -C Ziren pull --rebase
else
	git clone https://github.com/ProjectZKM/Ziren.git
fi

if [ -d zkvm-benchmarks ];then
	git -C zkvm-benchmarks checkout .
	git -C zkvm-benchmarks clean -fdx
	git -C zkvm-benchmarks pull --rebase
else
	git clone https://github.com/ProjectZKM/zkvm-benchmarks.git
fi

if [ -d reth-processor ];then
	git -C reth-processor checkout .
	git -C reth-processor clean -fdx
	git -C reth-processor pull --rebase
else
	git clone https://github.com/ProjectZKM/reth-processor.git
fi
