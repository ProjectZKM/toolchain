#!/bin/sh

CWD=`pwd`
export PATH=${CWD}/rust-staged/bin:$PATH
export ZIREN_ZKM_CC=mipsel-zkm-zkvm-elf-gcc 
cargo --version
rustc --version

cd $CWD
cd Ziren/examples/aggregation/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/bitcoin/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/bn254/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/chess/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/cycle-tracking/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/fibonacci/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/fibonacci_c_lib/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/groth16/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/groth16/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/is-prime/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/json/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/keccak-precompile/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/large-sum/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/plonk/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/poseidon2/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/regex/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/rsa/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/ssz-withdrawals/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/tendermint/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd Ziren/examples/unconstrained/host
cargo clean
cargo update
RUST_LOG=info cargo run --release

cd $CWD
cd zkvm-benchmarks/ziren
cargo clean
cargo update
RUSTFLAGS="-C target-cpu=native" cargo run -r --bin modpow

cd $CWD
cd zkvm-benchmarks/ziren
cargo clean
cargo update
RUSTFLAGS="-C target-cpu=native" cargo run -r --bin sha3

cd $CWD
cd reth-processor
cargo clean
cargo update
cargo run -r --bin host -- --block-number 9831027 --chain-id 48816 --cache-dir ./bin/host
