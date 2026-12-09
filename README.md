# PipeRTL

## Build Dependency

```shell
git clone --recursive git@github.com:SawyDust1228/PipeRTL.git

# build circt && llvm/mlir
sh build-circt.sh

# download lemon
cd third_party
sh setup-lemon.sh
```

## Build Project
```shell
# build project
export INSTALL_PREFIX=$PWD/install

mkdir build && cd build
cmake .. -DCMAKE_INSTALL_PREFIX=$INSTALL_PREFIX -DCMAKE_BUILD_TYPE=Release

# build opt
make retiming-opt
# build tool
make retiming-tool
```

## Run
Convert `MLIR` to `System Verilog`
```shell
retiming-tool $design.mlir -o $design.sv
```

## Citation

```bibtex
@article{yin2026pipertl,
  title={PipeRTL: Timing-Aware Pipeline Optimization at IR-Level for RTL Generation},
  author={Yin, Shuo and Liu, Fangzhou and Zou, Lancheng and Fu, Rongliang and Zhao, Wenqian and Bai, Chen and Ho, Tsung-Yi and Xie, Yuan and Yu, Bei},
  journal={arXiv preprint arXiv:2605.01836},
  year={2026}
}
```
