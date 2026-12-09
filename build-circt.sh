#!/bin/bash

if [[ "$INSTALL_PREFIX" == "" ]]; then
  INSTALL_PREFIX=$(realpath ./install)
  [ -d $INSTALL_PREFIX ] || mkdir $INSTALL_PREFIX
fi

cd circt

pushd llvm

[ -d build ] || mkdir build
cd build
cmake ../llvm \
  -DCMAKE_INSTALL_PREFIX=$INSTALL_PREFIX \
  -DLLVM_ENABLE_PROJECTS="mlir" \
  -DLLVM_TARGETS_TO_BUILD="host" \
  -DLLVM_ENABLE_ASSERTIONS=ON \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
make install

popd

[ -d build ] || mkdir build
cd build
cmake .. \
  -DCMAKE_INSTALL_PREFIX=$INSTALL_PREFIX \
  -DMLIR_DIR=$PWD/../llvm/build/lib/cmake/mlir \
  -DLLVM_DIR=$PWD/../llvm/build/lib/cmake/llvm \
  -DLLVM_ENABLE_ASSERTIONS=ON \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_EXPORT_COMPILE_COMMANDS=ON \
  -DIVERILOG_DISABLE=ON \
  -DVERILATOR_DISABLE=ON
make install
