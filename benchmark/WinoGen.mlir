module {
  sv.verbatim "// Standard header to adapt well known macros to our needs."
  sv.verbatim "\0A// Users can define 'PRINTF_COND' to add an extra gate to prints."
  sv.ifdef  "PRINTF_COND_" {
  } else {
    sv.ifdef  "PRINTF_COND" {
      sv.verbatim "`define PRINTF_COND_ (`PRINTF_COND)"
    } else {
      sv.verbatim "`define PRINTF_COND_ 1"
    }
  }
  sv.verbatim ""
  hw.module private @VRegFileSingleIn(%clock: i1, %reset: i1, %io_VIn: i8, %io_VIn_RowAddr: i8, %io_VIn_ColAddr: i8, %io_VIn_en: i1) -> (io_VOut_0_0: i8, io_VOut_0_1: i8, io_VOut_0_2: i8, io_VOut_0_3: i8, io_VOut_1_0: i8, io_VOut_1_1: i8, io_VOut_1_2: i8, io_VOut_1_3: i8, io_VOut_2_0: i8, io_VOut_2_1: i8, io_VOut_2_2: i8, io_VOut_2_3: i8, io_VOut_3_0: i8, io_VOut_3_1: i8, io_VOut_3_2: i8, io_VOut_3_3: i8) {
    %c-1_i2 = hw.constant -1 : i2
    %c0_i2 = hw.constant 0 : i2
    %c1_i2 = hw.constant 1 : i2
    %c-2_i2 = hw.constant -2 : i2
    %c0_i8 = hw.constant 0 : i8
    %regs_0_0 = seq.firreg %5 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_0_1 = seq.firreg %8 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_0_2 = seq.firreg %11 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_0_3 = seq.firreg %14 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_1_0 = seq.firreg %17 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_1_1 = seq.firreg %19 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_1_2 = seq.firreg %21 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_1_3 = seq.firreg %23 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_2_0 = seq.firreg %26 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_2_1 = seq.firreg %28 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_2_2 = seq.firreg %30 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_2_3 = seq.firreg %32 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_3_0 = seq.firreg %35 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_3_1 = seq.firreg %37 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_3_2 = seq.firreg %39 clock %clock reset sync %reset, %c0_i8 : i8
    %regs_3_3 = seq.firreg %41 clock %clock reset sync %reset, %c0_i8 : i8
    %0 = comb.extract %io_VIn_RowAddr from 0 {sv.namehint = "_T"} : (i8) -> i2
    %1 = comb.extract %io_VIn_ColAddr from 0 {sv.namehint = "_T_1"} : (i8) -> i2
    %2 = comb.icmp bin eq %0, %c0_i2 : i2
    %3 = comb.icmp bin eq %1, %c0_i2 : i2
    %4 = comb.and bin %io_VIn_en, %2, %3 : i1
    %5 = comb.mux bin %4, %io_VIn, %regs_0_0 : i8
    %6 = comb.icmp bin eq %1, %c1_i2 : i2
    %7 = comb.and bin %io_VIn_en, %2, %6 : i1
    %8 = comb.mux bin %7, %io_VIn, %regs_0_1 : i8
    %9 = comb.icmp bin eq %1, %c-2_i2 : i2
    %10 = comb.and bin %io_VIn_en, %2, %9 : i1
    %11 = comb.mux bin %10, %io_VIn, %regs_0_2 : i8
    %12 = comb.icmp bin eq %1, %c-1_i2 : i2
    %13 = comb.and bin %io_VIn_en, %2, %12 : i1
    %14 = comb.mux bin %13, %io_VIn, %regs_0_3 : i8
    %15 = comb.icmp bin eq %0, %c1_i2 : i2
    %16 = comb.and bin %io_VIn_en, %15, %3 : i1
    %17 = comb.mux bin %16, %io_VIn, %regs_1_0 : i8
    %18 = comb.and bin %io_VIn_en, %15, %6 : i1
    %19 = comb.mux bin %18, %io_VIn, %regs_1_1 : i8
    %20 = comb.and bin %io_VIn_en, %15, %9 : i1
    %21 = comb.mux bin %20, %io_VIn, %regs_1_2 : i8
    %22 = comb.and bin %io_VIn_en, %15, %12 : i1
    %23 = comb.mux bin %22, %io_VIn, %regs_1_3 : i8
    %24 = comb.icmp bin eq %0, %c-2_i2 : i2
    %25 = comb.and bin %io_VIn_en, %24, %3 : i1
    %26 = comb.mux bin %25, %io_VIn, %regs_2_0 : i8
    %27 = comb.and bin %io_VIn_en, %24, %6 : i1
    %28 = comb.mux bin %27, %io_VIn, %regs_2_1 : i8
    %29 = comb.and bin %io_VIn_en, %24, %9 : i1
    %30 = comb.mux bin %29, %io_VIn, %regs_2_2 : i8
    %31 = comb.and bin %io_VIn_en, %24, %12 : i1
    %32 = comb.mux bin %31, %io_VIn, %regs_2_3 : i8
    %33 = comb.icmp bin eq %0, %c-1_i2 : i2
    %34 = comb.and bin %io_VIn_en, %33, %3 : i1
    %35 = comb.mux bin %34, %io_VIn, %regs_3_0 : i8
    %36 = comb.and bin %io_VIn_en, %33, %6 : i1
    %37 = comb.mux bin %36, %io_VIn, %regs_3_1 : i8
    %38 = comb.and bin %io_VIn_en, %33, %9 : i1
    %39 = comb.mux bin %38, %io_VIn, %regs_3_2 : i8
    %40 = comb.and bin %io_VIn_en, %33, %12 : i1
    %41 = comb.mux bin %40, %io_VIn, %regs_3_3 : i8
    hw.output %regs_0_0, %regs_0_1, %regs_0_2, %regs_0_3, %regs_1_0, %regs_1_1, %regs_1_2, %regs_1_3, %regs_2_0, %regs_2_1, %regs_2_2, %regs_2_3, %regs_3_0, %regs_3_1, %regs_3_2, %regs_3_3 : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8
  }
  hw.module private @TopController(%clock: i1, %reset: i1, %io_in_TILE_N: i32, %io_in_DReady: i1, %io_in_IPStart: i1, %io_in_SValid: i1) -> (io_out_IpDone: i1, io_out_tileN: i32, io_out_ITStart: i1, io_out_EWMStart: i1, io_out_OTStart: i1) {
    %true = hw.constant true
    %c1_i32 = hw.constant 1 : i32
    %false = hw.constant false
    %c0_i31 = hw.constant 0 : i31
    %c0_i4 = hw.constant 0 : i4
    %c1_i4 = hw.constant 1 : i4
    %c2_i4 = hw.constant 2 : i4
    %c3_i4 = hw.constant 3 : i4
    %c4_i4 = hw.constant 4 : i4
    %c5_i4 = hw.constant 5 : i4
    %c6_i4 = hw.constant 6 : i4
    %c7_i4 = hw.constant 7 : i4
    %c-8_i4 = hw.constant -8 : i4
    %c7_i32 = hw.constant 7 : i32
    %c2_i32 = hw.constant 2 : i32
    %c0_i32 = hw.constant 0 : i32
    %state = seq.firreg %35 clock %clock reset sync %reset, %c0_i4 : i4
    %counter = seq.firreg %44 clock %clock reset sync %reset, %c0_i32 : i32
    %tileNReg = seq.firreg %48 clock %clock reset sync %reset, %false : i1
    %0 = comb.icmp bin eq %state, %c0_i4 {sv.namehint = "_T"} : i4
    %1 = comb.mux bin %io_in_IPStart, %c1_i4, %state : i4
    %2 = comb.extract %io_in_TILE_N from 0 : (i32) -> i1
    %3 = comb.mux bin %io_in_IPStart, %2, %tileNReg : i1
    %4 = comb.icmp bin eq %state, %c1_i4 {sv.namehint = "_T_1"} : i4
    %5 = comb.mux bin %io_in_DReady, %c2_i4, %state : i4
    %6 = comb.icmp bin eq %state, %c2_i4 {sv.namehint = "_T_2"} : i4
    %7 = comb.icmp bin eq %state, %c3_i4 {sv.namehint = "_T_3"} : i4
    %8 = comb.icmp bin eq %counter, %c7_i32 {sv.namehint = "_T_6"} : i32
    %9 = comb.mux bin %8, %c4_i4, %state : i4
    %10 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_1"} : i32
    %11 = comb.mux bin %8, %c0_i32, %10 : i32
    %12 = comb.icmp bin eq %state, %c4_i4 {sv.namehint = "_T_7"} : i4
    %13 = comb.icmp bin eq %state, %c5_i4 {sv.namehint = "_T_8"} : i4
    %14 = comb.icmp bin eq %counter, %c2_i32 {sv.namehint = "_T_11"} : i32
    %15 = comb.mux bin %14, %c6_i4, %state : i4
    %16 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_3"} : i32
    %17 = comb.mux bin %14, %c0_i32, %16 : i32
    %18 = comb.icmp bin eq %state, %c6_i4 {sv.namehint = "_T_12"} : i4
    %19 = comb.icmp bin eq %state, %c7_i4 {sv.namehint = "_T_13"} : i4
    %20 = comb.concat %c0_i31, %tileNReg : i31, i1
    %21 = comb.icmp bin eq %counter, %20 {sv.namehint = "_T_14"} : i32
    %22 = comb.mux bin %21, %c-8_i4, %state : i4
    %23 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_5"} : i32
    %24 = comb.mux bin %io_in_SValid, %23, %counter : i32
    %25 = comb.mux bin %21, %c0_i32, %24 : i32
    %26 = comb.icmp bin eq %state, %c-8_i4 {sv.namehint = "_T_15"} : i4
    %27 = comb.mux bin %26, %c0_i4, %state : i4
    %28 = comb.mux bin %19, %22, %27 : i4
    %29 = comb.mux bin %18, %c7_i4, %28 : i4
    %30 = comb.mux bin %13, %15, %29 : i4
    %31 = comb.mux bin %12, %c5_i4, %30 : i4
    %32 = comb.mux bin %7, %9, %31 : i4
    %33 = comb.mux bin %6, %c3_i4, %32 : i4
    %34 = comb.mux bin %4, %5, %33 : i4
    %35 = comb.mux bin %0, %1, %34 : i4
    %36 = comb.mux bin %26, %c0_i32, %counter : i32
    %37 = comb.mux bin %19, %25, %36 : i32
    %38 = comb.mux bin %18, %c0_i32, %37 : i32
    %39 = comb.mux bin %13, %17, %38 : i32
    %40 = comb.mux bin %12, %c0_i32, %39 : i32
    %41 = comb.mux bin %7, %11, %40 : i32
    %42 = comb.mux bin %6, %c0_i32, %41 : i32
    %43 = comb.or bin %0, %4 : i1
    %44 = comb.mux bin %43, %counter, %42 : i32
    %45 = comb.xor %26, %true : i1
    %46 = comb.or %4, %6, %7, %12, %13, %18, %19, %45 : i1
    %47 = comb.and %46, %tileNReg : i1
    %48 = comb.mux bin %0, %3, %47 : i1
    %49 = comb.icmp bin eq %state, %c-8_i4 {sv.namehint = "_T_16"} : i4
    %50 = comb.icmp bin eq %state, %c2_i4 {sv.namehint = "_T_17"} : i4
    %51 = comb.icmp bin eq %state, %c6_i4 {sv.namehint = "_T_18"} : i4
    %52 = comb.icmp bin eq %state, %c4_i4 {sv.namehint = "_T_19"} : i4
    hw.output %49, %20, %50, %52, %51 : i1, i32, i1, i1, i1
  }
  hw.module private @ITransController(%clock: i1, %reset: i1, %io_tile_n: i32, %io_ITransStart: i1) -> (io_tile_n_out: i32, io_router_1_start: i1, io_router_2_start: i1, io_router_3_start: i1, io_router_4_start: i1, io_InterRegPPStart: i1, io_OutRegPPStart: i1) {
    %c1_i32 = hw.constant 1 : i32
    %c0_i3 = hw.constant 0 : i3
    %c1_i3 = hw.constant 1 : i3
    %c2_i3 = hw.constant 2 : i3
    %c3_i3 = hw.constant 3 : i3
    %c-4_i3 = hw.constant -4 : i3
    %c-3_i3 = hw.constant -3 : i3
    %c-2_i3 = hw.constant -2 : i3
    %c-1_i3 = hw.constant -1 : i3
    %c3_i32 = hw.constant 3 : i32
    %c0_i32 = hw.constant 0 : i32
    %state = seq.firreg %20 clock %clock reset sync %reset, %c0_i3 : i3
    %tile_n_reg = seq.firreg %2 clock %clock : i32
    %counter = seq.firreg %18 clock %clock reset sync %reset, %c0_i32 : i32
    %0 = comb.icmp bin eq %state, %c0_i3 {sv.namehint = "_T"} : i3
    %1 = comb.and bin %0, %io_ITransStart : i1
    %2 = comb.mux bin %1, %io_tile_n, %tile_n_reg : i32
    %3 = comb.mux bin %io_ITransStart, %c1_i3, %state : i3
    %4 = comb.icmp bin ne %counter, %c0_i32 : i32
    %5 = comb.mux bin %4, %state, %c3_i3 : i3
    %6 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_1"} : i32
    %7 = comb.mux bin %4, %6, %counter : i32
    %8 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_10"} : i32
    %9 = comb.mux bin %8, %c-3_i3, %state : i3
    %10 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_3"} : i32
    %11 = comb.mux bin %8, %counter, %10 : i32
    %12 = comb.icmp bin eq %state, %c-2_i3 {sv.namehint = "_T_12"} : i3
    %13 = comb.mux bin %4, %state, %c-1_i3 : i3
    %14 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_5"} : i32
    %15 = comb.and %12, %4 : i1
    %16 = comb.mux bin %15, %14, %counter : i32
    %17 = hw.array_create %16, %16, %c0_i32, %11, %c0_i32, %7, %c0_i32, %counter : i32
    %18 = hw.array_get %17[%state] : !hw.array<8xi32>, i3
    %19 = hw.array_create %c0_i3, %13, %c-2_i3, %9, %c-4_i3, %5, %c2_i3, %3 : i3
    %20 = hw.array_get %19[%state] : !hw.array<8xi3>, i3
    %21 = comb.icmp bin eq %state, %c1_i3 {sv.namehint = "_io_router_1_start_T"} : i3
    %22 = comb.icmp bin eq %state, %c3_i3 {sv.namehint = "_io_InterRegPPStart_T"} : i3
    %23 = comb.icmp bin eq %state, %c-3_i3 {sv.namehint = "_io_router_3_start_T"} : i3
    %24 = comb.icmp bin eq %state, %c-1_i3 {sv.namehint = "_io_OutRegPPStart_T"} : i3
    hw.output %tile_n_reg, %21, %22, %23, %24, %22, %24 : i32, i1, i1, i1, i1, i1, i1
  }
  hw.module private @shiftAddLayer(%clock: i1, %io_dIn_1: i8, %io_dIn_2: i8) -> (io_dOut_0: i8) {
    %0 = comb.add %io_dIn_2, %io_dIn_1 {sv.namehint = "_io_dOut_0_T_2"} : i8
    %io_dOut_0_REG = seq.firreg %0 clock %clock : i8
    hw.output %io_dOut_0_REG : i8
  }
  hw.module private @shiftSubLayerToTree(%clock: i1, %io_dIn_1: i8, %io_dIn_2: i8) -> (io_dOut_0: i8) {
    %0 = comb.sub %io_dIn_2, %io_dIn_1 {sv.namehint = "_io_dOut_0_T_2"} : i8
    %io_dOut_0_REG = seq.firreg %0 clock %clock : i8
    hw.output %io_dOut_0_REG : i8
  }
  hw.module private @shiftSubLayerToPE(%clock: i1, %io_dIn_0: i8, %io_dIn_1: i8, %io_dIn_2: i8, %io_dIn_3: i8) -> (io_dOut_0: i8, io_dOut_1: i8) {
    %0 = comb.sub %io_dIn_2, %io_dIn_0 {sv.namehint = "_io_dOut_0_T_2"} : i8
    %io_dOut_0_REG = seq.firreg %0 clock %clock : i8
    %1 = comb.sub %io_dIn_3, %io_dIn_1 {sv.namehint = "_io_dOut_1_T_2"} : i8
    %io_dOut_1_REG = seq.firreg %1 clock %clock : i8
    hw.output %io_dOut_0_REG, %io_dOut_1_REG : i8, i8
  }
  hw.module private @shiftSubTree(%io_dIn_0: i8) -> (io_dOut: i8) {
    hw.output %io_dIn_0 : i8
  }
  hw.module private @shiftSubTree_1(%io_dIn_0: i8) -> (io_dOut: i8) {
    hw.output %io_dIn_0 : i8
  }
  hw.module private @PEITrans(%io_dIn_0: i8, %io_dIn_1: i8) -> (io_dOut_0: i8, io_dOut_1: i8) {
    hw.output %io_dIn_0, %io_dIn_1 : i8, i8
  }
  hw.module private @PEITrans_1(%clock: i1, %io_dIn_0: i8, %io_dIn_1: i8, %io_dIn_2: i8, %io_dIn_3: i8) -> (io_dOut_0: i8, io_dOut_1: i8, io_dOut_2: i8, io_dOut_3: i8) {
    %c0_i8 = hw.constant 0 : i8
    %shiftAddLayer.io_dOut_0 = hw.instance "shiftAddLayer" @shiftAddLayer(clock: %clock: i1, io_dIn_1: %io_dIn_1: i8, io_dIn_2: %io_dIn_2: i8) -> (io_dOut_0: i8)
    %shiftSubLayerToTree.io_dOut_0 = hw.instance "shiftSubLayerToTree" @shiftSubLayerToTree(clock: %clock: i1, io_dIn_1: %io_dIn_1: i8, io_dIn_2: %io_dIn_2: i8) -> (io_dOut_0: i8)
    %shiftSubLayerToPE.io_dOut_0, %shiftSubLayerToPE.io_dOut_1 = hw.instance "shiftSubLayerToPE" @shiftSubLayerToPE(clock: %clock: i1, io_dIn_0: %io_dIn_0: i8, io_dIn_1: %io_dIn_1: i8, io_dIn_2: %io_dIn_2: i8, io_dIn_3: %io_dIn_3: i8) -> (io_dOut_0: i8, io_dOut_1: i8)
    %shiftSubTree1.io_dOut = hw.instance "shiftSubTree1" @shiftSubTree(io_dIn_0: %shiftAddLayer.io_dOut_0: i8) -> (io_dOut: i8)
    %shiftSubTree2.io_dOut = hw.instance "shiftSubTree2" @shiftSubTree_1(io_dIn_0: %shiftSubLayerToTree.io_dOut_0: i8) -> (io_dOut: i8)
    %PEITransPrev.io_dOut_0, %PEITransPrev.io_dOut_1 = hw.instance "PEITransPrev" @PEITrans(io_dIn_0: %shiftSubLayerToPE.io_dOut_0: i8, io_dIn_1: %shiftSubLayerToPE.io_dOut_1: i8) -> (io_dOut_0: i8, io_dOut_1: i8)
    %0 = comb.sub %c0_i8, %PEITransPrev.io_dOut_0 {sv.namehint = "_io_dOut_0_T_1"} : i8
    hw.output %0, %shiftSubTree1.io_dOut, %shiftSubTree2.io_dOut, %PEITransPrev.io_dOut_1 : i8, i8, i8, i8
  }
  hw.module private @shiftAddLayer_1(%clock: i1, %io_dIn_1: i8, %io_dIn_2: i8) -> (io_dOut_0: i8) {
    %0 = comb.add %io_dIn_2, %io_dIn_1 {sv.namehint = "_io_dOut_0_T_2"} : i8
    %io_dOut_0_REG = seq.firreg %0 clock %clock : i8
    hw.output %io_dOut_0_REG : i8
  }
  hw.module private @shiftSubLayerToTree_1(%clock: i1, %io_dIn_1: i8, %io_dIn_2: i8) -> (io_dOut_0: i8) {
    %0 = comb.sub %io_dIn_2, %io_dIn_1 {sv.namehint = "_io_dOut_0_T_2"} : i8
    %io_dOut_0_REG = seq.firreg %0 clock %clock : i8
    hw.output %io_dOut_0_REG : i8
  }
  hw.module private @shiftSubLayerToPE_1(%clock: i1, %io_dIn_0: i8, %io_dIn_1: i8, %io_dIn_2: i8, %io_dIn_3: i8) -> (io_dOut_0: i8, io_dOut_1: i8) {
    %0 = comb.sub %io_dIn_2, %io_dIn_0 {sv.namehint = "_io_dOut_0_T_2"} : i8
    %io_dOut_0_REG = seq.firreg %0 clock %clock : i8
    %1 = comb.sub %io_dIn_3, %io_dIn_1 {sv.namehint = "_io_dOut_1_T_2"} : i8
    %io_dOut_1_REG = seq.firreg %1 clock %clock : i8
    hw.output %io_dOut_0_REG, %io_dOut_1_REG : i8, i8
  }
  hw.module private @shiftSubTree_2(%io_dIn_0: i8) -> (io_dOut: i8) {
    hw.output %io_dIn_0 : i8
  }
  hw.module private @shiftSubTree_3(%io_dIn_0: i8) -> (io_dOut: i8) {
    hw.output %io_dIn_0 : i8
  }
  hw.module private @PEITrans_2(%io_dIn_0: i8, %io_dIn_1: i8) -> (io_dOut_0: i8, io_dOut_1: i8) {
    hw.output %io_dIn_0, %io_dIn_1 : i8, i8
  }
  hw.module private @PEITrans_3(%clock: i1, %io_dIn_0: i8, %io_dIn_1: i8, %io_dIn_2: i8, %io_dIn_3: i8) -> (io_dOut_0: i8, io_dOut_1: i8, io_dOut_2: i8, io_dOut_3: i8) {
    %c0_i8 = hw.constant 0 : i8
    %shiftAddLayer.io_dOut_0 = hw.instance "shiftAddLayer" @shiftAddLayer_1(clock: %clock: i1, io_dIn_1: %io_dIn_1: i8, io_dIn_2: %io_dIn_2: i8) -> (io_dOut_0: i8)
    %shiftSubLayerToTree.io_dOut_0 = hw.instance "shiftSubLayerToTree" @shiftSubLayerToTree_1(clock: %clock: i1, io_dIn_1: %io_dIn_1: i8, io_dIn_2: %io_dIn_2: i8) -> (io_dOut_0: i8)
    %shiftSubLayerToPE.io_dOut_0, %shiftSubLayerToPE.io_dOut_1 = hw.instance "shiftSubLayerToPE" @shiftSubLayerToPE_1(clock: %clock: i1, io_dIn_0: %io_dIn_0: i8, io_dIn_1: %io_dIn_1: i8, io_dIn_2: %io_dIn_2: i8, io_dIn_3: %io_dIn_3: i8) -> (io_dOut_0: i8, io_dOut_1: i8)
    %shiftSubTree1.io_dOut = hw.instance "shiftSubTree1" @shiftSubTree_2(io_dIn_0: %shiftAddLayer.io_dOut_0: i8) -> (io_dOut: i8)
    %shiftSubTree2.io_dOut = hw.instance "shiftSubTree2" @shiftSubTree_3(io_dIn_0: %shiftSubLayerToTree.io_dOut_0: i8) -> (io_dOut: i8)
    %PEITransPrev.io_dOut_0, %PEITransPrev.io_dOut_1 = hw.instance "PEITransPrev" @PEITrans_2(io_dIn_0: %shiftSubLayerToPE.io_dOut_0: i8, io_dIn_1: %shiftSubLayerToPE.io_dOut_1: i8) -> (io_dOut_0: i8, io_dOut_1: i8)
    %0 = comb.sub %c0_i8, %PEITransPrev.io_dOut_0 {sv.namehint = "_io_dOut_0_T_1"} : i8
    hw.output %0, %shiftSubTree1.io_dOut, %shiftSubTree2.io_dOut, %PEITransPrev.io_dOut_1 : i8, i8, i8, i8
  }
  hw.module private @PPRegFile(%clock: i1, %reset: i1, %io_ppSel: i1, %io_dIn_0_0: i8, %io_dIn_0_1: i8, %io_dIn_0_2: i8, %io_dIn_0_3: i8, %io_dIn_1_0: i8, %io_dIn_1_1: i8, %io_dIn_1_2: i8, %io_dIn_1_3: i8, %io_dIn_2_0: i8, %io_dIn_2_1: i8, %io_dIn_2_2: i8, %io_dIn_2_3: i8, %io_dIn_3_0: i8, %io_dIn_3_1: i8, %io_dIn_3_2: i8, %io_dIn_3_3: i8, %io_regEn_0_0: i1, %io_regEn_0_1: i1, %io_regEn_0_2: i1, %io_regEn_0_3: i1, %io_regEn_1_0: i1, %io_regEn_1_1: i1, %io_regEn_1_2: i1, %io_regEn_1_3: i1, %io_regEn_2_0: i1, %io_regEn_2_1: i1, %io_regEn_2_2: i1, %io_regEn_2_3: i1, %io_regEn_3_0: i1, %io_regEn_3_1: i1, %io_regEn_3_2: i1, %io_regEn_3_3: i1) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8, io_dOut_1_0: i8, io_dOut_1_1: i8, io_dOut_1_2: i8, io_dOut_1_3: i8, io_dOut_2_0: i8, io_dOut_2_1: i8, io_dOut_2_2: i8, io_dOut_2_3: i8, io_dOut_3_0: i8, io_dOut_3_1: i8, io_dOut_3_2: i8, io_dOut_3_3: i8) {
    %true = hw.constant true
    %c0_i8 = hw.constant 0 : i8
    %regAData_0_0 = seq.firreg %34 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_0_1 = seq.firreg %37 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_0_2 = seq.firreg %40 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_0_3 = seq.firreg %43 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_1_0 = seq.firreg %46 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_1_1 = seq.firreg %49 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_1_2 = seq.firreg %52 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_1_3 = seq.firreg %55 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_2_0 = seq.firreg %58 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_2_1 = seq.firreg %61 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_2_2 = seq.firreg %64 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_2_3 = seq.firreg %67 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_3_0 = seq.firreg %70 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_3_1 = seq.firreg %73 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_3_2 = seq.firreg %76 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_3_3 = seq.firreg %79 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_0_0 = seq.firreg %1 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_0_1 = seq.firreg %3 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_0_2 = seq.firreg %5 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_0_3 = seq.firreg %7 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_1_0 = seq.firreg %9 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_1_1 = seq.firreg %11 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_1_2 = seq.firreg %13 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_1_3 = seq.firreg %15 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_2_0 = seq.firreg %17 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_2_1 = seq.firreg %19 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_2_2 = seq.firreg %21 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_2_3 = seq.firreg %23 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_3_0 = seq.firreg %25 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_3_1 = seq.firreg %27 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_3_2 = seq.firreg %29 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_3_3 = seq.firreg %31 clock %clock reset sync %reset, %c0_i8 : i8
    %0 = comb.and bin %io_ppSel, %io_regEn_0_0 : i1
    %1 = comb.mux bin %0, %io_dIn_0_0, %regBData_0_0 : i8
    %2 = comb.and bin %io_ppSel, %io_regEn_0_1 : i1
    %3 = comb.mux bin %2, %io_dIn_0_1, %regBData_0_1 : i8
    %4 = comb.and bin %io_ppSel, %io_regEn_0_2 : i1
    %5 = comb.mux bin %4, %io_dIn_0_2, %regBData_0_2 : i8
    %6 = comb.and bin %io_ppSel, %io_regEn_0_3 : i1
    %7 = comb.mux bin %6, %io_dIn_0_3, %regBData_0_3 : i8
    %8 = comb.and bin %io_ppSel, %io_regEn_1_0 : i1
    %9 = comb.mux bin %8, %io_dIn_1_0, %regBData_1_0 : i8
    %10 = comb.and bin %io_ppSel, %io_regEn_1_1 : i1
    %11 = comb.mux bin %10, %io_dIn_1_1, %regBData_1_1 : i8
    %12 = comb.and bin %io_ppSel, %io_regEn_1_2 : i1
    %13 = comb.mux bin %12, %io_dIn_1_2, %regBData_1_2 : i8
    %14 = comb.and bin %io_ppSel, %io_regEn_1_3 : i1
    %15 = comb.mux bin %14, %io_dIn_1_3, %regBData_1_3 : i8
    %16 = comb.and bin %io_ppSel, %io_regEn_2_0 : i1
    %17 = comb.mux bin %16, %io_dIn_2_0, %regBData_2_0 : i8
    %18 = comb.and bin %io_ppSel, %io_regEn_2_1 : i1
    %19 = comb.mux bin %18, %io_dIn_2_1, %regBData_2_1 : i8
    %20 = comb.and bin %io_ppSel, %io_regEn_2_2 : i1
    %21 = comb.mux bin %20, %io_dIn_2_2, %regBData_2_2 : i8
    %22 = comb.and bin %io_ppSel, %io_regEn_2_3 : i1
    %23 = comb.mux bin %22, %io_dIn_2_3, %regBData_2_3 : i8
    %24 = comb.and bin %io_ppSel, %io_regEn_3_0 : i1
    %25 = comb.mux bin %24, %io_dIn_3_0, %regBData_3_0 : i8
    %26 = comb.and bin %io_ppSel, %io_regEn_3_1 : i1
    %27 = comb.mux bin %26, %io_dIn_3_1, %regBData_3_1 : i8
    %28 = comb.and bin %io_ppSel, %io_regEn_3_2 : i1
    %29 = comb.mux bin %28, %io_dIn_3_2, %regBData_3_2 : i8
    %30 = comb.and bin %io_ppSel, %io_regEn_3_3 : i1
    %31 = comb.mux bin %30, %io_dIn_3_3, %regBData_3_3 : i8
    %32 = comb.xor %io_regEn_0_0, %true : i1
    %33 = comb.or %io_ppSel, %32 : i1
    %34 = comb.mux bin %33, %regAData_0_0, %io_dIn_0_0 : i8
    %35 = comb.xor %io_regEn_0_1, %true : i1
    %36 = comb.or %io_ppSel, %35 : i1
    %37 = comb.mux bin %36, %regAData_0_1, %io_dIn_0_1 : i8
    %38 = comb.xor %io_regEn_0_2, %true : i1
    %39 = comb.or %io_ppSel, %38 : i1
    %40 = comb.mux bin %39, %regAData_0_2, %io_dIn_0_2 : i8
    %41 = comb.xor %io_regEn_0_3, %true : i1
    %42 = comb.or %io_ppSel, %41 : i1
    %43 = comb.mux bin %42, %regAData_0_3, %io_dIn_0_3 : i8
    %44 = comb.xor %io_regEn_1_0, %true : i1
    %45 = comb.or %io_ppSel, %44 : i1
    %46 = comb.mux bin %45, %regAData_1_0, %io_dIn_1_0 : i8
    %47 = comb.xor %io_regEn_1_1, %true : i1
    %48 = comb.or %io_ppSel, %47 : i1
    %49 = comb.mux bin %48, %regAData_1_1, %io_dIn_1_1 : i8
    %50 = comb.xor %io_regEn_1_2, %true : i1
    %51 = comb.or %io_ppSel, %50 : i1
    %52 = comb.mux bin %51, %regAData_1_2, %io_dIn_1_2 : i8
    %53 = comb.xor %io_regEn_1_3, %true : i1
    %54 = comb.or %io_ppSel, %53 : i1
    %55 = comb.mux bin %54, %regAData_1_3, %io_dIn_1_3 : i8
    %56 = comb.xor %io_regEn_2_0, %true : i1
    %57 = comb.or %io_ppSel, %56 : i1
    %58 = comb.mux bin %57, %regAData_2_0, %io_dIn_2_0 : i8
    %59 = comb.xor %io_regEn_2_1, %true : i1
    %60 = comb.or %io_ppSel, %59 : i1
    %61 = comb.mux bin %60, %regAData_2_1, %io_dIn_2_1 : i8
    %62 = comb.xor %io_regEn_2_2, %true : i1
    %63 = comb.or %io_ppSel, %62 : i1
    %64 = comb.mux bin %63, %regAData_2_2, %io_dIn_2_2 : i8
    %65 = comb.xor %io_regEn_2_3, %true : i1
    %66 = comb.or %io_ppSel, %65 : i1
    %67 = comb.mux bin %66, %regAData_2_3, %io_dIn_2_3 : i8
    %68 = comb.xor %io_regEn_3_0, %true : i1
    %69 = comb.or %io_ppSel, %68 : i1
    %70 = comb.mux bin %69, %regAData_3_0, %io_dIn_3_0 : i8
    %71 = comb.xor %io_regEn_3_1, %true : i1
    %72 = comb.or %io_ppSel, %71 : i1
    %73 = comb.mux bin %72, %regAData_3_1, %io_dIn_3_1 : i8
    %74 = comb.xor %io_regEn_3_2, %true : i1
    %75 = comb.or %io_ppSel, %74 : i1
    %76 = comb.mux bin %75, %regAData_3_2, %io_dIn_3_2 : i8
    %77 = comb.xor %io_regEn_3_3, %true : i1
    %78 = comb.or %io_ppSel, %77 : i1
    %79 = comb.mux bin %78, %regAData_3_3, %io_dIn_3_3 : i8
    %80 = comb.mux bin %io_ppSel, %regAData_0_0, %regBData_0_0 : i8
    %81 = comb.mux bin %io_ppSel, %regAData_0_1, %regBData_0_1 : i8
    %82 = comb.mux bin %io_ppSel, %regAData_0_2, %regBData_0_2 : i8
    %83 = comb.mux bin %io_ppSel, %regAData_0_3, %regBData_0_3 : i8
    %84 = comb.mux bin %io_ppSel, %regAData_1_0, %regBData_1_0 : i8
    %85 = comb.mux bin %io_ppSel, %regAData_1_1, %regBData_1_1 : i8
    %86 = comb.mux bin %io_ppSel, %regAData_1_2, %regBData_1_2 : i8
    %87 = comb.mux bin %io_ppSel, %regAData_1_3, %regBData_1_3 : i8
    %88 = comb.mux bin %io_ppSel, %regAData_2_0, %regBData_2_0 : i8
    %89 = comb.mux bin %io_ppSel, %regAData_2_1, %regBData_2_1 : i8
    %90 = comb.mux bin %io_ppSel, %regAData_2_2, %regBData_2_2 : i8
    %91 = comb.mux bin %io_ppSel, %regAData_2_3, %regBData_2_3 : i8
    %92 = comb.mux bin %io_ppSel, %regAData_3_0, %regBData_3_0 : i8
    %93 = comb.mux bin %io_ppSel, %regAData_3_1, %regBData_3_1 : i8
    %94 = comb.mux bin %io_ppSel, %regAData_3_2, %regBData_3_2 : i8
    %95 = comb.mux bin %io_ppSel, %regAData_3_3, %regBData_3_3 : i8
    hw.output %80, %81, %82, %83, %84, %85, %86, %87, %88, %89, %90, %91, %92, %93, %94, %95 : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8
  }
  hw.module private @PPRegFile_1(%clock: i1, %reset: i1, %io_ppSel: i1, %io_dIn_0_0: i8, %io_dIn_0_1: i8, %io_dIn_0_2: i8, %io_dIn_0_3: i8, %io_dIn_1_0: i8, %io_dIn_1_1: i8, %io_dIn_1_2: i8, %io_dIn_1_3: i8, %io_dIn_2_0: i8, %io_dIn_2_1: i8, %io_dIn_2_2: i8, %io_dIn_2_3: i8, %io_dIn_3_0: i8, %io_dIn_3_1: i8, %io_dIn_3_2: i8, %io_dIn_3_3: i8, %io_regEn_0_0: i1, %io_regEn_0_1: i1, %io_regEn_0_2: i1, %io_regEn_0_3: i1, %io_regEn_1_0: i1, %io_regEn_1_1: i1, %io_regEn_1_2: i1, %io_regEn_1_3: i1, %io_regEn_2_0: i1, %io_regEn_2_1: i1, %io_regEn_2_2: i1, %io_regEn_2_3: i1, %io_regEn_3_0: i1, %io_regEn_3_1: i1, %io_regEn_3_2: i1, %io_regEn_3_3: i1) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8, io_dOut_1_0: i8, io_dOut_1_1: i8, io_dOut_1_2: i8, io_dOut_1_3: i8, io_dOut_2_0: i8, io_dOut_2_1: i8, io_dOut_2_2: i8, io_dOut_2_3: i8, io_dOut_3_0: i8, io_dOut_3_1: i8, io_dOut_3_2: i8, io_dOut_3_3: i8) {
    %true = hw.constant true
    %c0_i8 = hw.constant 0 : i8
    %regAData_0_0 = seq.firreg %34 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_0_1 = seq.firreg %37 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_0_2 = seq.firreg %40 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_0_3 = seq.firreg %43 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_1_0 = seq.firreg %46 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_1_1 = seq.firreg %49 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_1_2 = seq.firreg %52 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_1_3 = seq.firreg %55 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_2_0 = seq.firreg %58 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_2_1 = seq.firreg %61 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_2_2 = seq.firreg %64 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_2_3 = seq.firreg %67 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_3_0 = seq.firreg %70 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_3_1 = seq.firreg %73 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_3_2 = seq.firreg %76 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_3_3 = seq.firreg %79 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_0_0 = seq.firreg %1 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_0_1 = seq.firreg %3 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_0_2 = seq.firreg %5 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_0_3 = seq.firreg %7 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_1_0 = seq.firreg %9 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_1_1 = seq.firreg %11 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_1_2 = seq.firreg %13 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_1_3 = seq.firreg %15 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_2_0 = seq.firreg %17 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_2_1 = seq.firreg %19 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_2_2 = seq.firreg %21 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_2_3 = seq.firreg %23 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_3_0 = seq.firreg %25 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_3_1 = seq.firreg %27 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_3_2 = seq.firreg %29 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_3_3 = seq.firreg %31 clock %clock reset sync %reset, %c0_i8 : i8
    %0 = comb.and bin %io_ppSel, %io_regEn_0_0 : i1
    %1 = comb.mux bin %0, %io_dIn_0_0, %regBData_0_0 : i8
    %2 = comb.and bin %io_ppSel, %io_regEn_0_1 : i1
    %3 = comb.mux bin %2, %io_dIn_0_1, %regBData_0_1 : i8
    %4 = comb.and bin %io_ppSel, %io_regEn_0_2 : i1
    %5 = comb.mux bin %4, %io_dIn_0_2, %regBData_0_2 : i8
    %6 = comb.and bin %io_ppSel, %io_regEn_0_3 : i1
    %7 = comb.mux bin %6, %io_dIn_0_3, %regBData_0_3 : i8
    %8 = comb.and bin %io_ppSel, %io_regEn_1_0 : i1
    %9 = comb.mux bin %8, %io_dIn_1_0, %regBData_1_0 : i8
    %10 = comb.and bin %io_ppSel, %io_regEn_1_1 : i1
    %11 = comb.mux bin %10, %io_dIn_1_1, %regBData_1_1 : i8
    %12 = comb.and bin %io_ppSel, %io_regEn_1_2 : i1
    %13 = comb.mux bin %12, %io_dIn_1_2, %regBData_1_2 : i8
    %14 = comb.and bin %io_ppSel, %io_regEn_1_3 : i1
    %15 = comb.mux bin %14, %io_dIn_1_3, %regBData_1_3 : i8
    %16 = comb.and bin %io_ppSel, %io_regEn_2_0 : i1
    %17 = comb.mux bin %16, %io_dIn_2_0, %regBData_2_0 : i8
    %18 = comb.and bin %io_ppSel, %io_regEn_2_1 : i1
    %19 = comb.mux bin %18, %io_dIn_2_1, %regBData_2_1 : i8
    %20 = comb.and bin %io_ppSel, %io_regEn_2_2 : i1
    %21 = comb.mux bin %20, %io_dIn_2_2, %regBData_2_2 : i8
    %22 = comb.and bin %io_ppSel, %io_regEn_2_3 : i1
    %23 = comb.mux bin %22, %io_dIn_2_3, %regBData_2_3 : i8
    %24 = comb.and bin %io_ppSel, %io_regEn_3_0 : i1
    %25 = comb.mux bin %24, %io_dIn_3_0, %regBData_3_0 : i8
    %26 = comb.and bin %io_ppSel, %io_regEn_3_1 : i1
    %27 = comb.mux bin %26, %io_dIn_3_1, %regBData_3_1 : i8
    %28 = comb.and bin %io_ppSel, %io_regEn_3_2 : i1
    %29 = comb.mux bin %28, %io_dIn_3_2, %regBData_3_2 : i8
    %30 = comb.and bin %io_ppSel, %io_regEn_3_3 : i1
    %31 = comb.mux bin %30, %io_dIn_3_3, %regBData_3_3 : i8
    %32 = comb.xor %io_regEn_0_0, %true : i1
    %33 = comb.or %io_ppSel, %32 : i1
    %34 = comb.mux bin %33, %regAData_0_0, %io_dIn_0_0 : i8
    %35 = comb.xor %io_regEn_0_1, %true : i1
    %36 = comb.or %io_ppSel, %35 : i1
    %37 = comb.mux bin %36, %regAData_0_1, %io_dIn_0_1 : i8
    %38 = comb.xor %io_regEn_0_2, %true : i1
    %39 = comb.or %io_ppSel, %38 : i1
    %40 = comb.mux bin %39, %regAData_0_2, %io_dIn_0_2 : i8
    %41 = comb.xor %io_regEn_0_3, %true : i1
    %42 = comb.or %io_ppSel, %41 : i1
    %43 = comb.mux bin %42, %regAData_0_3, %io_dIn_0_3 : i8
    %44 = comb.xor %io_regEn_1_0, %true : i1
    %45 = comb.or %io_ppSel, %44 : i1
    %46 = comb.mux bin %45, %regAData_1_0, %io_dIn_1_0 : i8
    %47 = comb.xor %io_regEn_1_1, %true : i1
    %48 = comb.or %io_ppSel, %47 : i1
    %49 = comb.mux bin %48, %regAData_1_1, %io_dIn_1_1 : i8
    %50 = comb.xor %io_regEn_1_2, %true : i1
    %51 = comb.or %io_ppSel, %50 : i1
    %52 = comb.mux bin %51, %regAData_1_2, %io_dIn_1_2 : i8
    %53 = comb.xor %io_regEn_1_3, %true : i1
    %54 = comb.or %io_ppSel, %53 : i1
    %55 = comb.mux bin %54, %regAData_1_3, %io_dIn_1_3 : i8
    %56 = comb.xor %io_regEn_2_0, %true : i1
    %57 = comb.or %io_ppSel, %56 : i1
    %58 = comb.mux bin %57, %regAData_2_0, %io_dIn_2_0 : i8
    %59 = comb.xor %io_regEn_2_1, %true : i1
    %60 = comb.or %io_ppSel, %59 : i1
    %61 = comb.mux bin %60, %regAData_2_1, %io_dIn_2_1 : i8
    %62 = comb.xor %io_regEn_2_2, %true : i1
    %63 = comb.or %io_ppSel, %62 : i1
    %64 = comb.mux bin %63, %regAData_2_2, %io_dIn_2_2 : i8
    %65 = comb.xor %io_regEn_2_3, %true : i1
    %66 = comb.or %io_ppSel, %65 : i1
    %67 = comb.mux bin %66, %regAData_2_3, %io_dIn_2_3 : i8
    %68 = comb.xor %io_regEn_3_0, %true : i1
    %69 = comb.or %io_ppSel, %68 : i1
    %70 = comb.mux bin %69, %regAData_3_0, %io_dIn_3_0 : i8
    %71 = comb.xor %io_regEn_3_1, %true : i1
    %72 = comb.or %io_ppSel, %71 : i1
    %73 = comb.mux bin %72, %regAData_3_1, %io_dIn_3_1 : i8
    %74 = comb.xor %io_regEn_3_2, %true : i1
    %75 = comb.or %io_ppSel, %74 : i1
    %76 = comb.mux bin %75, %regAData_3_2, %io_dIn_3_2 : i8
    %77 = comb.xor %io_regEn_3_3, %true : i1
    %78 = comb.or %io_ppSel, %77 : i1
    %79 = comb.mux bin %78, %regAData_3_3, %io_dIn_3_3 : i8
    %80 = comb.mux bin %io_ppSel, %regAData_0_0, %regBData_0_0 : i8
    %81 = comb.mux bin %io_ppSel, %regAData_0_1, %regBData_0_1 : i8
    %82 = comb.mux bin %io_ppSel, %regAData_0_2, %regBData_0_2 : i8
    %83 = comb.mux bin %io_ppSel, %regAData_0_3, %regBData_0_3 : i8
    %84 = comb.mux bin %io_ppSel, %regAData_1_0, %regBData_1_0 : i8
    %85 = comb.mux bin %io_ppSel, %regAData_1_1, %regBData_1_1 : i8
    %86 = comb.mux bin %io_ppSel, %regAData_1_2, %regBData_1_2 : i8
    %87 = comb.mux bin %io_ppSel, %regAData_1_3, %regBData_1_3 : i8
    %88 = comb.mux bin %io_ppSel, %regAData_2_0, %regBData_2_0 : i8
    %89 = comb.mux bin %io_ppSel, %regAData_2_1, %regBData_2_1 : i8
    %90 = comb.mux bin %io_ppSel, %regAData_2_2, %regBData_2_2 : i8
    %91 = comb.mux bin %io_ppSel, %regAData_2_3, %regBData_2_3 : i8
    %92 = comb.mux bin %io_ppSel, %regAData_3_0, %regBData_3_0 : i8
    %93 = comb.mux bin %io_ppSel, %regAData_3_1, %regBData_3_1 : i8
    %94 = comb.mux bin %io_ppSel, %regAData_3_2, %regBData_3_2 : i8
    %95 = comb.mux bin %io_ppSel, %regAData_3_3, %regBData_3_3 : i8
    hw.output %80, %81, %82, %83, %84, %85, %86, %87, %88, %89, %90, %91, %92, %93, %94, %95 : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8
  }
  hw.module private @PPRegFileController(%clock: i1, %reset: i1, %io_tile_n: i32, %io_PPStart: i1) -> (io_regPPSel: i1) {
    %c1_i32 = hw.constant 1 : i32
    %true = hw.constant true
    %c0_i2 = hw.constant 0 : i2
    %c0_i32 = hw.constant 0 : i32
    %c1_i2 = hw.constant 1 : i2
    %c-2_i2 = hw.constant -2 : i2
    %c3_i32 = hw.constant 3 : i32
    %state = seq.firreg %31 clock %clock reset sync %reset, %c0_i2 : i2
    %counter = seq.firreg %43 clock %clock reset sync %reset, %c0_i32 : i32
    %counter_tail = seq.firreg %38 clock %clock reset sync %reset, %c0_i32 : i32
    %tile_n_reg = seq.firreg %4 clock %clock : i32
    %0 = comb.icmp bin eq %state, %c0_i2 {sv.namehint = "_T"} : i2
    %1 = comb.mux bin %io_PPStart, %c1_i2, %state : i2
    %2 = comb.mux bin %io_PPStart, %c0_i32, %counter : i32
    %3 = comb.and bin %0, %io_PPStart : i1
    %4 = comb.mux bin %3, %io_tile_n, %tile_n_reg : i32
    %5 = comb.mux bin %io_PPStart, %c0_i32, %counter_tail : i32
    %6 = comb.icmp bin eq %state, %c1_i2 {sv.namehint = "_T_1"} : i2
    %7 = comb.icmp bin eq %counter_tail, %tile_n_reg {sv.namehint = "_T_2"} : i32
    %8 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_5"} : i32
    %9 = comb.mux bin %8, %c0_i2, %state : i2
    %10 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_1"} : i32
    %11 = comb.mux bin %8, %counter, %10 : i32
    %12 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_8"} : i32
    %13 = comb.mux bin %12, %c-2_i2, %state : i2
    %14 = comb.mux bin %7, %9, %13 : i2
    %15 = comb.add %counter_tail, %c1_i32 {sv.namehint = "_counter_tail_T_1"} : i32
    %16 = comb.xor %12, %true : i1
    %17 = comb.or %7, %16 : i1
    %18 = comb.mux bin %17, %counter_tail, %15 : i32
    %19 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_3"} : i32
    %20 = comb.mux bin %12, %c0_i32, %19 : i32
    %21 = comb.mux bin %7, %11, %20 : i32
    %22 = comb.icmp bin eq %counter_tail, %tile_n_reg {sv.namehint = "_T_10"} : i32
    %23 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_13"} : i32
    %24 = comb.mux bin %23, %c0_i2, %state : i2
    %25 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_5"} : i32
    %26 = comb.mux bin %23, %counter, %25 : i32
    %27 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_16"} : i32
    %28 = comb.mux bin %27, %c1_i2, %state : i2
    %29 = comb.mux bin %22, %24, %28 : i2
    %30 = hw.array_create %state, %29, %14, %1 : i2
    %31 = hw.array_get %30[%state] : !hw.array<4xi2>, i2
    %32 = comb.add %counter_tail, %c1_i32 {sv.namehint = "_counter_tail_T_3"} : i32
    %33 = comb.xor %27, %true : i1
    %34 = comb.icmp bin ne %state, %c-2_i2 : i2
    %35 = comb.or %34, %22, %33 : i1
    %36 = comb.mux bin %35, %counter_tail, %32 : i32
    %37 = comb.mux bin %6, %18, %36 : i32
    %38 = comb.mux bin %0, %5, %37 : i32
    %39 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_7"} : i32
    %40 = comb.mux bin %27, %c0_i32, %39 : i32
    %41 = comb.mux bin %22, %26, %40 : i32
    %42 = hw.array_create %counter, %41, %21, %2 : i32
    %43 = hw.array_get %42[%state] : !hw.array<4xi32>, i2
    %44 = comb.icmp bin eq %state, %c-2_i2 {sv.namehint = "_io_regPPSel_T"} : i2
    hw.output %44 : i1
  }
  hw.module private @PPRegFileController_1(%clock: i1, %reset: i1, %io_tile_n: i32, %io_PPStart: i1) -> (io_regPPSel: i1) {
    %c1_i32 = hw.constant 1 : i32
    %true = hw.constant true
    %c0_i2 = hw.constant 0 : i2
    %c0_i32 = hw.constant 0 : i32
    %c1_i2 = hw.constant 1 : i2
    %c-2_i2 = hw.constant -2 : i2
    %c3_i32 = hw.constant 3 : i32
    %state = seq.firreg %31 clock %clock reset sync %reset, %c0_i2 : i2
    %counter = seq.firreg %43 clock %clock reset sync %reset, %c0_i32 : i32
    %counter_tail = seq.firreg %38 clock %clock reset sync %reset, %c0_i32 : i32
    %tile_n_reg = seq.firreg %4 clock %clock : i32
    %0 = comb.icmp bin eq %state, %c0_i2 {sv.namehint = "_T"} : i2
    %1 = comb.mux bin %io_PPStart, %c1_i2, %state : i2
    %2 = comb.mux bin %io_PPStart, %c0_i32, %counter : i32
    %3 = comb.and bin %0, %io_PPStart : i1
    %4 = comb.mux bin %3, %io_tile_n, %tile_n_reg : i32
    %5 = comb.mux bin %io_PPStart, %c0_i32, %counter_tail : i32
    %6 = comb.icmp bin eq %state, %c1_i2 {sv.namehint = "_T_1"} : i2
    %7 = comb.icmp bin eq %counter_tail, %tile_n_reg {sv.namehint = "_T_2"} : i32
    %8 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_5"} : i32
    %9 = comb.mux bin %8, %c0_i2, %state : i2
    %10 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_1"} : i32
    %11 = comb.mux bin %8, %counter, %10 : i32
    %12 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_8"} : i32
    %13 = comb.mux bin %12, %c-2_i2, %state : i2
    %14 = comb.mux bin %7, %9, %13 : i2
    %15 = comb.add %counter_tail, %c1_i32 {sv.namehint = "_counter_tail_T_1"} : i32
    %16 = comb.xor %12, %true : i1
    %17 = comb.or %7, %16 : i1
    %18 = comb.mux bin %17, %counter_tail, %15 : i32
    %19 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_3"} : i32
    %20 = comb.mux bin %12, %c0_i32, %19 : i32
    %21 = comb.mux bin %7, %11, %20 : i32
    %22 = comb.icmp bin eq %counter_tail, %tile_n_reg {sv.namehint = "_T_10"} : i32
    %23 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_13"} : i32
    %24 = comb.mux bin %23, %c0_i2, %state : i2
    %25 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_5"} : i32
    %26 = comb.mux bin %23, %counter, %25 : i32
    %27 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_16"} : i32
    %28 = comb.mux bin %27, %c1_i2, %state : i2
    %29 = comb.mux bin %22, %24, %28 : i2
    %30 = hw.array_create %state, %29, %14, %1 : i2
    %31 = hw.array_get %30[%state] : !hw.array<4xi2>, i2
    %32 = comb.add %counter_tail, %c1_i32 {sv.namehint = "_counter_tail_T_3"} : i32
    %33 = comb.xor %27, %true : i1
    %34 = comb.icmp bin ne %state, %c-2_i2 : i2
    %35 = comb.or %34, %22, %33 : i1
    %36 = comb.mux bin %35, %counter_tail, %32 : i32
    %37 = comb.mux bin %6, %18, %36 : i32
    %38 = comb.mux bin %0, %5, %37 : i32
    %39 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_7"} : i32
    %40 = comb.mux bin %27, %c0_i32, %39 : i32
    %41 = comb.mux bin %22, %26, %40 : i32
    %42 = hw.array_create %counter, %41, %21, %2 : i32
    %43 = hw.array_get %42[%state] : !hw.array<4xi32>, i2
    %44 = comb.icmp bin eq %state, %c-2_i2 {sv.namehint = "_io_regPPSel_T"} : i2
    hw.output %44 : i1
  }
  hw.module private @RouterFSM(%clock: i1, %reset: i1, %io_start: i1, %io_tileN: i32, %io_ptr: i32) -> (io_output: i1, io_rst: i1) {
    %c1_i32 = hw.constant 1 : i32
    %false = hw.constant false
    %true = hw.constant true
    %c0_i32 = hw.constant 0 : i32
    %c3_i32 = hw.constant 3 : i32
    %state = seq.firreg %8 clock %clock reset sync %reset, %false : i1
    %counter = seq.firreg %13 clock %clock reset sync %reset, %c0_i32 : i32
    %tileN = seq.firreg %4 clock %clock : i32
    %0 = comb.xor bin %state, %true {sv.namehint = "_io_rst_T"} : i1
    %1 = comb.or %io_start, %state : i1
    %2 = comb.mux bin %io_start, %c0_i32, %counter : i32
    %3 = comb.and bin %0, %io_start : i1
    %4 = comb.mux bin %3, %io_tileN, %tileN : i32
    %5 = comb.icmp bin eq %counter, %tileN {sv.namehint = "_T_1"} : i32
    %6 = comb.xor %5, %true : i1
    %7 = comb.and %6, %state : i1
    %8 = comb.mux bin %state, %7, %1 : i1
    %9 = comb.icmp bin eq %io_ptr, %c3_i32 {sv.namehint = "_T_4"} : i32
    %10 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_1"} : i32
    %11 = comb.mux bin %9, %10, %counter : i32
    %12 = comb.mux bin %5, %c0_i32, %11 : i32
    %13 = comb.mux bin %state, %12, %2 : i32
    hw.output %state, %0 : i1, i1
  }
  hw.module private @Reg2PeColRouter(%clock: i1, %reset: i1, %io_start: i1, %io_tileN: i32, %io_din_0_0: i8, %io_din_0_1: i8, %io_din_0_2: i8, %io_din_0_3: i8, %io_din_1_0: i8, %io_din_1_1: i8, %io_din_1_2: i8, %io_din_1_3: i8, %io_din_2_0: i8, %io_din_2_1: i8, %io_din_2_2: i8, %io_din_2_3: i8, %io_din_3_0: i8, %io_din_3_1: i8, %io_din_3_2: i8, %io_din_3_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8) {
    %c1_i32 = hw.constant 1 : i32
    %c0_i32 = hw.constant 0 : i32
    %c3_i32 = hw.constant 3 : i32
    %mem_0_0 = seq.firreg %8 clock %clock : i8
    %mem_0_1 = seq.firreg %12 clock %clock : i8
    %mem_0_2 = seq.firreg %16 clock %clock : i8
    %mem_0_3 = seq.firreg %20 clock %clock : i8
    %ptr = seq.firreg %4 clock %clock reset sync %reset, %c0_i32 : i32
    %fsm.io_output, %fsm.io_rst = hw.instance "fsm" @RouterFSM(clock: %clock: i1, reset: %reset: i1, io_start: %io_start: i1, io_tileN: %io_tileN: i32, io_ptr: %ptr: i32) -> (io_output: i1, io_rst: i1) {sv.namehint = "rst"}
    %0 = comb.icmp bin eq %ptr, %c3_i32 {sv.namehint = "_T_2"} : i32
    %1 = comb.add %ptr, %c1_i32 {sv.namehint = "_ptr_T_1"} : i32
    %2 = comb.mux bin %0, %c0_i32, %1 : i32
    %3 = comb.mux bin %fsm.io_output, %2, %ptr : i32
    %4 = comb.mux bin %fsm.io_rst, %c0_i32, %3 : i32
    %5 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_0_T_2"} : (i32) -> i2
    %6 = hw.array_create %io_din_0_3, %io_din_0_2, %io_din_0_1, %io_din_0_0 : i8
    %7 = hw.array_get %6[%5] : !hw.array<4xi8>, i2
    %8 = comb.mux bin %fsm.io_output, %7, %mem_0_0 : i8
    %9 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_1_T_2"} : (i32) -> i2
    %10 = hw.array_create %io_din_1_3, %io_din_1_2, %io_din_1_1, %io_din_1_0 : i8
    %11 = hw.array_get %10[%9] : !hw.array<4xi8>, i2
    %12 = comb.mux bin %fsm.io_output, %11, %mem_0_1 : i8
    %13 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_2_T_2"} : (i32) -> i2
    %14 = hw.array_create %io_din_2_3, %io_din_2_2, %io_din_2_1, %io_din_2_0 : i8
    %15 = hw.array_get %14[%13] : !hw.array<4xi8>, i2
    %16 = comb.mux bin %fsm.io_output, %15, %mem_0_2 : i8
    %17 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_3_T_2"} : (i32) -> i2
    %18 = hw.array_create %io_din_3_3, %io_din_3_2, %io_din_3_1, %io_din_3_0 : i8
    %19 = hw.array_get %18[%17] : !hw.array<4xi8>, i2
    %20 = comb.mux bin %fsm.io_output, %19, %mem_0_3 : i8
    hw.output %mem_0_0, %mem_0_1, %mem_0_2, %mem_0_3 : i8, i8, i8, i8
  }
  hw.module private @Pe2RegFSM(%clock: i1, %reset: i1, %io_tileN: i32, %io_start: i1) -> (io_ptr: i32, io_en: i1) {
    %c1_i32 = hw.constant 1 : i32
    %false = hw.constant false
    %true = hw.constant true
    %c-1_i32 = hw.constant -1 : i32
    %c0_i32 = hw.constant 0 : i32
    %c3_i32 = hw.constant 3 : i32
    %state = seq.firreg %12 clock %clock reset sync %reset, %false : i1
    %tile_n_reg = seq.firreg %2 clock %clock : i32
    %cnt_tile = seq.firreg %21 clock %clock : i32
    %cnt_route = seq.firreg %25 clock %clock : i32
    %0 = comb.xor bin %state, %true {sv.namehint = "_T"} : i1
    %1 = comb.and bin %0, %io_start : i1
    %2 = comb.mux bin %1, %io_tileN, %tile_n_reg : i32
    %3 = comb.mux bin %io_start, %c0_i32, %cnt_route : i32
    %4 = comb.mux bin %io_start, %c0_i32, %cnt_tile : i32
    %5 = comb.or %io_start, %state : i1
    %6 = comb.add %tile_n_reg, %c-1_i32 {sv.namehint = "_T_3"} : i32
    %7 = comb.icmp bin eq %cnt_tile, %6 {sv.namehint = "_T_4"} : i32
    %8 = comb.icmp bin eq %cnt_route, %c3_i32 {sv.namehint = "_T_7"} : i32
    %9 = comb.and bin %state, %7, %8 : i1
    %10 = comb.xor %9, %true : i1
    %11 = comb.and %10, %state : i1
    %12 = comb.mux bin %state, %11, %5 : i1
    %13 = comb.add %cnt_route, %c1_i32 {sv.namehint = "_cnt_route_T_1"} : i32
    %14 = comb.mux bin %8, %cnt_route, %13 : i32
    %15 = comb.icmp bin eq %cnt_route, %c3_i32 {sv.namehint = "_T_10"} : i32
    %16 = comb.add %cnt_tile, %c1_i32 {sv.namehint = "_cnt_tile_T_1"} : i32
    %17 = comb.xor %15, %true : i1
    %18 = comb.xor %state, %true : i1
    %19 = comb.or %18, %7, %17 : i1
    %20 = comb.mux bin %19, %cnt_tile, %16 : i32
    %21 = comb.mux bin %state, %20, %4 : i32
    %22 = comb.add %cnt_route, %c1_i32 {sv.namehint = "_cnt_route_T_3"} : i32
    %23 = comb.mux bin %15, %c0_i32, %22 : i32
    %24 = comb.mux bin %7, %14, %23 : i32
    %25 = comb.mux bin %state, %24, %3 : i32
    hw.output %cnt_route, %state : i32, i1
  }
  hw.module private @Pe2RegColRouter(%clock: i1, %reset: i1, %io_tileN: i32, %io_start: i1, %io_din_0_0: i8, %io_din_0_1: i8, %io_din_0_2: i8, %io_din_0_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8, io_dout_1_0: i8, io_dout_1_1: i8, io_dout_1_2: i8, io_dout_1_3: i8, io_dout_2_0: i8, io_dout_2_1: i8, io_dout_2_2: i8, io_dout_2_3: i8, io_dout_3_0: i8, io_dout_3_1: i8, io_dout_3_2: i8, io_dout_3_3: i8, io_dout_en_0_0: i1, io_dout_en_0_1: i1, io_dout_en_0_2: i1, io_dout_en_0_3: i1, io_dout_en_1_0: i1, io_dout_en_1_1: i1, io_dout_en_1_2: i1, io_dout_en_1_3: i1, io_dout_en_2_0: i1, io_dout_en_2_1: i1, io_dout_en_2_2: i1, io_dout_en_2_3: i1, io_dout_en_3_0: i1, io_dout_en_3_1: i1, io_dout_en_3_2: i1, io_dout_en_3_3: i1) {
    %c0_i30 = hw.constant 0 : i30
    %c4_i32 = hw.constant 4 : i32
    %c3_i32 = hw.constant 3 : i32
    %c0_i31 = hw.constant 0 : i31
    %c2_i32 = hw.constant 2 : i32
    %c1_i32 = hw.constant 1 : i32
    %c0_i32 = hw.constant 0 : i32
    %c0_i8 = hw.constant 0 : i8
    %fsm.io_ptr, %fsm.io_en = hw.instance "fsm" @Pe2RegFSM(clock: %clock: i1, reset: %reset: i1, io_tileN: %io_tileN: i32, io_start: %io_start: i1) -> (io_ptr: i32, io_en: i1) {sv.namehint = "en"}
    %0 = comb.icmp bin eq %fsm.io_ptr, %c0_i32 {sv.namehint = "_T_15"} : i32
    %1 = comb.add %fsm.io_ptr, %c1_i32 {sv.namehint = "_T_2"} : i32
    %2 = comb.icmp bin ne %1, %c0_i32 {sv.namehint = "_T_3"} : i32
    %3 = comb.and bin %0, %2 {sv.namehint = "_T_4"} : i1
    %4 = comb.icmp bin ne %1, %c0_i32 {sv.namehint = "_T_8"} : i32
    %5 = comb.and bin %0, %4 {sv.namehint = "_T_9"} : i1
    %6 = comb.icmp bin ne %1, %c0_i32 {sv.namehint = "_T_13"} : i32
    %7 = comb.and bin %0, %6 {sv.namehint = "_T_14"} : i1
    %8 = comb.icmp bin ne %1, %c0_i32 {sv.namehint = "_T_18"} : i32
    %9 = comb.and bin %0, %8 {sv.namehint = "_T_19"} : i1
    %10 = comb.icmp bin ult %fsm.io_ptr, %c2_i32 {sv.namehint = "_T_35"} : i32
    %11 = comb.extract %1 from 1 : (i32) -> i31
    %12 = comb.icmp bin ne %11, %c0_i31 {sv.namehint = "_T_23"} : i31
    %13 = comb.and bin %10, %12 {sv.namehint = "_T_24"} : i1
    %14 = comb.extract %1 from 1 : (i32) -> i31
    %15 = comb.icmp bin ne %14, %c0_i31 {sv.namehint = "_T_28"} : i31
    %16 = comb.and bin %10, %15 {sv.namehint = "_T_29"} : i1
    %17 = comb.extract %1 from 1 : (i32) -> i31
    %18 = comb.icmp bin ne %17, %c0_i31 {sv.namehint = "_T_33"} : i31
    %19 = comb.and bin %10, %18 {sv.namehint = "_T_34"} : i1
    %20 = comb.extract %1 from 1 : (i32) -> i31
    %21 = comb.icmp bin ne %20, %c0_i31 {sv.namehint = "_T_38"} : i31
    %22 = comb.and bin %10, %21 {sv.namehint = "_T_39"} : i1
    %23 = comb.icmp bin ult %fsm.io_ptr, %c3_i32 {sv.namehint = "_T_55"} : i32
    %24 = comb.icmp bin ugt %1, %c2_i32 {sv.namehint = "_T_43"} : i32
    %25 = comb.and bin %23, %24 {sv.namehint = "_T_44"} : i1
    %26 = comb.icmp bin ugt %1, %c2_i32 {sv.namehint = "_T_48"} : i32
    %27 = comb.and bin %23, %26 {sv.namehint = "_T_49"} : i1
    %28 = comb.icmp bin ugt %1, %c2_i32 {sv.namehint = "_T_53"} : i32
    %29 = comb.and bin %23, %28 {sv.namehint = "_T_54"} : i1
    %30 = comb.icmp bin ugt %1, %c2_i32 {sv.namehint = "_T_58"} : i32
    %31 = comb.and bin %23, %30 {sv.namehint = "_T_59"} : i1
    %32 = comb.icmp bin ult %fsm.io_ptr, %c4_i32 {sv.namehint = "_T_75"} : i32
    %33 = comb.extract %1 from 2 : (i32) -> i30
    %34 = comb.icmp bin ne %33, %c0_i30 {sv.namehint = "_T_63"} : i30
    %35 = comb.and bin %32, %34 {sv.namehint = "_T_64"} : i1
    %36 = comb.extract %1 from 2 : (i32) -> i30
    %37 = comb.icmp bin ne %36, %c0_i30 {sv.namehint = "_T_68"} : i30
    %38 = comb.and bin %32, %37 {sv.namehint = "_T_69"} : i1
    %39 = comb.extract %1 from 2 : (i32) -> i30
    %40 = comb.icmp bin ne %39, %c0_i30 {sv.namehint = "_T_73"} : i30
    %41 = comb.and bin %32, %40 {sv.namehint = "_T_74"} : i1
    %42 = comb.extract %1 from 2 : (i32) -> i30
    %43 = comb.icmp bin ne %42, %c0_i30 {sv.namehint = "_T_78"} : i30
    %44 = comb.and bin %32, %43 {sv.namehint = "_T_79"} : i1
    %45 = comb.and bin %fsm.io_en, %3 : i1
    %46 = comb.mux bin %45, %io_din_0_0, %c0_i8 : i8
    %47 = comb.and %fsm.io_en, %3 : i1
    %48 = comb.and bin %fsm.io_en, %13 : i1
    %49 = comb.mux bin %48, %io_din_0_0, %c0_i8 : i8
    %50 = comb.and %fsm.io_en, %13 : i1
    %51 = comb.and bin %fsm.io_en, %25 : i1
    %52 = comb.mux bin %51, %io_din_0_0, %c0_i8 : i8
    %53 = comb.and %fsm.io_en, %25 : i1
    %54 = comb.and bin %fsm.io_en, %35 : i1
    %55 = comb.mux bin %54, %io_din_0_0, %c0_i8 : i8
    %56 = comb.and %fsm.io_en, %35 : i1
    %57 = comb.and bin %fsm.io_en, %5 : i1
    %58 = comb.mux bin %57, %io_din_0_1, %c0_i8 : i8
    %59 = comb.and %fsm.io_en, %5 : i1
    %60 = comb.and bin %fsm.io_en, %16 : i1
    %61 = comb.mux bin %60, %io_din_0_1, %c0_i8 : i8
    %62 = comb.and %fsm.io_en, %16 : i1
    %63 = comb.and bin %fsm.io_en, %27 : i1
    %64 = comb.mux bin %63, %io_din_0_1, %c0_i8 : i8
    %65 = comb.and %fsm.io_en, %27 : i1
    %66 = comb.and bin %fsm.io_en, %38 : i1
    %67 = comb.mux bin %66, %io_din_0_1, %c0_i8 : i8
    %68 = comb.and %fsm.io_en, %38 : i1
    %69 = comb.and bin %fsm.io_en, %7 : i1
    %70 = comb.mux bin %69, %io_din_0_2, %c0_i8 : i8
    %71 = comb.and %fsm.io_en, %7 : i1
    %72 = comb.and bin %fsm.io_en, %19 : i1
    %73 = comb.mux bin %72, %io_din_0_2, %c0_i8 : i8
    %74 = comb.and %fsm.io_en, %19 : i1
    %75 = comb.and bin %fsm.io_en, %29 : i1
    %76 = comb.mux bin %75, %io_din_0_2, %c0_i8 : i8
    %77 = comb.and %fsm.io_en, %29 : i1
    %78 = comb.and bin %fsm.io_en, %41 : i1
    %79 = comb.mux bin %78, %io_din_0_2, %c0_i8 : i8
    %80 = comb.and %fsm.io_en, %41 : i1
    %81 = comb.and bin %fsm.io_en, %9 : i1
    %82 = comb.mux bin %81, %io_din_0_3, %c0_i8 : i8
    %83 = comb.and %fsm.io_en, %9 : i1
    %84 = comb.and bin %fsm.io_en, %22 : i1
    %85 = comb.mux bin %84, %io_din_0_3, %c0_i8 : i8
    %86 = comb.and %fsm.io_en, %22 : i1
    %87 = comb.and bin %fsm.io_en, %31 : i1
    %88 = comb.mux bin %87, %io_din_0_3, %c0_i8 : i8
    %89 = comb.and %fsm.io_en, %31 : i1
    %90 = comb.and bin %fsm.io_en, %44 : i1
    %91 = comb.mux bin %90, %io_din_0_3, %c0_i8 : i8
    %92 = comb.and %fsm.io_en, %44 : i1
    hw.output %46, %49, %52, %55, %58, %61, %64, %67, %70, %73, %76, %79, %82, %85, %88, %91, %47, %50, %53, %56, %59, %62, %65, %68, %71, %74, %77, %80, %83, %86, %89, %92 : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1
  }
  hw.module private @RouterFSM_1(%clock: i1, %reset: i1, %io_start: i1, %io_tileN: i32, %io_ptr: i32) -> (io_output: i1, io_rst: i1) {
    %c1_i32 = hw.constant 1 : i32
    %false = hw.constant false
    %true = hw.constant true
    %c0_i32 = hw.constant 0 : i32
    %c3_i32 = hw.constant 3 : i32
    %state = seq.firreg %8 clock %clock reset sync %reset, %false : i1
    %counter = seq.firreg %13 clock %clock reset sync %reset, %c0_i32 : i32
    %tileN = seq.firreg %4 clock %clock : i32
    %0 = comb.xor bin %state, %true {sv.namehint = "_io_rst_T"} : i1
    %1 = comb.or %io_start, %state : i1
    %2 = comb.mux bin %io_start, %c0_i32, %counter : i32
    %3 = comb.and bin %0, %io_start : i1
    %4 = comb.mux bin %3, %io_tileN, %tileN : i32
    %5 = comb.icmp bin eq %counter, %tileN {sv.namehint = "_T_1"} : i32
    %6 = comb.xor %5, %true : i1
    %7 = comb.and %6, %state : i1
    %8 = comb.mux bin %state, %7, %1 : i1
    %9 = comb.icmp bin eq %io_ptr, %c3_i32 {sv.namehint = "_T_4"} : i32
    %10 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_1"} : i32
    %11 = comb.mux bin %9, %10, %counter : i32
    %12 = comb.mux bin %5, %c0_i32, %11 : i32
    %13 = comb.mux bin %state, %12, %2 : i32
    hw.output %state, %0 : i1, i1
  }
  hw.module private @Reg2PeRowRouter(%clock: i1, %reset: i1, %io_start: i1, %io_tileN: i32, %io_din_0_0: i8, %io_din_0_1: i8, %io_din_0_2: i8, %io_din_0_3: i8, %io_din_1_0: i8, %io_din_1_1: i8, %io_din_1_2: i8, %io_din_1_3: i8, %io_din_2_0: i8, %io_din_2_1: i8, %io_din_2_2: i8, %io_din_2_3: i8, %io_din_3_0: i8, %io_din_3_1: i8, %io_din_3_2: i8, %io_din_3_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8) {
    %c1_i32 = hw.constant 1 : i32
    %c0_i32 = hw.constant 0 : i32
    %c3_i32 = hw.constant 3 : i32
    %mem_0_0 = seq.firreg %8 clock %clock : i8
    %mem_0_1 = seq.firreg %12 clock %clock : i8
    %mem_0_2 = seq.firreg %16 clock %clock : i8
    %mem_0_3 = seq.firreg %20 clock %clock : i8
    %ptr = seq.firreg %4 clock %clock reset sync %reset, %c0_i32 : i32
    %fsm.io_output, %fsm.io_rst = hw.instance "fsm" @RouterFSM_1(clock: %clock: i1, reset: %reset: i1, io_start: %io_start: i1, io_tileN: %io_tileN: i32, io_ptr: %ptr: i32) -> (io_output: i1, io_rst: i1) {sv.namehint = "rst"}
    %0 = comb.icmp bin eq %ptr, %c3_i32 {sv.namehint = "_T_2"} : i32
    %1 = comb.add %ptr, %c1_i32 {sv.namehint = "_ptr_T_1"} : i32
    %2 = comb.mux bin %0, %c0_i32, %1 : i32
    %3 = comb.mux bin %fsm.io_output, %2, %ptr : i32
    %4 = comb.mux bin %fsm.io_rst, %c0_i32, %3 : i32
    %5 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_0_T_2"} : (i32) -> i2
    %6 = hw.array_create %io_din_3_0, %io_din_2_0, %io_din_1_0, %io_din_0_0 : i8
    %7 = hw.array_get %6[%5] : !hw.array<4xi8>, i2
    %8 = comb.mux bin %fsm.io_output, %7, %mem_0_0 : i8
    %9 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_1_T_2"} : (i32) -> i2
    %10 = hw.array_create %io_din_3_1, %io_din_2_1, %io_din_1_1, %io_din_0_1 : i8
    %11 = hw.array_get %10[%9] : !hw.array<4xi8>, i2
    %12 = comb.mux bin %fsm.io_output, %11, %mem_0_1 : i8
    %13 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_2_T_2"} : (i32) -> i2
    %14 = hw.array_create %io_din_3_2, %io_din_2_2, %io_din_1_2, %io_din_0_2 : i8
    %15 = hw.array_get %14[%13] : !hw.array<4xi8>, i2
    %16 = comb.mux bin %fsm.io_output, %15, %mem_0_2 : i8
    %17 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_3_T_2"} : (i32) -> i2
    %18 = hw.array_create %io_din_3_3, %io_din_2_3, %io_din_1_3, %io_din_0_3 : i8
    %19 = hw.array_get %18[%17] : !hw.array<4xi8>, i2
    %20 = comb.mux bin %fsm.io_output, %19, %mem_0_3 : i8
    hw.output %mem_0_0, %mem_0_1, %mem_0_2, %mem_0_3 : i8, i8, i8, i8
  }
  hw.module private @Pe2RegFSM_1(%clock: i1, %reset: i1, %io_tileN: i32, %io_start: i1) -> (io_ptr: i32, io_en: i1) {
    %c1_i32 = hw.constant 1 : i32
    %false = hw.constant false
    %true = hw.constant true
    %c-1_i32 = hw.constant -1 : i32
    %c0_i32 = hw.constant 0 : i32
    %c3_i32 = hw.constant 3 : i32
    %state = seq.firreg %12 clock %clock reset sync %reset, %false : i1
    %tile_n_reg = seq.firreg %2 clock %clock : i32
    %cnt_tile = seq.firreg %21 clock %clock : i32
    %cnt_route = seq.firreg %25 clock %clock : i32
    %0 = comb.xor bin %state, %true {sv.namehint = "_T"} : i1
    %1 = comb.and bin %0, %io_start : i1
    %2 = comb.mux bin %1, %io_tileN, %tile_n_reg : i32
    %3 = comb.mux bin %io_start, %c0_i32, %cnt_route : i32
    %4 = comb.mux bin %io_start, %c0_i32, %cnt_tile : i32
    %5 = comb.or %io_start, %state : i1
    %6 = comb.add %tile_n_reg, %c-1_i32 {sv.namehint = "_T_3"} : i32
    %7 = comb.icmp bin eq %cnt_tile, %6 {sv.namehint = "_T_4"} : i32
    %8 = comb.icmp bin eq %cnt_route, %c3_i32 {sv.namehint = "_T_7"} : i32
    %9 = comb.and bin %state, %7, %8 : i1
    %10 = comb.xor %9, %true : i1
    %11 = comb.and %10, %state : i1
    %12 = comb.mux bin %state, %11, %5 : i1
    %13 = comb.add %cnt_route, %c1_i32 {sv.namehint = "_cnt_route_T_1"} : i32
    %14 = comb.mux bin %8, %cnt_route, %13 : i32
    %15 = comb.icmp bin eq %cnt_route, %c3_i32 {sv.namehint = "_T_10"} : i32
    %16 = comb.add %cnt_tile, %c1_i32 {sv.namehint = "_cnt_tile_T_1"} : i32
    %17 = comb.xor %15, %true : i1
    %18 = comb.xor %state, %true : i1
    %19 = comb.or %18, %7, %17 : i1
    %20 = comb.mux bin %19, %cnt_tile, %16 : i32
    %21 = comb.mux bin %state, %20, %4 : i32
    %22 = comb.add %cnt_route, %c1_i32 {sv.namehint = "_cnt_route_T_3"} : i32
    %23 = comb.mux bin %15, %c0_i32, %22 : i32
    %24 = comb.mux bin %7, %14, %23 : i32
    %25 = comb.mux bin %state, %24, %3 : i32
    hw.output %cnt_route, %state : i32, i1
  }
  hw.module private @Pe2RegRowRouter(%clock: i1, %reset: i1, %io_tileN: i32, %io_start: i1, %io_din_0_0: i8, %io_din_0_1: i8, %io_din_0_2: i8, %io_din_0_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8, io_dout_1_0: i8, io_dout_1_1: i8, io_dout_1_2: i8, io_dout_1_3: i8, io_dout_2_0: i8, io_dout_2_1: i8, io_dout_2_2: i8, io_dout_2_3: i8, io_dout_3_0: i8, io_dout_3_1: i8, io_dout_3_2: i8, io_dout_3_3: i8, io_dout_en_0_0: i1, io_dout_en_0_1: i1, io_dout_en_0_2: i1, io_dout_en_0_3: i1, io_dout_en_1_0: i1, io_dout_en_1_1: i1, io_dout_en_1_2: i1, io_dout_en_1_3: i1, io_dout_en_2_0: i1, io_dout_en_2_1: i1, io_dout_en_2_2: i1, io_dout_en_2_3: i1, io_dout_en_3_0: i1, io_dout_en_3_1: i1, io_dout_en_3_2: i1, io_dout_en_3_3: i1) {
    %c0_i30 = hw.constant 0 : i30
    %c4_i32 = hw.constant 4 : i32
    %c3_i32 = hw.constant 3 : i32
    %c0_i31 = hw.constant 0 : i31
    %c2_i32 = hw.constant 2 : i32
    %c1_i32 = hw.constant 1 : i32
    %c0_i32 = hw.constant 0 : i32
    %c0_i8 = hw.constant 0 : i8
    %fsm.io_ptr, %fsm.io_en = hw.instance "fsm" @Pe2RegFSM_1(clock: %clock: i1, reset: %reset: i1, io_tileN: %io_tileN: i32, io_start: %io_start: i1) -> (io_ptr: i32, io_en: i1) {sv.namehint = "en"}
    %0 = comb.icmp bin eq %fsm.io_ptr, %c0_i32 {sv.namehint = "_T_15"} : i32
    %1 = comb.add %fsm.io_ptr, %c1_i32 {sv.namehint = "_T_2"} : i32
    %2 = comb.icmp bin ne %1, %c0_i32 {sv.namehint = "_T_3"} : i32
    %3 = comb.and bin %0, %2 {sv.namehint = "_T_4"} : i1
    %4 = comb.icmp bin ne %1, %c0_i32 {sv.namehint = "_T_8"} : i32
    %5 = comb.and bin %0, %4 {sv.namehint = "_T_9"} : i1
    %6 = comb.icmp bin ne %1, %c0_i32 {sv.namehint = "_T_13"} : i32
    %7 = comb.and bin %0, %6 {sv.namehint = "_T_14"} : i1
    %8 = comb.icmp bin ne %1, %c0_i32 {sv.namehint = "_T_18"} : i32
    %9 = comb.and bin %0, %8 {sv.namehint = "_T_19"} : i1
    %10 = comb.icmp bin ult %fsm.io_ptr, %c2_i32 {sv.namehint = "_T_35"} : i32
    %11 = comb.extract %1 from 1 : (i32) -> i31
    %12 = comb.icmp bin ne %11, %c0_i31 {sv.namehint = "_T_23"} : i31
    %13 = comb.and bin %10, %12 {sv.namehint = "_T_24"} : i1
    %14 = comb.extract %1 from 1 : (i32) -> i31
    %15 = comb.icmp bin ne %14, %c0_i31 {sv.namehint = "_T_28"} : i31
    %16 = comb.and bin %10, %15 {sv.namehint = "_T_29"} : i1
    %17 = comb.extract %1 from 1 : (i32) -> i31
    %18 = comb.icmp bin ne %17, %c0_i31 {sv.namehint = "_T_33"} : i31
    %19 = comb.and bin %10, %18 {sv.namehint = "_T_34"} : i1
    %20 = comb.extract %1 from 1 : (i32) -> i31
    %21 = comb.icmp bin ne %20, %c0_i31 {sv.namehint = "_T_38"} : i31
    %22 = comb.and bin %10, %21 {sv.namehint = "_T_39"} : i1
    %23 = comb.icmp bin ult %fsm.io_ptr, %c3_i32 {sv.namehint = "_T_55"} : i32
    %24 = comb.icmp bin ugt %1, %c2_i32 {sv.namehint = "_T_43"} : i32
    %25 = comb.and bin %23, %24 {sv.namehint = "_T_44"} : i1
    %26 = comb.icmp bin ugt %1, %c2_i32 {sv.namehint = "_T_48"} : i32
    %27 = comb.and bin %23, %26 {sv.namehint = "_T_49"} : i1
    %28 = comb.icmp bin ugt %1, %c2_i32 {sv.namehint = "_T_53"} : i32
    %29 = comb.and bin %23, %28 {sv.namehint = "_T_54"} : i1
    %30 = comb.icmp bin ugt %1, %c2_i32 {sv.namehint = "_T_58"} : i32
    %31 = comb.and bin %23, %30 {sv.namehint = "_T_59"} : i1
    %32 = comb.icmp bin ult %fsm.io_ptr, %c4_i32 {sv.namehint = "_T_75"} : i32
    %33 = comb.extract %1 from 2 : (i32) -> i30
    %34 = comb.icmp bin ne %33, %c0_i30 {sv.namehint = "_T_63"} : i30
    %35 = comb.and bin %32, %34 {sv.namehint = "_T_64"} : i1
    %36 = comb.extract %1 from 2 : (i32) -> i30
    %37 = comb.icmp bin ne %36, %c0_i30 {sv.namehint = "_T_68"} : i30
    %38 = comb.and bin %32, %37 {sv.namehint = "_T_69"} : i1
    %39 = comb.extract %1 from 2 : (i32) -> i30
    %40 = comb.icmp bin ne %39, %c0_i30 {sv.namehint = "_T_73"} : i30
    %41 = comb.and bin %32, %40 {sv.namehint = "_T_74"} : i1
    %42 = comb.extract %1 from 2 : (i32) -> i30
    %43 = comb.icmp bin ne %42, %c0_i30 {sv.namehint = "_T_78"} : i30
    %44 = comb.and bin %32, %43 {sv.namehint = "_T_79"} : i1
    %45 = comb.and bin %fsm.io_en, %3 : i1
    %46 = comb.mux bin %45, %io_din_0_0, %c0_i8 : i8
    %47 = comb.and %fsm.io_en, %3 : i1
    %48 = comb.and bin %fsm.io_en, %5 : i1
    %49 = comb.mux bin %48, %io_din_0_1, %c0_i8 : i8
    %50 = comb.and %fsm.io_en, %5 : i1
    %51 = comb.and bin %fsm.io_en, %7 : i1
    %52 = comb.mux bin %51, %io_din_0_2, %c0_i8 : i8
    %53 = comb.and %fsm.io_en, %7 : i1
    %54 = comb.and bin %fsm.io_en, %9 : i1
    %55 = comb.mux bin %54, %io_din_0_3, %c0_i8 : i8
    %56 = comb.and %fsm.io_en, %9 : i1
    %57 = comb.and bin %fsm.io_en, %13 : i1
    %58 = comb.mux bin %57, %io_din_0_0, %c0_i8 : i8
    %59 = comb.and %fsm.io_en, %13 : i1
    %60 = comb.and bin %fsm.io_en, %16 : i1
    %61 = comb.mux bin %60, %io_din_0_1, %c0_i8 : i8
    %62 = comb.and %fsm.io_en, %16 : i1
    %63 = comb.and bin %fsm.io_en, %19 : i1
    %64 = comb.mux bin %63, %io_din_0_2, %c0_i8 : i8
    %65 = comb.and %fsm.io_en, %19 : i1
    %66 = comb.and bin %fsm.io_en, %22 : i1
    %67 = comb.mux bin %66, %io_din_0_3, %c0_i8 : i8
    %68 = comb.and %fsm.io_en, %22 : i1
    %69 = comb.and bin %fsm.io_en, %25 : i1
    %70 = comb.mux bin %69, %io_din_0_0, %c0_i8 : i8
    %71 = comb.and %fsm.io_en, %25 : i1
    %72 = comb.and bin %fsm.io_en, %27 : i1
    %73 = comb.mux bin %72, %io_din_0_1, %c0_i8 : i8
    %74 = comb.and %fsm.io_en, %27 : i1
    %75 = comb.and bin %fsm.io_en, %29 : i1
    %76 = comb.mux bin %75, %io_din_0_2, %c0_i8 : i8
    %77 = comb.and %fsm.io_en, %29 : i1
    %78 = comb.and bin %fsm.io_en, %31 : i1
    %79 = comb.mux bin %78, %io_din_0_3, %c0_i8 : i8
    %80 = comb.and %fsm.io_en, %31 : i1
    %81 = comb.and bin %fsm.io_en, %35 : i1
    %82 = comb.mux bin %81, %io_din_0_0, %c0_i8 : i8
    %83 = comb.and %fsm.io_en, %35 : i1
    %84 = comb.and bin %fsm.io_en, %38 : i1
    %85 = comb.mux bin %84, %io_din_0_1, %c0_i8 : i8
    %86 = comb.and %fsm.io_en, %38 : i1
    %87 = comb.and bin %fsm.io_en, %41 : i1
    %88 = comb.mux bin %87, %io_din_0_2, %c0_i8 : i8
    %89 = comb.and %fsm.io_en, %41 : i1
    %90 = comb.and bin %fsm.io_en, %44 : i1
    %91 = comb.mux bin %90, %io_din_0_3, %c0_i8 : i8
    %92 = comb.and %fsm.io_en, %44 : i1
    hw.output %46, %49, %52, %55, %58, %61, %64, %67, %70, %73, %76, %79, %82, %85, %88, %91, %47, %50, %53, %56, %59, %62, %65, %68, %71, %74, %77, %80, %83, %86, %89, %92 : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1
  }
  hw.module private @ITransModule(%clock: i1, %reset: i1, %io_tileN: i32, %io_ITransStart: i1, %io_dIn_0_0: i8, %io_dIn_0_1: i8, %io_dIn_0_2: i8, %io_dIn_0_3: i8, %io_dIn_1_0: i8, %io_dIn_1_1: i8, %io_dIn_1_2: i8, %io_dIn_1_3: i8, %io_dIn_2_0: i8, %io_dIn_2_1: i8, %io_dIn_2_2: i8, %io_dIn_2_3: i8, %io_dIn_3_0: i8, %io_dIn_3_1: i8, %io_dIn_3_2: i8, %io_dIn_3_3: i8) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8, io_dOut_1_0: i8, io_dOut_1_1: i8, io_dOut_1_2: i8, io_dOut_1_3: i8, io_dOut_2_0: i8, io_dOut_2_1: i8, io_dOut_2_2: i8, io_dOut_2_3: i8, io_dOut_3_0: i8, io_dOut_3_1: i8, io_dOut_3_2: i8, io_dOut_3_3: i8) {
    %ITransController.io_tile_n_out, %ITransController.io_router_1_start, %ITransController.io_router_2_start, %ITransController.io_router_3_start, %ITransController.io_router_4_start, %ITransController.io_InterRegPPStart, %ITransController.io_OutRegPPStart = hw.instance "ITransController" @ITransController(clock: %clock: i1, reset: %reset: i1, io_tile_n: %io_tileN: i32, io_ITransStart: %io_ITransStart: i1) -> (io_tile_n_out: i32, io_router_1_start: i1, io_router_2_start: i1, io_router_3_start: i1, io_router_4_start: i1, io_InterRegPPStart: i1, io_OutRegPPStart: i1)
    %PEITransGP1_0.io_dOut_0, %PEITransGP1_0.io_dOut_1, %PEITransGP1_0.io_dOut_2, %PEITransGP1_0.io_dOut_3 = hw.instance "PEITransGP1_0" @PEITrans_1(clock: %clock: i1, io_dIn_0: %ITRouter1.io_dout_0_0: i8, io_dIn_1: %ITRouter1.io_dout_0_1: i8, io_dIn_2: %ITRouter1.io_dout_0_2: i8, io_dIn_3: %ITRouter1.io_dout_0_3: i8) -> (io_dOut_0: i8, io_dOut_1: i8, io_dOut_2: i8, io_dOut_3: i8)
    %PEITransGP2_0.io_dOut_0, %PEITransGP2_0.io_dOut_1, %PEITransGP2_0.io_dOut_2, %PEITransGP2_0.io_dOut_3 = hw.instance "PEITransGP2_0" @PEITrans_3(clock: %clock: i1, io_dIn_0: %ITRouter3.io_dout_0_0: i8, io_dIn_1: %ITRouter3.io_dout_0_1: i8, io_dIn_2: %ITRouter3.io_dout_0_2: i8, io_dIn_3: %ITRouter3.io_dout_0_3: i8) -> (io_dOut_0: i8, io_dOut_1: i8, io_dOut_2: i8, io_dOut_3: i8)
    %interRegFile.io_dOut_0_0, %interRegFile.io_dOut_0_1, %interRegFile.io_dOut_0_2, %interRegFile.io_dOut_0_3, %interRegFile.io_dOut_1_0, %interRegFile.io_dOut_1_1, %interRegFile.io_dOut_1_2, %interRegFile.io_dOut_1_3, %interRegFile.io_dOut_2_0, %interRegFile.io_dOut_2_1, %interRegFile.io_dOut_2_2, %interRegFile.io_dOut_2_3, %interRegFile.io_dOut_3_0, %interRegFile.io_dOut_3_1, %interRegFile.io_dOut_3_2, %interRegFile.io_dOut_3_3 = hw.instance "interRegFile" @PPRegFile(clock: %clock: i1, reset: %reset: i1, io_ppSel: %interRegPPController.io_regPPSel: i1, io_dIn_0_0: %ITRouter2.io_dout_0_0: i8, io_dIn_0_1: %ITRouter2.io_dout_0_1: i8, io_dIn_0_2: %ITRouter2.io_dout_0_2: i8, io_dIn_0_3: %ITRouter2.io_dout_0_3: i8, io_dIn_1_0: %ITRouter2.io_dout_1_0: i8, io_dIn_1_1: %ITRouter2.io_dout_1_1: i8, io_dIn_1_2: %ITRouter2.io_dout_1_2: i8, io_dIn_1_3: %ITRouter2.io_dout_1_3: i8, io_dIn_2_0: %ITRouter2.io_dout_2_0: i8, io_dIn_2_1: %ITRouter2.io_dout_2_1: i8, io_dIn_2_2: %ITRouter2.io_dout_2_2: i8, io_dIn_2_3: %ITRouter2.io_dout_2_3: i8, io_dIn_3_0: %ITRouter2.io_dout_3_0: i8, io_dIn_3_1: %ITRouter2.io_dout_3_1: i8, io_dIn_3_2: %ITRouter2.io_dout_3_2: i8, io_dIn_3_3: %ITRouter2.io_dout_3_3: i8, io_regEn_0_0: %ITRouter2.io_dout_en_0_0: i1, io_regEn_0_1: %ITRouter2.io_dout_en_0_1: i1, io_regEn_0_2: %ITRouter2.io_dout_en_0_2: i1, io_regEn_0_3: %ITRouter2.io_dout_en_0_3: i1, io_regEn_1_0: %ITRouter2.io_dout_en_1_0: i1, io_regEn_1_1: %ITRouter2.io_dout_en_1_1: i1, io_regEn_1_2: %ITRouter2.io_dout_en_1_2: i1, io_regEn_1_3: %ITRouter2.io_dout_en_1_3: i1, io_regEn_2_0: %ITRouter2.io_dout_en_2_0: i1, io_regEn_2_1: %ITRouter2.io_dout_en_2_1: i1, io_regEn_2_2: %ITRouter2.io_dout_en_2_2: i1, io_regEn_2_3: %ITRouter2.io_dout_en_2_3: i1, io_regEn_3_0: %ITRouter2.io_dout_en_3_0: i1, io_regEn_3_1: %ITRouter2.io_dout_en_3_1: i1, io_regEn_3_2: %ITRouter2.io_dout_en_3_2: i1, io_regEn_3_3: %ITRouter2.io_dout_en_3_3: i1) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8, io_dOut_1_0: i8, io_dOut_1_1: i8, io_dOut_1_2: i8, io_dOut_1_3: i8, io_dOut_2_0: i8, io_dOut_2_1: i8, io_dOut_2_2: i8, io_dOut_2_3: i8, io_dOut_3_0: i8, io_dOut_3_1: i8, io_dOut_3_2: i8, io_dOut_3_3: i8)
    %outRegFile.io_dOut_0_0, %outRegFile.io_dOut_0_1, %outRegFile.io_dOut_0_2, %outRegFile.io_dOut_0_3, %outRegFile.io_dOut_1_0, %outRegFile.io_dOut_1_1, %outRegFile.io_dOut_1_2, %outRegFile.io_dOut_1_3, %outRegFile.io_dOut_2_0, %outRegFile.io_dOut_2_1, %outRegFile.io_dOut_2_2, %outRegFile.io_dOut_2_3, %outRegFile.io_dOut_3_0, %outRegFile.io_dOut_3_1, %outRegFile.io_dOut_3_2, %outRegFile.io_dOut_3_3 = hw.instance "outRegFile" @PPRegFile_1(clock: %clock: i1, reset: %reset: i1, io_ppSel: %outRegPPController.io_regPPSel: i1, io_dIn_0_0: %ITRouter4.io_dout_0_0: i8, io_dIn_0_1: %ITRouter4.io_dout_0_1: i8, io_dIn_0_2: %ITRouter4.io_dout_0_2: i8, io_dIn_0_3: %ITRouter4.io_dout_0_3: i8, io_dIn_1_0: %ITRouter4.io_dout_1_0: i8, io_dIn_1_1: %ITRouter4.io_dout_1_1: i8, io_dIn_1_2: %ITRouter4.io_dout_1_2: i8, io_dIn_1_3: %ITRouter4.io_dout_1_3: i8, io_dIn_2_0: %ITRouter4.io_dout_2_0: i8, io_dIn_2_1: %ITRouter4.io_dout_2_1: i8, io_dIn_2_2: %ITRouter4.io_dout_2_2: i8, io_dIn_2_3: %ITRouter4.io_dout_2_3: i8, io_dIn_3_0: %ITRouter4.io_dout_3_0: i8, io_dIn_3_1: %ITRouter4.io_dout_3_1: i8, io_dIn_3_2: %ITRouter4.io_dout_3_2: i8, io_dIn_3_3: %ITRouter4.io_dout_3_3: i8, io_regEn_0_0: %ITRouter4.io_dout_en_0_0: i1, io_regEn_0_1: %ITRouter4.io_dout_en_0_1: i1, io_regEn_0_2: %ITRouter4.io_dout_en_0_2: i1, io_regEn_0_3: %ITRouter4.io_dout_en_0_3: i1, io_regEn_1_0: %ITRouter4.io_dout_en_1_0: i1, io_regEn_1_1: %ITRouter4.io_dout_en_1_1: i1, io_regEn_1_2: %ITRouter4.io_dout_en_1_2: i1, io_regEn_1_3: %ITRouter4.io_dout_en_1_3: i1, io_regEn_2_0: %ITRouter4.io_dout_en_2_0: i1, io_regEn_2_1: %ITRouter4.io_dout_en_2_1: i1, io_regEn_2_2: %ITRouter4.io_dout_en_2_2: i1, io_regEn_2_3: %ITRouter4.io_dout_en_2_3: i1, io_regEn_3_0: %ITRouter4.io_dout_en_3_0: i1, io_regEn_3_1: %ITRouter4.io_dout_en_3_1: i1, io_regEn_3_2: %ITRouter4.io_dout_en_3_2: i1, io_regEn_3_3: %ITRouter4.io_dout_en_3_3: i1) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8, io_dOut_1_0: i8, io_dOut_1_1: i8, io_dOut_1_2: i8, io_dOut_1_3: i8, io_dOut_2_0: i8, io_dOut_2_1: i8, io_dOut_2_2: i8, io_dOut_2_3: i8, io_dOut_3_0: i8, io_dOut_3_1: i8, io_dOut_3_2: i8, io_dOut_3_3: i8)
    %interRegPPController.io_regPPSel = hw.instance "interRegPPController" @PPRegFileController(clock: %clock: i1, reset: %reset: i1, io_tile_n: %ITransController.io_tile_n_out: i32, io_PPStart: %ITransController.io_InterRegPPStart: i1) -> (io_regPPSel: i1)
    %outRegPPController.io_regPPSel = hw.instance "outRegPPController" @PPRegFileController_1(clock: %clock: i1, reset: %reset: i1, io_tile_n: %ITransController.io_tile_n_out: i32, io_PPStart: %ITransController.io_OutRegPPStart: i1) -> (io_regPPSel: i1)
    %ITRouter1.io_dout_0_0, %ITRouter1.io_dout_0_1, %ITRouter1.io_dout_0_2, %ITRouter1.io_dout_0_3 = hw.instance "ITRouter1" @Reg2PeColRouter(clock: %clock: i1, reset: %reset: i1, io_start: %ITransController.io_router_1_start: i1, io_tileN: %ITransController.io_tile_n_out: i32, io_din_0_0: %io_dIn_0_0: i8, io_din_0_1: %io_dIn_0_1: i8, io_din_0_2: %io_dIn_0_2: i8, io_din_0_3: %io_dIn_0_3: i8, io_din_1_0: %io_dIn_1_0: i8, io_din_1_1: %io_dIn_1_1: i8, io_din_1_2: %io_dIn_1_2: i8, io_din_1_3: %io_dIn_1_3: i8, io_din_2_0: %io_dIn_2_0: i8, io_din_2_1: %io_dIn_2_1: i8, io_din_2_2: %io_dIn_2_2: i8, io_din_2_3: %io_dIn_2_3: i8, io_din_3_0: %io_dIn_3_0: i8, io_din_3_1: %io_dIn_3_1: i8, io_din_3_2: %io_dIn_3_2: i8, io_din_3_3: %io_dIn_3_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8)
    %ITRouter2.io_dout_0_0, %ITRouter2.io_dout_0_1, %ITRouter2.io_dout_0_2, %ITRouter2.io_dout_0_3, %ITRouter2.io_dout_1_0, %ITRouter2.io_dout_1_1, %ITRouter2.io_dout_1_2, %ITRouter2.io_dout_1_3, %ITRouter2.io_dout_2_0, %ITRouter2.io_dout_2_1, %ITRouter2.io_dout_2_2, %ITRouter2.io_dout_2_3, %ITRouter2.io_dout_3_0, %ITRouter2.io_dout_3_1, %ITRouter2.io_dout_3_2, %ITRouter2.io_dout_3_3, %ITRouter2.io_dout_en_0_0, %ITRouter2.io_dout_en_0_1, %ITRouter2.io_dout_en_0_2, %ITRouter2.io_dout_en_0_3, %ITRouter2.io_dout_en_1_0, %ITRouter2.io_dout_en_1_1, %ITRouter2.io_dout_en_1_2, %ITRouter2.io_dout_en_1_3, %ITRouter2.io_dout_en_2_0, %ITRouter2.io_dout_en_2_1, %ITRouter2.io_dout_en_2_2, %ITRouter2.io_dout_en_2_3, %ITRouter2.io_dout_en_3_0, %ITRouter2.io_dout_en_3_1, %ITRouter2.io_dout_en_3_2, %ITRouter2.io_dout_en_3_3 = hw.instance "ITRouter2" @Pe2RegColRouter(clock: %clock: i1, reset: %reset: i1, io_tileN: %ITransController.io_tile_n_out: i32, io_start: %ITransController.io_router_2_start: i1, io_din_0_0: %PEITransGP1_0.io_dOut_0: i8, io_din_0_1: %PEITransGP1_0.io_dOut_1: i8, io_din_0_2: %PEITransGP1_0.io_dOut_2: i8, io_din_0_3: %PEITransGP1_0.io_dOut_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8, io_dout_1_0: i8, io_dout_1_1: i8, io_dout_1_2: i8, io_dout_1_3: i8, io_dout_2_0: i8, io_dout_2_1: i8, io_dout_2_2: i8, io_dout_2_3: i8, io_dout_3_0: i8, io_dout_3_1: i8, io_dout_3_2: i8, io_dout_3_3: i8, io_dout_en_0_0: i1, io_dout_en_0_1: i1, io_dout_en_0_2: i1, io_dout_en_0_3: i1, io_dout_en_1_0: i1, io_dout_en_1_1: i1, io_dout_en_1_2: i1, io_dout_en_1_3: i1, io_dout_en_2_0: i1, io_dout_en_2_1: i1, io_dout_en_2_2: i1, io_dout_en_2_3: i1, io_dout_en_3_0: i1, io_dout_en_3_1: i1, io_dout_en_3_2: i1, io_dout_en_3_3: i1)
    %ITRouter3.io_dout_0_0, %ITRouter3.io_dout_0_1, %ITRouter3.io_dout_0_2, %ITRouter3.io_dout_0_3 = hw.instance "ITRouter3" @Reg2PeRowRouter(clock: %clock: i1, reset: %reset: i1, io_start: %ITransController.io_router_3_start: i1, io_tileN: %ITransController.io_tile_n_out: i32, io_din_0_0: %interRegFile.io_dOut_0_0: i8, io_din_0_1: %interRegFile.io_dOut_0_1: i8, io_din_0_2: %interRegFile.io_dOut_0_2: i8, io_din_0_3: %interRegFile.io_dOut_0_3: i8, io_din_1_0: %interRegFile.io_dOut_1_0: i8, io_din_1_1: %interRegFile.io_dOut_1_1: i8, io_din_1_2: %interRegFile.io_dOut_1_2: i8, io_din_1_3: %interRegFile.io_dOut_1_3: i8, io_din_2_0: %interRegFile.io_dOut_2_0: i8, io_din_2_1: %interRegFile.io_dOut_2_1: i8, io_din_2_2: %interRegFile.io_dOut_2_2: i8, io_din_2_3: %interRegFile.io_dOut_2_3: i8, io_din_3_0: %interRegFile.io_dOut_3_0: i8, io_din_3_1: %interRegFile.io_dOut_3_1: i8, io_din_3_2: %interRegFile.io_dOut_3_2: i8, io_din_3_3: %interRegFile.io_dOut_3_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8)
    %ITRouter4.io_dout_0_0, %ITRouter4.io_dout_0_1, %ITRouter4.io_dout_0_2, %ITRouter4.io_dout_0_3, %ITRouter4.io_dout_1_0, %ITRouter4.io_dout_1_1, %ITRouter4.io_dout_1_2, %ITRouter4.io_dout_1_3, %ITRouter4.io_dout_2_0, %ITRouter4.io_dout_2_1, %ITRouter4.io_dout_2_2, %ITRouter4.io_dout_2_3, %ITRouter4.io_dout_3_0, %ITRouter4.io_dout_3_1, %ITRouter4.io_dout_3_2, %ITRouter4.io_dout_3_3, %ITRouter4.io_dout_en_0_0, %ITRouter4.io_dout_en_0_1, %ITRouter4.io_dout_en_0_2, %ITRouter4.io_dout_en_0_3, %ITRouter4.io_dout_en_1_0, %ITRouter4.io_dout_en_1_1, %ITRouter4.io_dout_en_1_2, %ITRouter4.io_dout_en_1_3, %ITRouter4.io_dout_en_2_0, %ITRouter4.io_dout_en_2_1, %ITRouter4.io_dout_en_2_2, %ITRouter4.io_dout_en_2_3, %ITRouter4.io_dout_en_3_0, %ITRouter4.io_dout_en_3_1, %ITRouter4.io_dout_en_3_2, %ITRouter4.io_dout_en_3_3 = hw.instance "ITRouter4" @Pe2RegRowRouter(clock: %clock: i1, reset: %reset: i1, io_tileN: %ITransController.io_tile_n_out: i32, io_start: %ITransController.io_router_4_start: i1, io_din_0_0: %PEITransGP2_0.io_dOut_0: i8, io_din_0_1: %PEITransGP2_0.io_dOut_1: i8, io_din_0_2: %PEITransGP2_0.io_dOut_2: i8, io_din_0_3: %PEITransGP2_0.io_dOut_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8, io_dout_1_0: i8, io_dout_1_1: i8, io_dout_1_2: i8, io_dout_1_3: i8, io_dout_2_0: i8, io_dout_2_1: i8, io_dout_2_2: i8, io_dout_2_3: i8, io_dout_3_0: i8, io_dout_3_1: i8, io_dout_3_2: i8, io_dout_3_3: i8, io_dout_en_0_0: i1, io_dout_en_0_1: i1, io_dout_en_0_2: i1, io_dout_en_0_3: i1, io_dout_en_1_0: i1, io_dout_en_1_1: i1, io_dout_en_1_2: i1, io_dout_en_1_3: i1, io_dout_en_2_0: i1, io_dout_en_2_1: i1, io_dout_en_2_2: i1, io_dout_en_2_3: i1, io_dout_en_3_0: i1, io_dout_en_3_1: i1, io_dout_en_3_2: i1, io_dout_en_3_3: i1)
    hw.output %outRegFile.io_dOut_0_0, %outRegFile.io_dOut_0_1, %outRegFile.io_dOut_0_2, %outRegFile.io_dOut_0_3, %outRegFile.io_dOut_1_0, %outRegFile.io_dOut_1_1, %outRegFile.io_dOut_1_2, %outRegFile.io_dOut_1_3, %outRegFile.io_dOut_2_0, %outRegFile.io_dOut_2_1, %outRegFile.io_dOut_2_2, %outRegFile.io_dOut_2_3, %outRegFile.io_dOut_3_0, %outRegFile.io_dOut_3_1, %outRegFile.io_dOut_3_2, %outRegFile.io_dOut_3_3 : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8
  }
  hw.module private @EWMController(%clock: i1, %reset: i1, %io_TILE_N: i32, %io_EWMStart: i1) -> (io_TILE_N_OUT: i32, io_RouterStart_1: i1, io_RouterStart_2: i1, io_RouterStart_3: i1, io_OutRegPPStart: i1) {
    %c1_i32 = hw.constant 1 : i32
    %c0_i2 = hw.constant 0 : i2
    %c1_i2 = hw.constant 1 : i2
    %c-1_i2 = hw.constant -1 : i2
    %c-2_i2 = hw.constant -2 : i2
    %c0_i32 = hw.constant 0 : i32
    %state = seq.firreg %14 clock %clock reset sync %reset, %c0_i2 : i2
    %tile_n = seq.firreg %2 clock %clock : i32
    %counter = seq.firreg %12 clock %clock reset sync %reset, %c0_i32 : i32
    %0 = comb.icmp bin eq %state, %c0_i2 {sv.namehint = "_T"} : i2
    %1 = comb.and bin %0, %io_EWMStart : i1
    %2 = comb.mux bin %1, %io_TILE_N, %tile_n : i32
    %3 = comb.mux bin %io_EWMStart, %c1_i2, %state : i2
    %4 = comb.icmp bin eq %state, %c1_i2 {sv.namehint = "_T_1"} : i2
    %5 = comb.icmp bin eq %counter, %c0_i32 {sv.namehint = "_T_5"} : i32
    %6 = comb.mux bin %5, %c-1_i2, %state : i2
    %7 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_1"} : i32
    %8 = comb.icmp bin ne %state, %c-2_i2 : i2
    %9 = comb.or %8, %5 : i1
    %10 = comb.mux bin %9, %counter, %7 : i32
    %11 = comb.mux bin %4, %c0_i32, %10 : i32
    %12 = comb.mux bin %0, %counter, %11 : i32
    %13 = hw.array_create %c0_i2, %6, %c-2_i2, %3 : i2
    %14 = hw.array_get %13[%state] : !hw.array<4xi2>, i2
    %15 = comb.icmp bin eq %state, %c1_i2 {sv.namehint = "_io_RouterStart_2_T"} : i2
    %16 = comb.icmp bin eq %state, %c-1_i2 {sv.namehint = "_io_OutRegPPStart_T"} : i2
    hw.output %tile_n, %15, %15, %16, %16 : i32, i1, i1, i1, i1
  }
  hw.module private @multArray(%io_dInA_0_0: i8, %io_dInA_0_1: i8, %io_dInA_0_2: i8, %io_dInA_0_3: i8, %io_dInB_0_0: i8, %io_dInB_0_1: i8, %io_dInB_0_2: i8, %io_dInB_0_3: i8) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8) {
    %0 = comb.mul %io_dInA_0_0, %io_dInB_0_0 : i8
    %1 = comb.mul %io_dInA_0_1, %io_dInB_0_1 : i8
    %2 = comb.mul %io_dInA_0_2, %io_dInB_0_2 : i8
    %3 = comb.mul %io_dInA_0_3, %io_dInB_0_3 : i8
    hw.output %0, %1, %2, %3 : i8, i8, i8, i8
  }
  hw.module private @RouterFSM_2(%clock: i1, %reset: i1, %io_start: i1, %io_tileN: i32, %io_ptr: i32) -> (io_output: i1, io_rst: i1) {
    %c1_i32 = hw.constant 1 : i32
    %false = hw.constant false
    %true = hw.constant true
    %c0_i32 = hw.constant 0 : i32
    %c3_i32 = hw.constant 3 : i32
    %state = seq.firreg %8 clock %clock reset sync %reset, %false : i1
    %counter = seq.firreg %13 clock %clock reset sync %reset, %c0_i32 : i32
    %tileN = seq.firreg %4 clock %clock : i32
    %0 = comb.xor bin %state, %true {sv.namehint = "_io_rst_T"} : i1
    %1 = comb.or %io_start, %state : i1
    %2 = comb.mux bin %io_start, %c0_i32, %counter : i32
    %3 = comb.and bin %0, %io_start : i1
    %4 = comb.mux bin %3, %io_tileN, %tileN : i32
    %5 = comb.icmp bin eq %counter, %tileN {sv.namehint = "_T_1"} : i32
    %6 = comb.xor %5, %true : i1
    %7 = comb.and %6, %state : i1
    %8 = comb.mux bin %state, %7, %1 : i1
    %9 = comb.icmp bin eq %io_ptr, %c3_i32 {sv.namehint = "_T_4"} : i32
    %10 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_1"} : i32
    %11 = comb.mux bin %9, %10, %counter : i32
    %12 = comb.mux bin %5, %c0_i32, %11 : i32
    %13 = comb.mux bin %state, %12, %2 : i32
    hw.output %state, %0 : i1, i1
  }
  hw.module private @Reg2PeRowRouter_1(%clock: i1, %reset: i1, %io_start: i1, %io_tileN: i32, %io_din_0_0: i8, %io_din_0_1: i8, %io_din_0_2: i8, %io_din_0_3: i8, %io_din_1_0: i8, %io_din_1_1: i8, %io_din_1_2: i8, %io_din_1_3: i8, %io_din_2_0: i8, %io_din_2_1: i8, %io_din_2_2: i8, %io_din_2_3: i8, %io_din_3_0: i8, %io_din_3_1: i8, %io_din_3_2: i8, %io_din_3_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8) {
    %c1_i32 = hw.constant 1 : i32
    %c0_i32 = hw.constant 0 : i32
    %c3_i32 = hw.constant 3 : i32
    %mem_0_0 = seq.firreg %8 clock %clock : i8
    %mem_0_1 = seq.firreg %12 clock %clock : i8
    %mem_0_2 = seq.firreg %16 clock %clock : i8
    %mem_0_3 = seq.firreg %20 clock %clock : i8
    %ptr = seq.firreg %4 clock %clock reset sync %reset, %c0_i32 : i32
    %fsm.io_output, %fsm.io_rst = hw.instance "fsm" @RouterFSM_2(clock: %clock: i1, reset: %reset: i1, io_start: %io_start: i1, io_tileN: %io_tileN: i32, io_ptr: %ptr: i32) -> (io_output: i1, io_rst: i1) {sv.namehint = "rst"}
    %0 = comb.icmp bin eq %ptr, %c3_i32 {sv.namehint = "_T_2"} : i32
    %1 = comb.add %ptr, %c1_i32 {sv.namehint = "_ptr_T_1"} : i32
    %2 = comb.mux bin %0, %c0_i32, %1 : i32
    %3 = comb.mux bin %fsm.io_output, %2, %ptr : i32
    %4 = comb.mux bin %fsm.io_rst, %c0_i32, %3 : i32
    %5 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_0_T_2"} : (i32) -> i2
    %6 = hw.array_create %io_din_3_0, %io_din_2_0, %io_din_1_0, %io_din_0_0 : i8
    %7 = hw.array_get %6[%5] : !hw.array<4xi8>, i2
    %8 = comb.mux bin %fsm.io_output, %7, %mem_0_0 : i8
    %9 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_1_T_2"} : (i32) -> i2
    %10 = hw.array_create %io_din_3_1, %io_din_2_1, %io_din_1_1, %io_din_0_1 : i8
    %11 = hw.array_get %10[%9] : !hw.array<4xi8>, i2
    %12 = comb.mux bin %fsm.io_output, %11, %mem_0_1 : i8
    %13 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_2_T_2"} : (i32) -> i2
    %14 = hw.array_create %io_din_3_2, %io_din_2_2, %io_din_1_2, %io_din_0_2 : i8
    %15 = hw.array_get %14[%13] : !hw.array<4xi8>, i2
    %16 = comb.mux bin %fsm.io_output, %15, %mem_0_2 : i8
    %17 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_3_T_2"} : (i32) -> i2
    %18 = hw.array_create %io_din_3_3, %io_din_2_3, %io_din_1_3, %io_din_0_3 : i8
    %19 = hw.array_get %18[%17] : !hw.array<4xi8>, i2
    %20 = comb.mux bin %fsm.io_output, %19, %mem_0_3 : i8
    hw.output %mem_0_0, %mem_0_1, %mem_0_2, %mem_0_3 : i8, i8, i8, i8
  }
  hw.module private @RouterFSM_3(%clock: i1, %reset: i1, %io_start: i1, %io_tileN: i32, %io_ptr: i32) -> (io_output: i1, io_rst: i1) {
    %c1_i32 = hw.constant 1 : i32
    %false = hw.constant false
    %true = hw.constant true
    %c0_i32 = hw.constant 0 : i32
    %c3_i32 = hw.constant 3 : i32
    %state = seq.firreg %8 clock %clock reset sync %reset, %false : i1
    %counter = seq.firreg %13 clock %clock reset sync %reset, %c0_i32 : i32
    %tileN = seq.firreg %4 clock %clock : i32
    %0 = comb.xor bin %state, %true {sv.namehint = "_io_rst_T"} : i1
    %1 = comb.or %io_start, %state : i1
    %2 = comb.mux bin %io_start, %c0_i32, %counter : i32
    %3 = comb.and bin %0, %io_start : i1
    %4 = comb.mux bin %3, %io_tileN, %tileN : i32
    %5 = comb.icmp bin eq %counter, %tileN {sv.namehint = "_T_1"} : i32
    %6 = comb.xor %5, %true : i1
    %7 = comb.and %6, %state : i1
    %8 = comb.mux bin %state, %7, %1 : i1
    %9 = comb.icmp bin eq %io_ptr, %c3_i32 {sv.namehint = "_T_4"} : i32
    %10 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_1"} : i32
    %11 = comb.mux bin %9, %10, %counter : i32
    %12 = comb.mux bin %5, %c0_i32, %11 : i32
    %13 = comb.mux bin %state, %12, %2 : i32
    hw.output %state, %0 : i1, i1
  }
  hw.module private @Reg2PeRowRouter_2(%clock: i1, %reset: i1, %io_start: i1, %io_tileN: i32, %io_din_0_0: i8, %io_din_0_1: i8, %io_din_0_2: i8, %io_din_0_3: i8, %io_din_1_0: i8, %io_din_1_1: i8, %io_din_1_2: i8, %io_din_1_3: i8, %io_din_2_0: i8, %io_din_2_1: i8, %io_din_2_2: i8, %io_din_2_3: i8, %io_din_3_0: i8, %io_din_3_1: i8, %io_din_3_2: i8, %io_din_3_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8) {
    %c1_i32 = hw.constant 1 : i32
    %c0_i32 = hw.constant 0 : i32
    %c3_i32 = hw.constant 3 : i32
    %mem_0_0 = seq.firreg %8 clock %clock : i8
    %mem_0_1 = seq.firreg %12 clock %clock : i8
    %mem_0_2 = seq.firreg %16 clock %clock : i8
    %mem_0_3 = seq.firreg %20 clock %clock : i8
    %ptr = seq.firreg %4 clock %clock reset sync %reset, %c0_i32 : i32
    %fsm.io_output, %fsm.io_rst = hw.instance "fsm" @RouterFSM_3(clock: %clock: i1, reset: %reset: i1, io_start: %io_start: i1, io_tileN: %io_tileN: i32, io_ptr: %ptr: i32) -> (io_output: i1, io_rst: i1) {sv.namehint = "rst"}
    %0 = comb.icmp bin eq %ptr, %c3_i32 {sv.namehint = "_T_2"} : i32
    %1 = comb.add %ptr, %c1_i32 {sv.namehint = "_ptr_T_1"} : i32
    %2 = comb.mux bin %0, %c0_i32, %1 : i32
    %3 = comb.mux bin %fsm.io_output, %2, %ptr : i32
    %4 = comb.mux bin %fsm.io_rst, %c0_i32, %3 : i32
    %5 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_0_T_2"} : (i32) -> i2
    %6 = hw.array_create %io_din_3_0, %io_din_2_0, %io_din_1_0, %io_din_0_0 : i8
    %7 = hw.array_get %6[%5] : !hw.array<4xi8>, i2
    %8 = comb.mux bin %fsm.io_output, %7, %mem_0_0 : i8
    %9 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_1_T_2"} : (i32) -> i2
    %10 = hw.array_create %io_din_3_1, %io_din_2_1, %io_din_1_1, %io_din_0_1 : i8
    %11 = hw.array_get %10[%9] : !hw.array<4xi8>, i2
    %12 = comb.mux bin %fsm.io_output, %11, %mem_0_1 : i8
    %13 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_2_T_2"} : (i32) -> i2
    %14 = hw.array_create %io_din_3_2, %io_din_2_2, %io_din_1_2, %io_din_0_2 : i8
    %15 = hw.array_get %14[%13] : !hw.array<4xi8>, i2
    %16 = comb.mux bin %fsm.io_output, %15, %mem_0_2 : i8
    %17 = comb.extract %ptr from 0 {sv.namehint = "_mem_0_3_T_2"} : (i32) -> i2
    %18 = hw.array_create %io_din_3_3, %io_din_2_3, %io_din_1_3, %io_din_0_3 : i8
    %19 = hw.array_get %18[%17] : !hw.array<4xi8>, i2
    %20 = comb.mux bin %fsm.io_output, %19, %mem_0_3 : i8
    hw.output %mem_0_0, %mem_0_1, %mem_0_2, %mem_0_3 : i8, i8, i8, i8
  }
  hw.module private @Pe2RegFSM_2(%clock: i1, %reset: i1, %io_tileN: i32, %io_start: i1) -> (io_ptr: i32, io_en: i1) {
    %c1_i32 = hw.constant 1 : i32
    %false = hw.constant false
    %true = hw.constant true
    %c-1_i32 = hw.constant -1 : i32
    %c0_i32 = hw.constant 0 : i32
    %c3_i32 = hw.constant 3 : i32
    %state = seq.firreg %12 clock %clock reset sync %reset, %false : i1
    %tile_n_reg = seq.firreg %2 clock %clock : i32
    %cnt_tile = seq.firreg %21 clock %clock : i32
    %cnt_route = seq.firreg %25 clock %clock : i32
    %0 = comb.xor bin %state, %true {sv.namehint = "_T"} : i1
    %1 = comb.and bin %0, %io_start : i1
    %2 = comb.mux bin %1, %io_tileN, %tile_n_reg : i32
    %3 = comb.mux bin %io_start, %c0_i32, %cnt_route : i32
    %4 = comb.mux bin %io_start, %c0_i32, %cnt_tile : i32
    %5 = comb.or %io_start, %state : i1
    %6 = comb.add %tile_n_reg, %c-1_i32 {sv.namehint = "_T_3"} : i32
    %7 = comb.icmp bin eq %cnt_tile, %6 {sv.namehint = "_T_4"} : i32
    %8 = comb.icmp bin eq %cnt_route, %c3_i32 {sv.namehint = "_T_7"} : i32
    %9 = comb.and bin %state, %7, %8 : i1
    %10 = comb.xor %9, %true : i1
    %11 = comb.and %10, %state : i1
    %12 = comb.mux bin %state, %11, %5 : i1
    %13 = comb.add %cnt_route, %c1_i32 {sv.namehint = "_cnt_route_T_1"} : i32
    %14 = comb.mux bin %8, %cnt_route, %13 : i32
    %15 = comb.icmp bin eq %cnt_route, %c3_i32 {sv.namehint = "_T_10"} : i32
    %16 = comb.add %cnt_tile, %c1_i32 {sv.namehint = "_cnt_tile_T_1"} : i32
    %17 = comb.xor %15, %true : i1
    %18 = comb.xor %state, %true : i1
    %19 = comb.or %18, %7, %17 : i1
    %20 = comb.mux bin %19, %cnt_tile, %16 : i32
    %21 = comb.mux bin %state, %20, %4 : i32
    %22 = comb.add %cnt_route, %c1_i32 {sv.namehint = "_cnt_route_T_3"} : i32
    %23 = comb.mux bin %15, %c0_i32, %22 : i32
    %24 = comb.mux bin %7, %14, %23 : i32
    %25 = comb.mux bin %state, %24, %3 : i32
    hw.output %cnt_route, %state : i32, i1
  }
  hw.module private @Pe2RegRowRouter_1(%clock: i1, %reset: i1, %io_tileN: i32, %io_start: i1, %io_din_0_0: i8, %io_din_0_1: i8, %io_din_0_2: i8, %io_din_0_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8, io_dout_1_0: i8, io_dout_1_1: i8, io_dout_1_2: i8, io_dout_1_3: i8, io_dout_2_0: i8, io_dout_2_1: i8, io_dout_2_2: i8, io_dout_2_3: i8, io_dout_3_0: i8, io_dout_3_1: i8, io_dout_3_2: i8, io_dout_3_3: i8, io_dout_en_0_0: i1, io_dout_en_0_1: i1, io_dout_en_0_2: i1, io_dout_en_0_3: i1, io_dout_en_1_0: i1, io_dout_en_1_1: i1, io_dout_en_1_2: i1, io_dout_en_1_3: i1, io_dout_en_2_0: i1, io_dout_en_2_1: i1, io_dout_en_2_2: i1, io_dout_en_2_3: i1, io_dout_en_3_0: i1, io_dout_en_3_1: i1, io_dout_en_3_2: i1, io_dout_en_3_3: i1) {
    %c0_i30 = hw.constant 0 : i30
    %c4_i32 = hw.constant 4 : i32
    %c3_i32 = hw.constant 3 : i32
    %c0_i31 = hw.constant 0 : i31
    %c2_i32 = hw.constant 2 : i32
    %c1_i32 = hw.constant 1 : i32
    %c0_i32 = hw.constant 0 : i32
    %c0_i8 = hw.constant 0 : i8
    %fsm.io_ptr, %fsm.io_en = hw.instance "fsm" @Pe2RegFSM_2(clock: %clock: i1, reset: %reset: i1, io_tileN: %io_tileN: i32, io_start: %io_start: i1) -> (io_ptr: i32, io_en: i1) {sv.namehint = "en"}
    %0 = comb.icmp bin eq %fsm.io_ptr, %c0_i32 {sv.namehint = "_T_15"} : i32
    %1 = comb.add %fsm.io_ptr, %c1_i32 {sv.namehint = "_T_2"} : i32
    %2 = comb.icmp bin ne %1, %c0_i32 {sv.namehint = "_T_3"} : i32
    %3 = comb.and bin %0, %2 {sv.namehint = "_T_4"} : i1
    %4 = comb.icmp bin ne %1, %c0_i32 {sv.namehint = "_T_8"} : i32
    %5 = comb.and bin %0, %4 {sv.namehint = "_T_9"} : i1
    %6 = comb.icmp bin ne %1, %c0_i32 {sv.namehint = "_T_13"} : i32
    %7 = comb.and bin %0, %6 {sv.namehint = "_T_14"} : i1
    %8 = comb.icmp bin ne %1, %c0_i32 {sv.namehint = "_T_18"} : i32
    %9 = comb.and bin %0, %8 {sv.namehint = "_T_19"} : i1
    %10 = comb.icmp bin ult %fsm.io_ptr, %c2_i32 {sv.namehint = "_T_35"} : i32
    %11 = comb.extract %1 from 1 : (i32) -> i31
    %12 = comb.icmp bin ne %11, %c0_i31 {sv.namehint = "_T_23"} : i31
    %13 = comb.and bin %10, %12 {sv.namehint = "_T_24"} : i1
    %14 = comb.extract %1 from 1 : (i32) -> i31
    %15 = comb.icmp bin ne %14, %c0_i31 {sv.namehint = "_T_28"} : i31
    %16 = comb.and bin %10, %15 {sv.namehint = "_T_29"} : i1
    %17 = comb.extract %1 from 1 : (i32) -> i31
    %18 = comb.icmp bin ne %17, %c0_i31 {sv.namehint = "_T_33"} : i31
    %19 = comb.and bin %10, %18 {sv.namehint = "_T_34"} : i1
    %20 = comb.extract %1 from 1 : (i32) -> i31
    %21 = comb.icmp bin ne %20, %c0_i31 {sv.namehint = "_T_38"} : i31
    %22 = comb.and bin %10, %21 {sv.namehint = "_T_39"} : i1
    %23 = comb.icmp bin ult %fsm.io_ptr, %c3_i32 {sv.namehint = "_T_55"} : i32
    %24 = comb.icmp bin ugt %1, %c2_i32 {sv.namehint = "_T_43"} : i32
    %25 = comb.and bin %23, %24 {sv.namehint = "_T_44"} : i1
    %26 = comb.icmp bin ugt %1, %c2_i32 {sv.namehint = "_T_48"} : i32
    %27 = comb.and bin %23, %26 {sv.namehint = "_T_49"} : i1
    %28 = comb.icmp bin ugt %1, %c2_i32 {sv.namehint = "_T_53"} : i32
    %29 = comb.and bin %23, %28 {sv.namehint = "_T_54"} : i1
    %30 = comb.icmp bin ugt %1, %c2_i32 {sv.namehint = "_T_58"} : i32
    %31 = comb.and bin %23, %30 {sv.namehint = "_T_59"} : i1
    %32 = comb.icmp bin ult %fsm.io_ptr, %c4_i32 {sv.namehint = "_T_75"} : i32
    %33 = comb.extract %1 from 2 : (i32) -> i30
    %34 = comb.icmp bin ne %33, %c0_i30 {sv.namehint = "_T_63"} : i30
    %35 = comb.and bin %32, %34 {sv.namehint = "_T_64"} : i1
    %36 = comb.extract %1 from 2 : (i32) -> i30
    %37 = comb.icmp bin ne %36, %c0_i30 {sv.namehint = "_T_68"} : i30
    %38 = comb.and bin %32, %37 {sv.namehint = "_T_69"} : i1
    %39 = comb.extract %1 from 2 : (i32) -> i30
    %40 = comb.icmp bin ne %39, %c0_i30 {sv.namehint = "_T_73"} : i30
    %41 = comb.and bin %32, %40 {sv.namehint = "_T_74"} : i1
    %42 = comb.extract %1 from 2 : (i32) -> i30
    %43 = comb.icmp bin ne %42, %c0_i30 {sv.namehint = "_T_78"} : i30
    %44 = comb.and bin %32, %43 {sv.namehint = "_T_79"} : i1
    %45 = comb.and bin %fsm.io_en, %3 : i1
    %46 = comb.mux bin %45, %io_din_0_0, %c0_i8 : i8
    %47 = comb.and %fsm.io_en, %3 : i1
    %48 = comb.and bin %fsm.io_en, %5 : i1
    %49 = comb.mux bin %48, %io_din_0_1, %c0_i8 : i8
    %50 = comb.and %fsm.io_en, %5 : i1
    %51 = comb.and bin %fsm.io_en, %7 : i1
    %52 = comb.mux bin %51, %io_din_0_2, %c0_i8 : i8
    %53 = comb.and %fsm.io_en, %7 : i1
    %54 = comb.and bin %fsm.io_en, %9 : i1
    %55 = comb.mux bin %54, %io_din_0_3, %c0_i8 : i8
    %56 = comb.and %fsm.io_en, %9 : i1
    %57 = comb.and bin %fsm.io_en, %13 : i1
    %58 = comb.mux bin %57, %io_din_0_0, %c0_i8 : i8
    %59 = comb.and %fsm.io_en, %13 : i1
    %60 = comb.and bin %fsm.io_en, %16 : i1
    %61 = comb.mux bin %60, %io_din_0_1, %c0_i8 : i8
    %62 = comb.and %fsm.io_en, %16 : i1
    %63 = comb.and bin %fsm.io_en, %19 : i1
    %64 = comb.mux bin %63, %io_din_0_2, %c0_i8 : i8
    %65 = comb.and %fsm.io_en, %19 : i1
    %66 = comb.and bin %fsm.io_en, %22 : i1
    %67 = comb.mux bin %66, %io_din_0_3, %c0_i8 : i8
    %68 = comb.and %fsm.io_en, %22 : i1
    %69 = comb.and bin %fsm.io_en, %25 : i1
    %70 = comb.mux bin %69, %io_din_0_0, %c0_i8 : i8
    %71 = comb.and %fsm.io_en, %25 : i1
    %72 = comb.and bin %fsm.io_en, %27 : i1
    %73 = comb.mux bin %72, %io_din_0_1, %c0_i8 : i8
    %74 = comb.and %fsm.io_en, %27 : i1
    %75 = comb.and bin %fsm.io_en, %29 : i1
    %76 = comb.mux bin %75, %io_din_0_2, %c0_i8 : i8
    %77 = comb.and %fsm.io_en, %29 : i1
    %78 = comb.and bin %fsm.io_en, %31 : i1
    %79 = comb.mux bin %78, %io_din_0_3, %c0_i8 : i8
    %80 = comb.and %fsm.io_en, %31 : i1
    %81 = comb.and bin %fsm.io_en, %35 : i1
    %82 = comb.mux bin %81, %io_din_0_0, %c0_i8 : i8
    %83 = comb.and %fsm.io_en, %35 : i1
    %84 = comb.and bin %fsm.io_en, %38 : i1
    %85 = comb.mux bin %84, %io_din_0_1, %c0_i8 : i8
    %86 = comb.and %fsm.io_en, %38 : i1
    %87 = comb.and bin %fsm.io_en, %41 : i1
    %88 = comb.mux bin %87, %io_din_0_2, %c0_i8 : i8
    %89 = comb.and %fsm.io_en, %41 : i1
    %90 = comb.and bin %fsm.io_en, %44 : i1
    %91 = comb.mux bin %90, %io_din_0_3, %c0_i8 : i8
    %92 = comb.and %fsm.io_en, %44 : i1
    hw.output %46, %49, %52, %55, %58, %61, %64, %67, %70, %73, %76, %79, %82, %85, %88, %91, %47, %50, %53, %56, %59, %62, %65, %68, %71, %74, %77, %80, %83, %86, %89, %92 : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1
  }
  hw.module private @PPRegFile_2(%clock: i1, %reset: i1, %io_ppSel: i1, %io_dIn_0_0: i8, %io_dIn_0_1: i8, %io_dIn_0_2: i8, %io_dIn_0_3: i8, %io_dIn_1_0: i8, %io_dIn_1_1: i8, %io_dIn_1_2: i8, %io_dIn_1_3: i8, %io_dIn_2_0: i8, %io_dIn_2_1: i8, %io_dIn_2_2: i8, %io_dIn_2_3: i8, %io_dIn_3_0: i8, %io_dIn_3_1: i8, %io_dIn_3_2: i8, %io_dIn_3_3: i8, %io_regEn_0_0: i1, %io_regEn_0_1: i1, %io_regEn_0_2: i1, %io_regEn_0_3: i1, %io_regEn_1_0: i1, %io_regEn_1_1: i1, %io_regEn_1_2: i1, %io_regEn_1_3: i1, %io_regEn_2_0: i1, %io_regEn_2_1: i1, %io_regEn_2_2: i1, %io_regEn_2_3: i1, %io_regEn_3_0: i1, %io_regEn_3_1: i1, %io_regEn_3_2: i1, %io_regEn_3_3: i1) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8, io_dOut_1_0: i8, io_dOut_1_1: i8, io_dOut_1_2: i8, io_dOut_1_3: i8, io_dOut_2_0: i8, io_dOut_2_1: i8, io_dOut_2_2: i8, io_dOut_2_3: i8, io_dOut_3_0: i8, io_dOut_3_1: i8, io_dOut_3_2: i8, io_dOut_3_3: i8) {
    %true = hw.constant true
    %c0_i8 = hw.constant 0 : i8
    %regAData_0_0 = seq.firreg %34 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_0_1 = seq.firreg %37 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_0_2 = seq.firreg %40 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_0_3 = seq.firreg %43 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_1_0 = seq.firreg %46 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_1_1 = seq.firreg %49 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_1_2 = seq.firreg %52 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_1_3 = seq.firreg %55 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_2_0 = seq.firreg %58 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_2_1 = seq.firreg %61 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_2_2 = seq.firreg %64 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_2_3 = seq.firreg %67 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_3_0 = seq.firreg %70 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_3_1 = seq.firreg %73 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_3_2 = seq.firreg %76 clock %clock reset sync %reset, %c0_i8 : i8
    %regAData_3_3 = seq.firreg %79 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_0_0 = seq.firreg %1 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_0_1 = seq.firreg %3 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_0_2 = seq.firreg %5 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_0_3 = seq.firreg %7 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_1_0 = seq.firreg %9 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_1_1 = seq.firreg %11 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_1_2 = seq.firreg %13 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_1_3 = seq.firreg %15 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_2_0 = seq.firreg %17 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_2_1 = seq.firreg %19 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_2_2 = seq.firreg %21 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_2_3 = seq.firreg %23 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_3_0 = seq.firreg %25 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_3_1 = seq.firreg %27 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_3_2 = seq.firreg %29 clock %clock reset sync %reset, %c0_i8 : i8
    %regBData_3_3 = seq.firreg %31 clock %clock reset sync %reset, %c0_i8 : i8
    %0 = comb.and bin %io_ppSel, %io_regEn_0_0 : i1
    %1 = comb.mux bin %0, %io_dIn_0_0, %regBData_0_0 : i8
    %2 = comb.and bin %io_ppSel, %io_regEn_0_1 : i1
    %3 = comb.mux bin %2, %io_dIn_0_1, %regBData_0_1 : i8
    %4 = comb.and bin %io_ppSel, %io_regEn_0_2 : i1
    %5 = comb.mux bin %4, %io_dIn_0_2, %regBData_0_2 : i8
    %6 = comb.and bin %io_ppSel, %io_regEn_0_3 : i1
    %7 = comb.mux bin %6, %io_dIn_0_3, %regBData_0_3 : i8
    %8 = comb.and bin %io_ppSel, %io_regEn_1_0 : i1
    %9 = comb.mux bin %8, %io_dIn_1_0, %regBData_1_0 : i8
    %10 = comb.and bin %io_ppSel, %io_regEn_1_1 : i1
    %11 = comb.mux bin %10, %io_dIn_1_1, %regBData_1_1 : i8
    %12 = comb.and bin %io_ppSel, %io_regEn_1_2 : i1
    %13 = comb.mux bin %12, %io_dIn_1_2, %regBData_1_2 : i8
    %14 = comb.and bin %io_ppSel, %io_regEn_1_3 : i1
    %15 = comb.mux bin %14, %io_dIn_1_3, %regBData_1_3 : i8
    %16 = comb.and bin %io_ppSel, %io_regEn_2_0 : i1
    %17 = comb.mux bin %16, %io_dIn_2_0, %regBData_2_0 : i8
    %18 = comb.and bin %io_ppSel, %io_regEn_2_1 : i1
    %19 = comb.mux bin %18, %io_dIn_2_1, %regBData_2_1 : i8
    %20 = comb.and bin %io_ppSel, %io_regEn_2_2 : i1
    %21 = comb.mux bin %20, %io_dIn_2_2, %regBData_2_2 : i8
    %22 = comb.and bin %io_ppSel, %io_regEn_2_3 : i1
    %23 = comb.mux bin %22, %io_dIn_2_3, %regBData_2_3 : i8
    %24 = comb.and bin %io_ppSel, %io_regEn_3_0 : i1
    %25 = comb.mux bin %24, %io_dIn_3_0, %regBData_3_0 : i8
    %26 = comb.and bin %io_ppSel, %io_regEn_3_1 : i1
    %27 = comb.mux bin %26, %io_dIn_3_1, %regBData_3_1 : i8
    %28 = comb.and bin %io_ppSel, %io_regEn_3_2 : i1
    %29 = comb.mux bin %28, %io_dIn_3_2, %regBData_3_2 : i8
    %30 = comb.and bin %io_ppSel, %io_regEn_3_3 : i1
    %31 = comb.mux bin %30, %io_dIn_3_3, %regBData_3_3 : i8
    %32 = comb.xor %io_regEn_0_0, %true : i1
    %33 = comb.or %io_ppSel, %32 : i1
    %34 = comb.mux bin %33, %regAData_0_0, %io_dIn_0_0 : i8
    %35 = comb.xor %io_regEn_0_1, %true : i1
    %36 = comb.or %io_ppSel, %35 : i1
    %37 = comb.mux bin %36, %regAData_0_1, %io_dIn_0_1 : i8
    %38 = comb.xor %io_regEn_0_2, %true : i1
    %39 = comb.or %io_ppSel, %38 : i1
    %40 = comb.mux bin %39, %regAData_0_2, %io_dIn_0_2 : i8
    %41 = comb.xor %io_regEn_0_3, %true : i1
    %42 = comb.or %io_ppSel, %41 : i1
    %43 = comb.mux bin %42, %regAData_0_3, %io_dIn_0_3 : i8
    %44 = comb.xor %io_regEn_1_0, %true : i1
    %45 = comb.or %io_ppSel, %44 : i1
    %46 = comb.mux bin %45, %regAData_1_0, %io_dIn_1_0 : i8
    %47 = comb.xor %io_regEn_1_1, %true : i1
    %48 = comb.or %io_ppSel, %47 : i1
    %49 = comb.mux bin %48, %regAData_1_1, %io_dIn_1_1 : i8
    %50 = comb.xor %io_regEn_1_2, %true : i1
    %51 = comb.or %io_ppSel, %50 : i1
    %52 = comb.mux bin %51, %regAData_1_2, %io_dIn_1_2 : i8
    %53 = comb.xor %io_regEn_1_3, %true : i1
    %54 = comb.or %io_ppSel, %53 : i1
    %55 = comb.mux bin %54, %regAData_1_3, %io_dIn_1_3 : i8
    %56 = comb.xor %io_regEn_2_0, %true : i1
    %57 = comb.or %io_ppSel, %56 : i1
    %58 = comb.mux bin %57, %regAData_2_0, %io_dIn_2_0 : i8
    %59 = comb.xor %io_regEn_2_1, %true : i1
    %60 = comb.or %io_ppSel, %59 : i1
    %61 = comb.mux bin %60, %regAData_2_1, %io_dIn_2_1 : i8
    %62 = comb.xor %io_regEn_2_2, %true : i1
    %63 = comb.or %io_ppSel, %62 : i1
    %64 = comb.mux bin %63, %regAData_2_2, %io_dIn_2_2 : i8
    %65 = comb.xor %io_regEn_2_3, %true : i1
    %66 = comb.or %io_ppSel, %65 : i1
    %67 = comb.mux bin %66, %regAData_2_3, %io_dIn_2_3 : i8
    %68 = comb.xor %io_regEn_3_0, %true : i1
    %69 = comb.or %io_ppSel, %68 : i1
    %70 = comb.mux bin %69, %regAData_3_0, %io_dIn_3_0 : i8
    %71 = comb.xor %io_regEn_3_1, %true : i1
    %72 = comb.or %io_ppSel, %71 : i1
    %73 = comb.mux bin %72, %regAData_3_1, %io_dIn_3_1 : i8
    %74 = comb.xor %io_regEn_3_2, %true : i1
    %75 = comb.or %io_ppSel, %74 : i1
    %76 = comb.mux bin %75, %regAData_3_2, %io_dIn_3_2 : i8
    %77 = comb.xor %io_regEn_3_3, %true : i1
    %78 = comb.or %io_ppSel, %77 : i1
    %79 = comb.mux bin %78, %regAData_3_3, %io_dIn_3_3 : i8
    %80 = comb.mux bin %io_ppSel, %regAData_0_0, %regBData_0_0 : i8
    %81 = comb.mux bin %io_ppSel, %regAData_0_1, %regBData_0_1 : i8
    %82 = comb.mux bin %io_ppSel, %regAData_0_2, %regBData_0_2 : i8
    %83 = comb.mux bin %io_ppSel, %regAData_0_3, %regBData_0_3 : i8
    %84 = comb.mux bin %io_ppSel, %regAData_1_0, %regBData_1_0 : i8
    %85 = comb.mux bin %io_ppSel, %regAData_1_1, %regBData_1_1 : i8
    %86 = comb.mux bin %io_ppSel, %regAData_1_2, %regBData_1_2 : i8
    %87 = comb.mux bin %io_ppSel, %regAData_1_3, %regBData_1_3 : i8
    %88 = comb.mux bin %io_ppSel, %regAData_2_0, %regBData_2_0 : i8
    %89 = comb.mux bin %io_ppSel, %regAData_2_1, %regBData_2_1 : i8
    %90 = comb.mux bin %io_ppSel, %regAData_2_2, %regBData_2_2 : i8
    %91 = comb.mux bin %io_ppSel, %regAData_2_3, %regBData_2_3 : i8
    %92 = comb.mux bin %io_ppSel, %regAData_3_0, %regBData_3_0 : i8
    %93 = comb.mux bin %io_ppSel, %regAData_3_1, %regBData_3_1 : i8
    %94 = comb.mux bin %io_ppSel, %regAData_3_2, %regBData_3_2 : i8
    %95 = comb.mux bin %io_ppSel, %regAData_3_3, %regBData_3_3 : i8
    hw.output %80, %81, %82, %83, %84, %85, %86, %87, %88, %89, %90, %91, %92, %93, %94, %95 : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8
  }
  hw.module private @PPRegFileController_2(%clock: i1, %reset: i1, %io_tile_n: i32, %io_PPStart: i1) -> (io_regPPSel: i1) {
    %c1_i32 = hw.constant 1 : i32
    %true = hw.constant true
    %c0_i2 = hw.constant 0 : i2
    %c0_i32 = hw.constant 0 : i32
    %c1_i2 = hw.constant 1 : i2
    %c-2_i2 = hw.constant -2 : i2
    %c3_i32 = hw.constant 3 : i32
    %state = seq.firreg %31 clock %clock reset sync %reset, %c0_i2 : i2
    %counter = seq.firreg %43 clock %clock reset sync %reset, %c0_i32 : i32
    %counter_tail = seq.firreg %38 clock %clock reset sync %reset, %c0_i32 : i32
    %tile_n_reg = seq.firreg %4 clock %clock : i32
    %0 = comb.icmp bin eq %state, %c0_i2 {sv.namehint = "_T"} : i2
    %1 = comb.mux bin %io_PPStart, %c1_i2, %state : i2
    %2 = comb.mux bin %io_PPStart, %c0_i32, %counter : i32
    %3 = comb.and bin %0, %io_PPStart : i1
    %4 = comb.mux bin %3, %io_tile_n, %tile_n_reg : i32
    %5 = comb.mux bin %io_PPStart, %c0_i32, %counter_tail : i32
    %6 = comb.icmp bin eq %state, %c1_i2 {sv.namehint = "_T_1"} : i2
    %7 = comb.icmp bin eq %counter_tail, %tile_n_reg {sv.namehint = "_T_2"} : i32
    %8 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_5"} : i32
    %9 = comb.mux bin %8, %c0_i2, %state : i2
    %10 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_1"} : i32
    %11 = comb.mux bin %8, %counter, %10 : i32
    %12 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_8"} : i32
    %13 = comb.mux bin %12, %c-2_i2, %state : i2
    %14 = comb.mux bin %7, %9, %13 : i2
    %15 = comb.add %counter_tail, %c1_i32 {sv.namehint = "_counter_tail_T_1"} : i32
    %16 = comb.xor %12, %true : i1
    %17 = comb.or %7, %16 : i1
    %18 = comb.mux bin %17, %counter_tail, %15 : i32
    %19 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_3"} : i32
    %20 = comb.mux bin %12, %c0_i32, %19 : i32
    %21 = comb.mux bin %7, %11, %20 : i32
    %22 = comb.icmp bin eq %counter_tail, %tile_n_reg {sv.namehint = "_T_10"} : i32
    %23 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_13"} : i32
    %24 = comb.mux bin %23, %c0_i2, %state : i2
    %25 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_5"} : i32
    %26 = comb.mux bin %23, %counter, %25 : i32
    %27 = comb.icmp bin eq %counter, %c3_i32 {sv.namehint = "_T_16"} : i32
    %28 = comb.mux bin %27, %c1_i2, %state : i2
    %29 = comb.mux bin %22, %24, %28 : i2
    %30 = hw.array_create %state, %29, %14, %1 : i2
    %31 = hw.array_get %30[%state] : !hw.array<4xi2>, i2
    %32 = comb.add %counter_tail, %c1_i32 {sv.namehint = "_counter_tail_T_3"} : i32
    %33 = comb.xor %27, %true : i1
    %34 = comb.icmp bin ne %state, %c-2_i2 : i2
    %35 = comb.or %34, %22, %33 : i1
    %36 = comb.mux bin %35, %counter_tail, %32 : i32
    %37 = comb.mux bin %6, %18, %36 : i32
    %38 = comb.mux bin %0, %5, %37 : i32
    %39 = comb.add %counter, %c1_i32 {sv.namehint = "_counter_T_7"} : i32
    %40 = comb.mux bin %27, %c0_i32, %39 : i32
    %41 = comb.mux bin %22, %26, %40 : i32
    %42 = hw.array_create %counter, %41, %21, %2 : i32
    %43 = hw.array_get %42[%state] : !hw.array<4xi32>, i2
    %44 = comb.icmp bin eq %state, %c-2_i2 {sv.namehint = "_io_regPPSel_T"} : i2
    hw.output %44 : i1
  }
  hw.module private @EWMModuleCombLogic(%clock: i1, %reset: i1, %io_tileN: i32, %io_EWMStart: i1, %io_dInD_0_0: i8, %io_dInD_0_1: i8, %io_dInD_0_2: i8, %io_dInD_0_3: i8, %io_dInD_1_0: i8, %io_dInD_1_1: i8, %io_dInD_1_2: i8, %io_dInD_1_3: i8, %io_dInD_2_0: i8, %io_dInD_2_1: i8, %io_dInD_2_2: i8, %io_dInD_2_3: i8, %io_dInD_3_0: i8, %io_dInD_3_1: i8, %io_dInD_3_2: i8, %io_dInD_3_3: i8, %io_dInV_0_0: i8, %io_dInV_0_1: i8, %io_dInV_0_2: i8, %io_dInV_0_3: i8, %io_dInV_1_0: i8, %io_dInV_1_1: i8, %io_dInV_1_2: i8, %io_dInV_1_3: i8, %io_dInV_2_0: i8, %io_dInV_2_1: i8, %io_dInV_2_2: i8, %io_dInV_2_3: i8, %io_dInV_3_0: i8, %io_dInV_3_1: i8, %io_dInV_3_2: i8, %io_dInV_3_3: i8) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8, io_dOut_1_0: i8, io_dOut_1_1: i8, io_dOut_1_2: i8, io_dOut_1_3: i8, io_dOut_2_0: i8, io_dOut_2_1: i8, io_dOut_2_2: i8, io_dOut_2_3: i8, io_dOut_3_0: i8, io_dOut_3_1: i8, io_dOut_3_2: i8, io_dOut_3_3: i8) {
    %EWMController.io_TILE_N_OUT, %EWMController.io_RouterStart_1, %EWMController.io_RouterStart_2, %EWMController.io_RouterStart_3, %EWMController.io_OutRegPPStart = hw.instance "EWMController" @EWMController(clock: %clock: i1, reset: %reset: i1, io_TILE_N: %io_tileN: i32, io_EWMStart: %io_EWMStart: i1) -> (io_TILE_N_OUT: i32, io_RouterStart_1: i1, io_RouterStart_2: i1, io_RouterStart_3: i1, io_OutRegPPStart: i1)
    %multArray.io_dOut_0_0, %multArray.io_dOut_0_1, %multArray.io_dOut_0_2, %multArray.io_dOut_0_3 = hw.instance "multArray" @multArray(io_dInA_0_0: %EWMRouter1.io_dout_0_0: i8, io_dInA_0_1: %EWMRouter1.io_dout_0_1: i8, io_dInA_0_2: %EWMRouter1.io_dout_0_2: i8, io_dInA_0_3: %EWMRouter1.io_dout_0_3: i8, io_dInB_0_0: %EWMRouter2.io_dout_0_0: i8, io_dInB_0_1: %EWMRouter2.io_dout_0_1: i8, io_dInB_0_2: %EWMRouter2.io_dout_0_2: i8, io_dInB_0_3: %EWMRouter2.io_dout_0_3: i8) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8)
    %EWMRouter1.io_dout_0_0, %EWMRouter1.io_dout_0_1, %EWMRouter1.io_dout_0_2, %EWMRouter1.io_dout_0_3 = hw.instance "EWMRouter1" @Reg2PeRowRouter_1(clock: %clock: i1, reset: %reset: i1, io_start: %EWMController.io_RouterStart_1: i1, io_tileN: %EWMController.io_TILE_N_OUT: i32, io_din_0_0: %io_dInD_0_0: i8, io_din_0_1: %io_dInD_0_1: i8, io_din_0_2: %io_dInD_0_2: i8, io_din_0_3: %io_dInD_0_3: i8, io_din_1_0: %io_dInD_1_0: i8, io_din_1_1: %io_dInD_1_1: i8, io_din_1_2: %io_dInD_1_2: i8, io_din_1_3: %io_dInD_1_3: i8, io_din_2_0: %io_dInD_2_0: i8, io_din_2_1: %io_dInD_2_1: i8, io_din_2_2: %io_dInD_2_2: i8, io_din_2_3: %io_dInD_2_3: i8, io_din_3_0: %io_dInD_3_0: i8, io_din_3_1: %io_dInD_3_1: i8, io_din_3_2: %io_dInD_3_2: i8, io_din_3_3: %io_dInD_3_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8)
    %EWMRouter2.io_dout_0_0, %EWMRouter2.io_dout_0_1, %EWMRouter2.io_dout_0_2, %EWMRouter2.io_dout_0_3 = hw.instance "EWMRouter2" @Reg2PeRowRouter_2(clock: %clock: i1, reset: %reset: i1, io_start: %EWMController.io_RouterStart_2: i1, io_tileN: %EWMController.io_TILE_N_OUT: i32, io_din_0_0: %io_dInV_0_0: i8, io_din_0_1: %io_dInV_0_1: i8, io_din_0_2: %io_dInV_0_2: i8, io_din_0_3: %io_dInV_0_3: i8, io_din_1_0: %io_dInV_1_0: i8, io_din_1_1: %io_dInV_1_1: i8, io_din_1_2: %io_dInV_1_2: i8, io_din_1_3: %io_dInV_1_3: i8, io_din_2_0: %io_dInV_2_0: i8, io_din_2_1: %io_dInV_2_1: i8, io_din_2_2: %io_dInV_2_2: i8, io_din_2_3: %io_dInV_2_3: i8, io_din_3_0: %io_dInV_3_0: i8, io_din_3_1: %io_dInV_3_1: i8, io_din_3_2: %io_dInV_3_2: i8, io_din_3_3: %io_dInV_3_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8)
    %EWMRouter3.io_dout_0_0, %EWMRouter3.io_dout_0_1, %EWMRouter3.io_dout_0_2, %EWMRouter3.io_dout_0_3, %EWMRouter3.io_dout_1_0, %EWMRouter3.io_dout_1_1, %EWMRouter3.io_dout_1_2, %EWMRouter3.io_dout_1_3, %EWMRouter3.io_dout_2_0, %EWMRouter3.io_dout_2_1, %EWMRouter3.io_dout_2_2, %EWMRouter3.io_dout_2_3, %EWMRouter3.io_dout_3_0, %EWMRouter3.io_dout_3_1, %EWMRouter3.io_dout_3_2, %EWMRouter3.io_dout_3_3, %EWMRouter3.io_dout_en_0_0, %EWMRouter3.io_dout_en_0_1, %EWMRouter3.io_dout_en_0_2, %EWMRouter3.io_dout_en_0_3, %EWMRouter3.io_dout_en_1_0, %EWMRouter3.io_dout_en_1_1, %EWMRouter3.io_dout_en_1_2, %EWMRouter3.io_dout_en_1_3, %EWMRouter3.io_dout_en_2_0, %EWMRouter3.io_dout_en_2_1, %EWMRouter3.io_dout_en_2_2, %EWMRouter3.io_dout_en_2_3, %EWMRouter3.io_dout_en_3_0, %EWMRouter3.io_dout_en_3_1, %EWMRouter3.io_dout_en_3_2, %EWMRouter3.io_dout_en_3_3 = hw.instance "EWMRouter3" @Pe2RegRowRouter_1(clock: %clock: i1, reset: %reset: i1, io_tileN: %EWMController.io_TILE_N_OUT: i32, io_start: %EWMController.io_RouterStart_3: i1, io_din_0_0: %multArray.io_dOut_0_0: i8, io_din_0_1: %multArray.io_dOut_0_1: i8, io_din_0_2: %multArray.io_dOut_0_2: i8, io_din_0_3: %multArray.io_dOut_0_3: i8) -> (io_dout_0_0: i8, io_dout_0_1: i8, io_dout_0_2: i8, io_dout_0_3: i8, io_dout_1_0: i8, io_dout_1_1: i8, io_dout_1_2: i8, io_dout_1_3: i8, io_dout_2_0: i8, io_dout_2_1: i8, io_dout_2_2: i8, io_dout_2_3: i8, io_dout_3_0: i8, io_dout_3_1: i8, io_dout_3_2: i8, io_dout_3_3: i8, io_dout_en_0_0: i1, io_dout_en_0_1: i1, io_dout_en_0_2: i1, io_dout_en_0_3: i1, io_dout_en_1_0: i1, io_dout_en_1_1: i1, io_dout_en_1_2: i1, io_dout_en_1_3: i1, io_dout_en_2_0: i1, io_dout_en_2_1: i1, io_dout_en_2_2: i1, io_dout_en_2_3: i1, io_dout_en_3_0: i1, io_dout_en_3_1: i1, io_dout_en_3_2: i1, io_dout_en_3_3: i1)
    %outRegFile.io_dOut_0_0, %outRegFile.io_dOut_0_1, %outRegFile.io_dOut_0_2, %outRegFile.io_dOut_0_3, %outRegFile.io_dOut_1_0, %outRegFile.io_dOut_1_1, %outRegFile.io_dOut_1_2, %outRegFile.io_dOut_1_3, %outRegFile.io_dOut_2_0, %outRegFile.io_dOut_2_1, %outRegFile.io_dOut_2_2, %outRegFile.io_dOut_2_3, %outRegFile.io_dOut_3_0, %outRegFile.io_dOut_3_1, %outRegFile.io_dOut_3_2, %outRegFile.io_dOut_3_3 = hw.instance "outRegFile" @PPRegFile_2(clock: %clock: i1, reset: %reset: i1, io_ppSel: %outRegPPController.io_regPPSel: i1, io_dIn_0_0: %EWMRouter3.io_dout_0_0: i8, io_dIn_0_1: %EWMRouter3.io_dout_0_1: i8, io_dIn_0_2: %EWMRouter3.io_dout_0_2: i8, io_dIn_0_3: %EWMRouter3.io_dout_0_3: i8, io_dIn_1_0: %EWMRouter3.io_dout_1_0: i8, io_dIn_1_1: %EWMRouter3.io_dout_1_1: i8, io_dIn_1_2: %EWMRouter3.io_dout_1_2: i8, io_dIn_1_3: %EWMRouter3.io_dout_1_3: i8, io_dIn_2_0: %EWMRouter3.io_dout_2_0: i8, io_dIn_2_1: %EWMRouter3.io_dout_2_1: i8, io_dIn_2_2: %EWMRouter3.io_dout_2_2: i8, io_dIn_2_3: %EWMRouter3.io_dout_2_3: i8, io_dIn_3_0: %EWMRouter3.io_dout_3_0: i8, io_dIn_3_1: %EWMRouter3.io_dout_3_1: i8, io_dIn_3_2: %EWMRouter3.io_dout_3_2: i8, io_dIn_3_3: %EWMRouter3.io_dout_3_3: i8, io_regEn_0_0: %EWMRouter3.io_dout_en_0_0: i1, io_regEn_0_1: %EWMRouter3.io_dout_en_0_1: i1, io_regEn_0_2: %EWMRouter3.io_dout_en_0_2: i1, io_regEn_0_3: %EWMRouter3.io_dout_en_0_3: i1, io_regEn_1_0: %EWMRouter3.io_dout_en_1_0: i1, io_regEn_1_1: %EWMRouter3.io_dout_en_1_1: i1, io_regEn_1_2: %EWMRouter3.io_dout_en_1_2: i1, io_regEn_1_3: %EWMRouter3.io_dout_en_1_3: i1, io_regEn_2_0: %EWMRouter3.io_dout_en_2_0: i1, io_regEn_2_1: %EWMRouter3.io_dout_en_2_1: i1, io_regEn_2_2: %EWMRouter3.io_dout_en_2_2: i1, io_regEn_2_3: %EWMRouter3.io_dout_en_2_3: i1, io_regEn_3_0: %EWMRouter3.io_dout_en_3_0: i1, io_regEn_3_1: %EWMRouter3.io_dout_en_3_1: i1, io_regEn_3_2: %EWMRouter3.io_dout_en_3_2: i1, io_regEn_3_3: %EWMRouter3.io_dout_en_3_3: i1) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8, io_dOut_1_0: i8, io_dOut_1_1: i8, io_dOut_1_2: i8, io_dOut_1_3: i8, io_dOut_2_0: i8, io_dOut_2_1: i8, io_dOut_2_2: i8, io_dOut_2_3: i8, io_dOut_3_0: i8, io_dOut_3_1: i8, io_dOut_3_2: i8, io_dOut_3_3: i8)
    %outRegPPController.io_regPPSel = hw.instance "outRegPPController" @PPRegFileController_2(clock: %clock: i1, reset: %reset: i1, io_tile_n: %EWMController.io_TILE_N_OUT: i32, io_PPStart: %EWMController.io_OutRegPPStart: i1) -> (io_regPPSel: i1)
    hw.output %outRegFile.io_dOut_0_0, %outRegFile.io_dOut_0_1, %outRegFile.io_dOut_0_2, %outRegFile.io_dOut_0_3, %outRegFile.io_dOut_1_0, %outRegFile.io_dOut_1_1, %outRegFile.io_dOut_1_2, %outRegFile.io_dOut_1_3, %outRegFile.io_dOut_2_0, %outRegFile.io_dOut_2_1, %outRegFile.io_dOut_2_2, %outRegFile.io_dOut_2_3, %outRegFile.io_dOut_3_0, %outRegFile.io_dOut_3_1, %outRegFile.io_dOut_3_2, %outRegFile.io_dOut_3_3 : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8
  }
  hw.module private @WinogradAfterConvert(%clock: i1, %reset: i1, %io_A: i8, %io_B: i8, %io_C: i8, %io_D: i8, %io_inValid: i1, %io_leftConvertEn: i1, %io_rightConvertEn: i1) -> (io_Aout: i8, io_Bout: i8, io_Cout: i8, io_Dout: i8, io_outValid: i1) {
    %c0_i8 = hw.constant 0 : i8
    %c0_i10 = hw.constant 0 : i10
    %REG = seq.firreg %io_inValid clock %clock : i1
    %0 = comb.add %io_A, %io_C {sv.namehint = "_leftConvertOut_0_T_1"} : i8
    %1 = comb.add %io_B, %io_D {sv.namehint = "_leftConvertOut_1_T_1"} : i8
    %2 = comb.sub %io_A, %io_C {sv.namehint = "_leftConvertOut_2_T_1"} : i8
    %3 = comb.sub %io_B, %io_D {sv.namehint = "_leftConvertOut_3_T_1"} : i8
    %4 = comb.mux bin %io_leftConvertEn, %0, %io_A {sv.namehint = "leftConvertOut_0"} : i8
    %5 = comb.mux bin %io_leftConvertEn, %1, %io_B {sv.namehint = "leftConvertOut_1"} : i8
    %6 = comb.mux bin %io_leftConvertEn, %2, %io_C {sv.namehint = "leftConvertOut_2"} : i8
    %7 = comb.mux bin %io_leftConvertEn, %3, %io_D {sv.namehint = "leftConvertOut_3"} : i8
    %8 = comb.add %4, %5 {sv.namehint = "_rightConvertOut_0_T_1"} : i8
    %9 = comb.sub %4, %5 {sv.namehint = "_rightConvertOut_1_T_1"} : i8
    %10 = comb.add %6, %7 {sv.namehint = "_rightConvertOut_2_T_1"} : i8
    %11 = comb.sub %6, %7 {sv.namehint = "_rightConvertOut_3_T_1"} : i8
    %regA = seq.firreg %16 clock %clock reset sync %reset, %c0_i10 : i10
    %regB = seq.firreg %21 clock %clock reset sync %reset, %c0_i10 : i10
    %regC = seq.firreg %26 clock %clock reset sync %reset, %c0_i10 : i10
    %regD = seq.firreg %31 clock %clock reset sync %reset, %c0_i10 : i10
    %12 = comb.mux %io_leftConvertEn, %0, %io_A : i8
    %13 = comb.mux bin %io_rightConvertEn, %8, %12 {sv.namehint = "_regA_T_5"} : i8
    %14 = comb.extract %13 from 7 : (i8) -> i1
    %15 = comb.replicate %14 : (i1) -> i2
    %16 = comb.concat %15, %13 : i2, i8
    %17 = comb.mux %io_leftConvertEn, %1, %io_B : i8
    %18 = comb.mux bin %io_rightConvertEn, %9, %17 {sv.namehint = "_regB_T_5"} : i8
    %19 = comb.extract %18 from 7 : (i8) -> i1
    %20 = comb.replicate %19 : (i1) -> i2
    %21 = comb.concat %20, %18 : i2, i8
    %22 = comb.mux %io_leftConvertEn, %2, %io_C : i8
    %23 = comb.mux bin %io_rightConvertEn, %10, %22 {sv.namehint = "_regC_T_5"} : i8
    %24 = comb.extract %23 from 7 : (i8) -> i1
    %25 = comb.replicate %24 : (i1) -> i2
    %26 = comb.concat %25, %23 : i2, i8
    %27 = comb.mux %io_leftConvertEn, %3, %io_D : i8
    %28 = comb.mux bin %io_rightConvertEn, %11, %27 {sv.namehint = "_regD_T_5"} : i8
    %29 = comb.extract %28 from 7 : (i8) -> i1
    %30 = comb.replicate %29 : (i1) -> i2
    %31 = comb.concat %30, %28 : i2, i8
    %32 = comb.extract %regA from 0 : (i10) -> i8
    %33 = comb.mux bin %REG, %32, %c0_i8 : i8
    %34 = comb.extract %regB from 0 : (i10) -> i8
    %35 = comb.mux bin %REG, %34, %c0_i8 : i8
    %36 = comb.extract %regC from 0 : (i10) -> i8
    %37 = comb.mux bin %REG, %36, %c0_i8 : i8
    %38 = comb.extract %regD from 0 : (i10) -> i8
    %39 = comb.mux bin %REG, %38, %c0_i8 : i8
    %io_outValid_REG = seq.firreg %io_inValid clock %clock : i1
    hw.output %33, %35, %37, %39, %io_outValid_REG : i8, i8, i8, i8, i1
  }
  hw.module private @ShifterMux(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_1(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_2(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_3(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_4(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_5(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_6(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_7(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_8(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_9(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_10(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_11(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_12(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_13(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_14(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @ShifterMux_15(%clock: i1, %reset: i1, %io_dataIn: i8) -> (io_dataOut: i8) {
    %c0_i8 = hw.constant 0 : i8
    %selectedShiftOutput = seq.firreg %io_dataIn clock %clock reset sync %reset, %c0_i8 : i8
    hw.output %selectedShiftOutput : i8
  }
  hw.module private @Shifter(%clock: i1, %reset: i1, %io_convertCntDelay_0_0: i4, %io_convertCntDelay_1_1: i4, %io_inValid: i1, %io_convertCnt_0: i4, %io_convertCnt_1: i4, %io_input_0: i8, %io_input_1: i8, %io_input_2: i8, %io_input_3: i8) -> (io_outValid: i1, io_shiftOut_0_0: i8, io_shiftOut_0_1: i8, io_shiftOut_0_2: i8, io_shiftOut_0_3: i8, io_shiftOut_1_0: i8, io_shiftOut_1_1: i8, io_shiftOut_1_2: i8, io_shiftOut_1_3: i8, io_shiftOut_2_0: i8, io_shiftOut_2_1: i8, io_shiftOut_2_2: i8, io_shiftOut_2_3: i8, io_shiftOut_3_0: i8, io_shiftOut_3_1: i8, io_shiftOut_3_2: i8, io_shiftOut_3_3: i8) {
    %c-2_i2 = hw.constant -2 : i2
    %c0_i4 = hw.constant 0 : i4
    %c0_i2 = hw.constant 0 : i2
    %c-1_i2 = hw.constant -1 : i2
    %false = hw.constant false
    %c-2147483646_i32 = hw.constant -2147483646 : i32
    %true = hw.constant true
    %c1_i4 = hw.constant 1 : i4
    %leftScaleShift_0 = seq.firreg %14 clock %clock reset sync %reset, %c0_i2 : i2
    %leftScaleShift_1 = seq.firreg %23 clock %clock reset sync %reset, %c0_i2 : i2
    %leftSuberShift = seq.firreg %4 clock %clock reset sync %reset, %c0_i2 : i2
    %0 = comb.icmp bin eq %io_convertCnt_0, %c0_i4 {sv.namehint = "_leftScaleShift_1_T"} : i4
    %1 = comb.extract %io_convertCnt_0 from 0 : (i4) -> i2
    %2 = comb.add %1, %c-1_i2 : i2
    %3 = comb.mux %0, %c0_i2, %2 : i2
    %4 = comb.mux %io_inValid, %3, %leftSuberShift : i2
    %5 = comb.xor bin %reset, %true {sv.namehint = "_T_1"} : i1
    %6 = comb.icmp bin eq %io_convertCntDelay_0_0, %c0_i4 {sv.namehint = "_distanceLeft_T"} : i4
    %7 = comb.mux bin %6, %c1_i4, %io_convertCntDelay_0_0 {sv.namehint = "_distanceLeft_T_1"} : i4
    %8 = comb.sub %io_convertCnt_0, %7 {sv.namehint = "distanceLeft"} : i4
    %9 = comb.icmp bin eq %io_convertCnt_0, %c1_i4 {sv.namehint = "_leftScaleShift_1_T_1"} : i4
    %10 = comb.or bin %0, %9 {sv.namehint = "_leftScaleShift_0_T_2"} : i1
    %11 = comb.icmp bin eq %8, %c0_i4 {sv.namehint = "_leftScaleShift_1_T_3"} : i4
    %12 = comb.icmp bin eq %8, %c1_i4 {sv.namehint = "_leftScaleShift_1_T_4"} : i4
    %13 = comb.and %io_inValid, %10 : i1
    %14 = comb.mux %13, %c0_i2, %leftScaleShift_0 : i2
    %15 = comb.xor bin %reset, %true {sv.namehint = "_T_3"} : i1
    %16 = comb.or bin %0, %9 {sv.namehint = "_leftScaleShift_1_T_2"} : i1
    %17 = comb.extract %8 from 0 : (i4) -> i1
    %18 = comb.concat %17, %false : i1, i1
    %19 = comb.mux %12, %c-2_i2, %18 : i2
    %20 = comb.mux %11, %c0_i2, %19 : i2
    %21 = comb.add %leftScaleShift_1, %20 : i2
    %22 = comb.mux %16, %c0_i2, %21 : i2
    %23 = comb.mux %io_inValid, %22, %leftScaleShift_1 : i2
    %24 = comb.xor bin %reset, %true {sv.namehint = "_T_5"} : i1
    %25 = comb.xor bin %reset, %true {sv.namehint = "_T_7"} : i1
    %26 = comb.xor bin %reset, %true {sv.namehint = "_T_9"} : i1
    sv.ifdef  "SYNTHESIS" {
    } else {
      sv.always posedge %clock {
        %PRINTF_COND_ = sv.macro.ref< "PRINTF_COND_"> : i1
        %27 = comb.and bin %PRINTF_COND_, %5 : i1
        sv.if %27 {
          sv.fwrite %c-2147483646_i32, "leftSuberShift:%d\0A"(%leftSuberShift) : i2
        }
        %28 = comb.and bin %PRINTF_COND_, %15 : i1
        sv.if %28 {
          sv.fwrite %c-2147483646_i32, "leftScaleShift:%d%d\0A"(%leftScaleShift_0, %false) : i2, i1
        }
        %29 = comb.and bin %PRINTF_COND_, %24 : i1
        sv.if %29 {
          sv.fwrite %c-2147483646_i32, "leftScaleShift:%d%d\0A"(%leftScaleShift_1, %c-2_i2) : i2, i2
        }
        %30 = comb.and bin %PRINTF_COND_, %25 : i1
        sv.if %30 {
          sv.fwrite %c-2147483646_i32, "io.convertCnt(1) - io.convertCntDelay(1)(0):\0A%d%d\0A"(%io_convertCnt_1, %io_convertCntDelay_1_1) : i4, i4
        }
        %31 = comb.and bin %PRINTF_COND_, %26 : i1
        sv.if %31 {
          sv.fwrite %c-2147483646_i32, "io.convertCnt(1) - io.convertCntDelay(1)(0):\0A%d%d\0A"(%io_convertCnt_1, %io_convertCntDelay_1_1) : i4, i4
        }
      }
    }
    %shifterMux0.io_dataOut = hw.instance "shifterMux0" @ShifterMux(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_0: i8) -> (io_dataOut: i8)
    %shifterMux1.io_dataOut = hw.instance "shifterMux1" @ShifterMux_1(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_1: i8) -> (io_dataOut: i8)
    %shifterMux2.io_dataOut = hw.instance "shifterMux2" @ShifterMux_2(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_2: i8) -> (io_dataOut: i8)
    %shifterMux3.io_dataOut = hw.instance "shifterMux3" @ShifterMux_3(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_3: i8) -> (io_dataOut: i8)
    %shifterMux0_1.io_dataOut = hw.instance "shifterMux0_1" @ShifterMux_4(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_0: i8) -> (io_dataOut: i8)
    %shifterMux1_1.io_dataOut = hw.instance "shifterMux1_1" @ShifterMux_5(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_1: i8) -> (io_dataOut: i8)
    %shifterMux2_1.io_dataOut = hw.instance "shifterMux2_1" @ShifterMux_6(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_2: i8) -> (io_dataOut: i8)
    %shifterMux3_1.io_dataOut = hw.instance "shifterMux3_1" @ShifterMux_7(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_3: i8) -> (io_dataOut: i8)
    %shifterMux0_2.io_dataOut = hw.instance "shifterMux0_2" @ShifterMux_8(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_0: i8) -> (io_dataOut: i8)
    %shifterMux1_2.io_dataOut = hw.instance "shifterMux1_2" @ShifterMux_9(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_1: i8) -> (io_dataOut: i8)
    %shifterMux2_2.io_dataOut = hw.instance "shifterMux2_2" @ShifterMux_10(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_2: i8) -> (io_dataOut: i8)
    %shifterMux3_2.io_dataOut = hw.instance "shifterMux3_2" @ShifterMux_11(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_3: i8) -> (io_dataOut: i8)
    %shifterMux0_3.io_dataOut = hw.instance "shifterMux0_3" @ShifterMux_12(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_0: i8) -> (io_dataOut: i8)
    %shifterMux1_3.io_dataOut = hw.instance "shifterMux1_3" @ShifterMux_13(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_1: i8) -> (io_dataOut: i8)
    %shifterMux2_3.io_dataOut = hw.instance "shifterMux2_3" @ShifterMux_14(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_2: i8) -> (io_dataOut: i8)
    %shifterMux3_3.io_dataOut = hw.instance "shifterMux3_3" @ShifterMux_15(clock: %clock: i1, reset: %reset: i1, io_dataIn: %io_input_3: i8) -> (io_dataOut: i8)
    %io_outValid_REG = seq.firreg %io_inValid clock %clock : i1
    hw.output %io_outValid_REG, %shifterMux0.io_dataOut, %shifterMux1.io_dataOut, %shifterMux0_1.io_dataOut, %shifterMux1_1.io_dataOut, %shifterMux2.io_dataOut, %shifterMux3.io_dataOut, %shifterMux2_1.io_dataOut, %shifterMux3_1.io_dataOut, %shifterMux0_2.io_dataOut, %shifterMux1_2.io_dataOut, %shifterMux0_3.io_dataOut, %shifterMux1_3.io_dataOut, %shifterMux2_2.io_dataOut, %shifterMux3_2.io_dataOut, %shifterMux2_3.io_dataOut, %shifterMux3_3.io_dataOut : i1, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8
  }
  hw.module private @SignedAddsubBypass(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8) -> (io_C: i8) {
    %0 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %1 = comb.extract %0 from 7 : (i8) -> i1
    %2 = comb.concat %1, %0 {sv.namehint = "Cout"} : i1, i8
    %C_REG = seq.firreg %3 clock %clock : i9
    %3 = comb.mux bin %io_CE, %2, %C_REG : i9
    %4 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %4 : i8
  }
  hw.module private @SignedAddsubBypass_1(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8, %io_Bzero: i1) -> (io_C: i8) {
    %0 = comb.extract %io_A from 7 : (i8) -> i1
    %1 = comb.concat %0, %io_A : i1, i8
    %2 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %3 = comb.extract %2 from 7 : (i8) -> i1
    %4 = comb.concat %3, %2 : i1, i8
    %5 = comb.mux bin %io_Bzero, %1, %4 {sv.namehint = "Cout"} : i9
    %C_REG = seq.firreg %6 clock %clock : i9
    %6 = comb.mux bin %io_CE, %5, %C_REG : i9
    %7 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %7 : i8
  }
  hw.module private @SignedAddsubBypass_2(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8, %io_Bzero: i1) -> (io_C: i8) {
    %0 = comb.extract %io_A from 7 : (i8) -> i1
    %1 = comb.concat %0, %io_A : i1, i8
    %2 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %3 = comb.extract %2 from 7 : (i8) -> i1
    %4 = comb.concat %3, %2 : i1, i8
    %5 = comb.mux bin %io_Bzero, %1, %4 {sv.namehint = "Cout"} : i9
    %C_REG = seq.firreg %6 clock %clock : i9
    %6 = comb.mux bin %io_CE, %5, %C_REG : i9
    %7 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %7 : i8
  }
  hw.module private @SignedAddsubBypass_3(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8) -> (io_C: i8) {
    %0 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %1 = comb.extract %0 from 7 : (i8) -> i1
    %2 = comb.concat %1, %0 {sv.namehint = "Cout"} : i1, i8
    %C_REG = seq.firreg %3 clock %clock : i9
    %3 = comb.mux bin %io_CE, %2, %C_REG : i9
    %4 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %4 : i8
  }
  hw.module private @SignedAddsubBypass_4(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8, %io_Bzero: i1) -> (io_C: i8) {
    %0 = comb.extract %io_A from 7 : (i8) -> i1
    %1 = comb.concat %0, %io_A : i1, i8
    %2 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %3 = comb.extract %2 from 7 : (i8) -> i1
    %4 = comb.concat %3, %2 : i1, i8
    %5 = comb.mux bin %io_Bzero, %1, %4 {sv.namehint = "Cout"} : i9
    %C_REG = seq.firreg %6 clock %clock : i9
    %6 = comb.mux bin %io_CE, %5, %C_REG : i9
    %7 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %7 : i8
  }
  hw.module private @SignedAddsubBypass_5(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8, %io_Bzero: i1) -> (io_C: i8) {
    %0 = comb.extract %io_A from 7 : (i8) -> i1
    %1 = comb.concat %0, %io_A : i1, i8
    %2 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %3 = comb.extract %2 from 7 : (i8) -> i1
    %4 = comb.concat %3, %2 : i1, i8
    %5 = comb.mux bin %io_Bzero, %1, %4 {sv.namehint = "Cout"} : i9
    %C_REG = seq.firreg %6 clock %clock : i9
    %6 = comb.mux bin %io_CE, %5, %C_REG : i9
    %7 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %7 : i8
  }
  hw.module private @SignedAddsubBypass_6(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8, %io_Bzero: i1) -> (io_C: i8) {
    %0 = comb.extract %io_A from 7 : (i8) -> i1
    %1 = comb.concat %0, %io_A : i1, i8
    %2 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %3 = comb.extract %2 from 7 : (i8) -> i1
    %4 = comb.concat %3, %2 : i1, i8
    %5 = comb.mux bin %io_Bzero, %1, %4 {sv.namehint = "Cout"} : i9
    %C_REG = seq.firreg %6 clock %clock : i9
    %6 = comb.mux bin %io_CE, %5, %C_REG : i9
    %7 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %7 : i8
  }
  hw.module private @SignedAddsubBypass_7(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8, %io_Bzero: i1) -> (io_C: i8) {
    %0 = comb.extract %io_A from 7 : (i8) -> i1
    %1 = comb.concat %0, %io_A : i1, i8
    %2 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %3 = comb.extract %2 from 7 : (i8) -> i1
    %4 = comb.concat %3, %2 : i1, i8
    %5 = comb.mux bin %io_Bzero, %1, %4 {sv.namehint = "Cout"} : i9
    %C_REG = seq.firreg %6 clock %clock : i9
    %6 = comb.mux bin %io_CE, %5, %C_REG : i9
    %7 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %7 : i8
  }
  hw.module private @SignedAddsubBypass_8(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8, %io_Bzero: i1) -> (io_C: i8) {
    %0 = comb.extract %io_A from 7 : (i8) -> i1
    %1 = comb.concat %0, %io_A : i1, i8
    %2 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %3 = comb.extract %2 from 7 : (i8) -> i1
    %4 = comb.concat %3, %2 : i1, i8
    %5 = comb.mux bin %io_Bzero, %1, %4 {sv.namehint = "Cout"} : i9
    %C_REG = seq.firreg %6 clock %clock : i9
    %6 = comb.mux bin %io_CE, %5, %C_REG : i9
    %7 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %7 : i8
  }
  hw.module private @SignedAddsubBypass_9(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8, %io_Bzero: i1) -> (io_C: i8) {
    %0 = comb.extract %io_A from 7 : (i8) -> i1
    %1 = comb.concat %0, %io_A : i1, i8
    %2 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %3 = comb.extract %2 from 7 : (i8) -> i1
    %4 = comb.concat %3, %2 : i1, i8
    %5 = comb.mux bin %io_Bzero, %1, %4 {sv.namehint = "Cout"} : i9
    %C_REG = seq.firreg %6 clock %clock : i9
    %6 = comb.mux bin %io_CE, %5, %C_REG : i9
    %7 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %7 : i8
  }
  hw.module private @SignedAddsubBypass_10(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8, %io_Bzero: i1) -> (io_C: i8) {
    %0 = comb.extract %io_A from 7 : (i8) -> i1
    %1 = comb.concat %0, %io_A : i1, i8
    %2 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %3 = comb.extract %2 from 7 : (i8) -> i1
    %4 = comb.concat %3, %2 : i1, i8
    %5 = comb.mux bin %io_Bzero, %1, %4 {sv.namehint = "Cout"} : i9
    %C_REG = seq.firreg %6 clock %clock : i9
    %6 = comb.mux bin %io_CE, %5, %C_REG : i9
    %7 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %7 : i8
  }
  hw.module private @SignedAddsubBypass_11(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8, %io_Bzero: i1) -> (io_C: i8) {
    %0 = comb.extract %io_A from 7 : (i8) -> i1
    %1 = comb.concat %0, %io_A : i1, i8
    %2 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %3 = comb.extract %2 from 7 : (i8) -> i1
    %4 = comb.concat %3, %2 : i1, i8
    %5 = comb.mux bin %io_Bzero, %1, %4 {sv.namehint = "Cout"} : i9
    %C_REG = seq.firreg %6 clock %clock : i9
    %6 = comb.mux bin %io_CE, %5, %C_REG : i9
    %7 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %7 : i8
  }
  hw.module private @SignedAddsubBypass_12(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8) -> (io_C: i8) {
    %0 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %1 = comb.extract %0 from 7 : (i8) -> i1
    %2 = comb.concat %1, %0 {sv.namehint = "Cout"} : i1, i8
    %C_REG = seq.firreg %3 clock %clock : i9
    %3 = comb.mux bin %io_CE, %2, %C_REG : i9
    %4 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %4 : i8
  }
  hw.module private @SignedAddsubBypass_13(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8, %io_Bzero: i1) -> (io_C: i8) {
    %0 = comb.extract %io_A from 7 : (i8) -> i1
    %1 = comb.concat %0, %io_A : i1, i8
    %2 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %3 = comb.extract %2 from 7 : (i8) -> i1
    %4 = comb.concat %3, %2 : i1, i8
    %5 = comb.mux bin %io_Bzero, %1, %4 {sv.namehint = "Cout"} : i9
    %C_REG = seq.firreg %6 clock %clock : i9
    %6 = comb.mux bin %io_CE, %5, %C_REG : i9
    %7 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %7 : i8
  }
  hw.module private @SignedAddsubBypass_14(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8, %io_Bzero: i1) -> (io_C: i8) {
    %0 = comb.extract %io_A from 7 : (i8) -> i1
    %1 = comb.concat %0, %io_A : i1, i8
    %2 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %3 = comb.extract %2 from 7 : (i8) -> i1
    %4 = comb.concat %3, %2 : i1, i8
    %5 = comb.mux bin %io_Bzero, %1, %4 {sv.namehint = "Cout"} : i9
    %C_REG = seq.firreg %6 clock %clock : i9
    %6 = comb.mux bin %io_CE, %5, %C_REG : i9
    %7 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %7 : i8
  }
  hw.module private @SignedAddsubBypass_15(%clock: i1, %io_CE: i1, %io_A: i8, %io_B: i8) -> (io_C: i8) {
    %0 = comb.add %io_A, %io_B {sv.namehint = "_Cout_T_4"} : i8
    %1 = comb.extract %0 from 7 : (i8) -> i1
    %2 = comb.concat %1, %0 {sv.namehint = "Cout"} : i1, i8
    %C_REG = seq.firreg %3 clock %clock : i9
    %3 = comb.mux bin %io_CE, %2, %C_REG : i9
    %4 = comb.extract %C_REG from 0 : (i9) -> i8
    hw.output %4 : i8
  }
  hw.module private @Acc(%clock: i1, %reset: i1, %io_convertEnDelay_1_0: i1, %io_convertEnDelay_1_1: i1, %io_inValid: i1, %io_shiftToAcc_0_0: i8, %io_shiftToAcc_0_1: i8, %io_shiftToAcc_0_2: i8, %io_shiftToAcc_0_3: i8, %io_shiftToAcc_1_0: i8, %io_shiftToAcc_1_1: i8, %io_shiftToAcc_1_2: i8, %io_shiftToAcc_1_3: i8, %io_shiftToAcc_2_0: i8, %io_shiftToAcc_2_1: i8, %io_shiftToAcc_2_2: i8, %io_shiftToAcc_2_3: i8, %io_shiftToAcc_3_0: i8, %io_shiftToAcc_3_1: i8, %io_shiftToAcc_3_2: i8, %io_shiftToAcc_3_3: i8, %io_matrixFirst: i1) -> (io_accOut_0_0: i8, io_accOut_0_1: i8, io_accOut_0_2: i8, io_accOut_0_3: i8, io_accOut_1_0: i8, io_accOut_1_1: i8, io_accOut_1_2: i8, io_accOut_1_3: i8, io_accOut_2_0: i8, io_accOut_2_1: i8, io_accOut_2_2: i8, io_accOut_2_3: i8, io_accOut_3_0: i8, io_accOut_3_1: i8, io_accOut_3_2: i8, io_accOut_3_3: i8, io_outValid: i1) {
    %c-2147483646_i32 = hw.constant -2147483646 : i32
    %c0_i8 = hw.constant 0 : i8
    %true = hw.constant true
    %accValidDelay = seq.firreg %io_inValid clock %clock : i1
    %0 = comb.xor bin %io_inValid, %true {sv.namehint = "_T"} : i1
    %1 = comb.xor bin %accValidDelay, %true {sv.namehint = "_T_1"} : i1
    %2 = comb.and bin %0, %1 {sv.namehint = "_T_2"} : i1
    %3 = comb.xor bin %2, %true : i1
    %4 = comb.or %io_matrixFirst, %2 : i1
    %5 = comb.mux bin %4, %c0_i8, %signedAddsubBypassAcc.io_C {sv.namehint = "accIn_0_0"} : i8
    %signedAddsubBypassAcc.io_C = hw.instance "signedAddsubBypassAcc" @SignedAddsubBypass(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %5: i8, io_B: %io_shiftToAcc_0_0: i8) -> (io_C: i8)
    %6 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc.io_C {sv.namehint = ".io_accOut_0_0.output"} : i8
    %7 = comb.or %io_matrixFirst, %2 : i1
    %8 = comb.mux bin %7, %c0_i8, %signedAddsubBypassAcc_1.io_C {sv.namehint = "accIn_0_1"} : i8
    %signedAddsubBypassAcc_1.io_C = hw.instance "signedAddsubBypassAcc_1" @SignedAddsubBypass_1(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %8: i8, io_B: %io_shiftToAcc_0_1: i8, io_Bzero: %9: i1) -> (io_C: i8)
    %9 = comb.xor bin %io_convertEnDelay_1_1, %true {sv.namehint = "_signedAddsubBypassAcc_io_Bzero_T_1"} : i1
    %10 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_1.io_C {sv.namehint = ".io_accOut_0_1.output"} : i8
    %11 = comb.or %io_matrixFirst, %2 : i1
    %12 = comb.mux bin %11, %c0_i8, %signedAddsubBypassAcc_2.io_C {sv.namehint = "accIn_0_2"} : i8
    %signedAddsubBypassAcc_2.io_C = hw.instance "signedAddsubBypassAcc_2" @SignedAddsubBypass_2(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %12: i8, io_B: %io_shiftToAcc_0_2: i8, io_Bzero: %13: i1) -> (io_C: i8)
    %13 = comb.xor bin %io_convertEnDelay_1_1, %true {sv.namehint = "_signedAddsubBypassAcc_io_Bzero_T_2"} : i1
    %14 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_2.io_C {sv.namehint = ".io_accOut_0_2.output"} : i8
    %15 = comb.or %io_matrixFirst, %2 : i1
    %16 = comb.mux bin %15, %c0_i8, %signedAddsubBypassAcc_3.io_C {sv.namehint = "accIn_0_3"} : i8
    %signedAddsubBypassAcc_3.io_C = hw.instance "signedAddsubBypassAcc_3" @SignedAddsubBypass_3(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %16: i8, io_B: %io_shiftToAcc_0_3: i8) -> (io_C: i8)
    %17 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_3.io_C {sv.namehint = ".io_accOut_0_3.output"} : i8
    %18 = comb.or %io_matrixFirst, %2 : i1
    %19 = comb.mux bin %18, %c0_i8, %signedAddsubBypassAcc_4.io_C {sv.namehint = "accIn_1_0"} : i8
    %signedAddsubBypassAcc_4.io_C = hw.instance "signedAddsubBypassAcc_4" @SignedAddsubBypass_4(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %19: i8, io_B: %io_shiftToAcc_1_0: i8, io_Bzero: %20: i1) -> (io_C: i8)
    %20 = comb.xor bin %io_convertEnDelay_1_0, %true {sv.namehint = "_signedAddsubBypassAcc_io_Bzero_T_4"} : i1
    %21 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_4.io_C {sv.namehint = ".io_accOut_1_0.output"} : i8
    %22 = comb.or %io_matrixFirst, %2 : i1
    %23 = comb.mux bin %22, %c0_i8, %signedAddsubBypassAcc_5.io_C {sv.namehint = "accIn_1_1"} : i8
    %24 = comb.and bin %io_convertEnDelay_1_0, %io_convertEnDelay_1_1 {sv.namehint = "accValid_1_1"} : i1
    %signedAddsubBypassAcc_5.io_C = hw.instance "signedAddsubBypassAcc_5" @SignedAddsubBypass_5(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %23: i8, io_B: %io_shiftToAcc_1_1: i8, io_Bzero: %25: i1) -> (io_C: i8)
    %25 = comb.xor bin %24, %true {sv.namehint = "_signedAddsubBypassAcc_io_Bzero_T_5"} : i1
    %26 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_5.io_C {sv.namehint = ".io_accOut_1_1.output"} : i8
    %27 = comb.or %io_matrixFirst, %2 : i1
    %28 = comb.mux bin %27, %c0_i8, %signedAddsubBypassAcc_6.io_C {sv.namehint = "accIn_1_2"} : i8
    %29 = comb.and bin %io_convertEnDelay_1_0, %io_convertEnDelay_1_1 {sv.namehint = "accValid_1_2"} : i1
    %signedAddsubBypassAcc_6.io_C = hw.instance "signedAddsubBypassAcc_6" @SignedAddsubBypass_6(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %28: i8, io_B: %io_shiftToAcc_1_2: i8, io_Bzero: %30: i1) -> (io_C: i8)
    %30 = comb.xor bin %29, %true {sv.namehint = "_signedAddsubBypassAcc_io_Bzero_T_6"} : i1
    %31 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_6.io_C {sv.namehint = ".io_accOut_1_2.output"} : i8
    %32 = comb.or %io_matrixFirst, %2 : i1
    %33 = comb.mux bin %32, %c0_i8, %signedAddsubBypassAcc_7.io_C {sv.namehint = "accIn_1_3"} : i8
    %signedAddsubBypassAcc_7.io_C = hw.instance "signedAddsubBypassAcc_7" @SignedAddsubBypass_7(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %33: i8, io_B: %io_shiftToAcc_1_3: i8, io_Bzero: %34: i1) -> (io_C: i8)
    %34 = comb.xor bin %io_convertEnDelay_1_0, %true {sv.namehint = "_signedAddsubBypassAcc_io_Bzero_T_7"} : i1
    %35 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_7.io_C {sv.namehint = ".io_accOut_1_3.output"} : i8
    %36 = comb.or %io_matrixFirst, %2 : i1
    %37 = comb.mux bin %36, %c0_i8, %signedAddsubBypassAcc_8.io_C {sv.namehint = "accIn_2_0"} : i8
    %signedAddsubBypassAcc_8.io_C = hw.instance "signedAddsubBypassAcc_8" @SignedAddsubBypass_8(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %37: i8, io_B: %io_shiftToAcc_2_0: i8, io_Bzero: %38: i1) -> (io_C: i8)
    %38 = comb.xor bin %io_convertEnDelay_1_0, %true {sv.namehint = "_signedAddsubBypassAcc_io_Bzero_T_8"} : i1
    %39 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_8.io_C {sv.namehint = ".io_accOut_2_0.output"} : i8
    %40 = comb.or %io_matrixFirst, %2 : i1
    %41 = comb.mux bin %40, %c0_i8, %signedAddsubBypassAcc_9.io_C {sv.namehint = "accIn_2_1"} : i8
    %42 = comb.and bin %io_convertEnDelay_1_0, %io_convertEnDelay_1_1 {sv.namehint = "accValid_2_1"} : i1
    %signedAddsubBypassAcc_9.io_C = hw.instance "signedAddsubBypassAcc_9" @SignedAddsubBypass_9(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %41: i8, io_B: %io_shiftToAcc_2_1: i8, io_Bzero: %43: i1) -> (io_C: i8)
    %43 = comb.xor bin %42, %true {sv.namehint = "_signedAddsubBypassAcc_io_Bzero_T_9"} : i1
    %44 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_9.io_C {sv.namehint = ".io_accOut_2_1.output"} : i8
    %45 = comb.or %io_matrixFirst, %2 : i1
    %46 = comb.mux bin %45, %c0_i8, %signedAddsubBypassAcc_10.io_C {sv.namehint = "accIn_2_2"} : i8
    %47 = comb.and bin %io_convertEnDelay_1_0, %io_convertEnDelay_1_1 {sv.namehint = "accValid_2_2"} : i1
    %signedAddsubBypassAcc_10.io_C = hw.instance "signedAddsubBypassAcc_10" @SignedAddsubBypass_10(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %46: i8, io_B: %io_shiftToAcc_2_2: i8, io_Bzero: %48: i1) -> (io_C: i8)
    %48 = comb.xor bin %47, %true {sv.namehint = "_signedAddsubBypassAcc_io_Bzero_T_10"} : i1
    %49 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_10.io_C {sv.namehint = ".io_accOut_2_2.output"} : i8
    %50 = comb.or %io_matrixFirst, %2 : i1
    %51 = comb.mux bin %50, %c0_i8, %signedAddsubBypassAcc_11.io_C {sv.namehint = "accIn_2_3"} : i8
    %signedAddsubBypassAcc_11.io_C = hw.instance "signedAddsubBypassAcc_11" @SignedAddsubBypass_11(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %51: i8, io_B: %io_shiftToAcc_2_3: i8, io_Bzero: %52: i1) -> (io_C: i8)
    %52 = comb.xor bin %io_convertEnDelay_1_0, %true {sv.namehint = "_signedAddsubBypassAcc_io_Bzero_T_11"} : i1
    %53 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_11.io_C {sv.namehint = ".io_accOut_2_3.output"} : i8
    %54 = comb.or %io_matrixFirst, %2 : i1
    %55 = comb.mux bin %54, %c0_i8, %signedAddsubBypassAcc_12.io_C {sv.namehint = "accIn_3_0"} : i8
    %signedAddsubBypassAcc_12.io_C = hw.instance "signedAddsubBypassAcc_12" @SignedAddsubBypass_12(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %55: i8, io_B: %io_shiftToAcc_3_0: i8) -> (io_C: i8)
    %56 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_12.io_C {sv.namehint = ".io_accOut_3_0.output"} : i8
    %57 = comb.or %io_matrixFirst, %2 : i1
    %58 = comb.mux bin %57, %c0_i8, %signedAddsubBypassAcc_13.io_C {sv.namehint = "accIn_3_1"} : i8
    %signedAddsubBypassAcc_13.io_C = hw.instance "signedAddsubBypassAcc_13" @SignedAddsubBypass_13(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %58: i8, io_B: %io_shiftToAcc_3_1: i8, io_Bzero: %59: i1) -> (io_C: i8)
    %59 = comb.xor bin %io_convertEnDelay_1_1, %true {sv.namehint = "_signedAddsubBypassAcc_io_Bzero_T_13"} : i1
    %60 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_13.io_C {sv.namehint = ".io_accOut_3_1.output"} : i8
    %61 = comb.or %io_matrixFirst, %2 : i1
    %62 = comb.mux bin %61, %c0_i8, %signedAddsubBypassAcc_14.io_C {sv.namehint = "accIn_3_2"} : i8
    %signedAddsubBypassAcc_14.io_C = hw.instance "signedAddsubBypassAcc_14" @SignedAddsubBypass_14(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %62: i8, io_B: %io_shiftToAcc_3_2: i8, io_Bzero: %63: i1) -> (io_C: i8)
    %63 = comb.xor bin %io_convertEnDelay_1_1, %true {sv.namehint = "_signedAddsubBypassAcc_io_Bzero_T_14"} : i1
    %64 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_14.io_C {sv.namehint = ".io_accOut_3_2.output"} : i8
    %65 = comb.or %io_matrixFirst, %2 : i1
    %66 = comb.mux bin %65, %c0_i8, %signedAddsubBypassAcc_15.io_C {sv.namehint = "accIn_3_3"} : i8
    %signedAddsubBypassAcc_15.io_C = hw.instance "signedAddsubBypassAcc_15" @SignedAddsubBypass_15(clock: %clock: i1, io_CE: %io_inValid: i1, io_A: %66: i8, io_B: %io_shiftToAcc_3_3: i8) -> (io_C: i8)
    %67 = comb.mux bin %2, %c0_i8, %signedAddsubBypassAcc_15.io_C {sv.namehint = ".io_accOut_3_3.output"} : i8
    %68 = comb.xor bin %reset, %true {sv.namehint = "_T_4"} : i1
    sv.ifdef  "SYNTHESIS" {
    } else {
      sv.always posedge %clock {
        %PRINTF_COND_ = sv.macro.ref< "PRINTF_COND_"> : i1
        %69 = comb.and bin %PRINTF_COND_, %3, %68 : i1
        sv.if %69 {
          sv.fwrite %c-2147483646_i32, "accValid:\0A%d %d %d %d\0A%d %d %d %d\0A%d %d %d %d\0A%d %d %d %d\0A"(%true, %io_convertEnDelay_1_1, %io_convertEnDelay_1_1, %true, %io_convertEnDelay_1_0, %24, %29, %io_convertEnDelay_1_0, %io_convertEnDelay_1_0, %42, %47, %io_convertEnDelay_1_0, %true, %io_convertEnDelay_1_1, %io_convertEnDelay_1_1, %true) : i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1
        }
      }
    }
    %io_outValid_REG = seq.firreg %io_inValid clock %clock : i1
    hw.output %6, %10, %14, %17, %21, %26, %31, %35, %39, %44, %49, %53, %56, %60, %64, %67, %io_outValid_REG : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i1
  }
  hw.module private @OTransPE(%clock: i1, %reset: i1, %io_inValid: i1, %io_inputA: i8, %io_inputB: i8, %io_inputC: i8, %io_inputD: i8, %io_matrixFirst: i1, %io_convertEn_0: i1, %io_convertEn_1: i1, %io_convertCnt_0: i4, %io_convertCnt_1: i4) -> (io_outValid: i1, io_accOut_0_0: i8, io_accOut_0_1: i8, io_accOut_0_2: i8, io_accOut_0_3: i8, io_accOut_1_0: i8, io_accOut_1_1: i8, io_accOut_1_2: i8, io_accOut_1_3: i8, io_accOut_2_0: i8, io_accOut_2_1: i8, io_accOut_2_2: i8, io_accOut_2_3: i8, io_accOut_3_0: i8, io_accOut_3_1: i8, io_accOut_3_2: i8, io_accOut_3_3: i8) {
    %c-2147483646_i32 = hw.constant -2147483646 : i32
    %true = hw.constant true
    %c0_i4 = hw.constant 0 : i4
    %false = hw.constant false
    %afterConvert.io_Aout, %afterConvert.io_Bout, %afterConvert.io_Cout, %afterConvert.io_Dout, %afterConvert.io_outValid = hw.instance "afterConvert" @WinogradAfterConvert(clock: %clock: i1, reset: %reset: i1, io_A: %io_inputA: i8, io_B: %io_inputB: i8, io_C: %io_inputC: i8, io_D: %io_inputD: i8, io_inValid: %io_inValid: i1, io_leftConvertEn: %io_convertEn_0: i1, io_rightConvertEn: %io_convertEn_1: i1) -> (io_Aout: i8, io_Bout: i8, io_Cout: i8, io_Dout: i8, io_outValid: i1)
    %convertCntDelay_0_0 = seq.firreg %io_convertCnt_0 clock %clock reset sync %reset, %c0_i4 : i4
    %convertCntDelay_1_0 = seq.firreg %io_convertCnt_1 clock %clock reset sync %reset, %c0_i4 : i4
    %convertCntDelay_1_1 = seq.firreg %convertCntDelay_1_0 clock %clock reset sync %reset, %c0_i4 : i4
    %convertEnDelay_0_0 = seq.firreg %io_convertEn_0 clock %clock reset sync %reset, %false : i1
    %convertEnDelay_0_1 = seq.firreg %io_convertEn_1 clock %clock reset sync %reset, %false : i1
    %convertEnDelay_1_0 = seq.firreg %convertEnDelay_0_0 clock %clock reset sync %reset, %false : i1
    %convertEnDelay_1_1 = seq.firreg %convertEnDelay_0_1 clock %clock reset sync %reset, %false : i1
    %matrixFirstDelay_0 = seq.firreg %io_matrixFirst clock %clock reset sync %reset, %false : i1
    %matrixFirstDelay_1 = seq.firreg %matrixFirstDelay_0 clock %clock reset sync %reset, %false : i1
    %Shifter.io_outValid, %Shifter.io_shiftOut_0_0, %Shifter.io_shiftOut_0_1, %Shifter.io_shiftOut_0_2, %Shifter.io_shiftOut_0_3, %Shifter.io_shiftOut_1_0, %Shifter.io_shiftOut_1_1, %Shifter.io_shiftOut_1_2, %Shifter.io_shiftOut_1_3, %Shifter.io_shiftOut_2_0, %Shifter.io_shiftOut_2_1, %Shifter.io_shiftOut_2_2, %Shifter.io_shiftOut_2_3, %Shifter.io_shiftOut_3_0, %Shifter.io_shiftOut_3_1, %Shifter.io_shiftOut_3_2, %Shifter.io_shiftOut_3_3 = hw.instance "Shifter" @Shifter(clock: %clock: i1, reset: %reset: i1, io_convertCntDelay_0_0: %convertCntDelay_0_0: i4, io_convertCntDelay_1_1: %convertCntDelay_1_1: i4, io_inValid: %afterConvert.io_outValid: i1, io_convertCnt_0: %io_convertCnt_0: i4, io_convertCnt_1: %io_convertCnt_1: i4, io_input_0: %afterConvert.io_Aout: i8, io_input_1: %afterConvert.io_Bout: i8, io_input_2: %afterConvert.io_Cout: i8, io_input_3: %afterConvert.io_Dout: i8) -> (io_outValid: i1, io_shiftOut_0_0: i8, io_shiftOut_0_1: i8, io_shiftOut_0_2: i8, io_shiftOut_0_3: i8, io_shiftOut_1_0: i8, io_shiftOut_1_1: i8, io_shiftOut_1_2: i8, io_shiftOut_1_3: i8, io_shiftOut_2_0: i8, io_shiftOut_2_1: i8, io_shiftOut_2_2: i8, io_shiftOut_2_3: i8, io_shiftOut_3_0: i8, io_shiftOut_3_1: i8, io_shiftOut_3_2: i8, io_shiftOut_3_3: i8)
    %0 = comb.xor bin %reset, %true {sv.namehint = "_T_1"} : i1
    %TwoMulTwoAcc.io_accOut_0_0, %TwoMulTwoAcc.io_accOut_0_1, %TwoMulTwoAcc.io_accOut_0_2, %TwoMulTwoAcc.io_accOut_0_3, %TwoMulTwoAcc.io_accOut_1_0, %TwoMulTwoAcc.io_accOut_1_1, %TwoMulTwoAcc.io_accOut_1_2, %TwoMulTwoAcc.io_accOut_1_3, %TwoMulTwoAcc.io_accOut_2_0, %TwoMulTwoAcc.io_accOut_2_1, %TwoMulTwoAcc.io_accOut_2_2, %TwoMulTwoAcc.io_accOut_2_3, %TwoMulTwoAcc.io_accOut_3_0, %TwoMulTwoAcc.io_accOut_3_1, %TwoMulTwoAcc.io_accOut_3_2, %TwoMulTwoAcc.io_accOut_3_3, %TwoMulTwoAcc.io_outValid = hw.instance "TwoMulTwoAcc" @Acc(clock: %clock: i1, reset: %reset: i1, io_convertEnDelay_1_0: %convertEnDelay_1_0: i1, io_convertEnDelay_1_1: %convertEnDelay_1_1: i1, io_inValid: %Shifter.io_outValid: i1, io_shiftToAcc_0_0: %Shifter.io_shiftOut_0_0: i8, io_shiftToAcc_0_1: %Shifter.io_shiftOut_0_1: i8, io_shiftToAcc_0_2: %Shifter.io_shiftOut_0_2: i8, io_shiftToAcc_0_3: %Shifter.io_shiftOut_0_3: i8, io_shiftToAcc_1_0: %Shifter.io_shiftOut_1_0: i8, io_shiftToAcc_1_1: %Shifter.io_shiftOut_1_1: i8, io_shiftToAcc_1_2: %Shifter.io_shiftOut_1_2: i8, io_shiftToAcc_1_3: %Shifter.io_shiftOut_1_3: i8, io_shiftToAcc_2_0: %Shifter.io_shiftOut_2_0: i8, io_shiftToAcc_2_1: %Shifter.io_shiftOut_2_1: i8, io_shiftToAcc_2_2: %Shifter.io_shiftOut_2_2: i8, io_shiftToAcc_2_3: %Shifter.io_shiftOut_2_3: i8, io_shiftToAcc_3_0: %Shifter.io_shiftOut_3_0: i8, io_shiftToAcc_3_1: %Shifter.io_shiftOut_3_1: i8, io_shiftToAcc_3_2: %Shifter.io_shiftOut_3_2: i8, io_shiftToAcc_3_3: %Shifter.io_shiftOut_3_3: i8, io_matrixFirst: %matrixFirstDelay_1: i1) -> (io_accOut_0_0: i8, io_accOut_0_1: i8, io_accOut_0_2: i8, io_accOut_0_3: i8, io_accOut_1_0: i8, io_accOut_1_1: i8, io_accOut_1_2: i8, io_accOut_1_3: i8, io_accOut_2_0: i8, io_accOut_2_1: i8, io_accOut_2_2: i8, io_accOut_2_3: i8, io_accOut_3_0: i8, io_accOut_3_1: i8, io_accOut_3_2: i8, io_accOut_3_3: i8, io_outValid: i1) {sv.namehint = ".io_accOut_3_3.output"}
    %1 = comb.xor bin %reset, %true {sv.namehint = "_T_3"} : i1
    sv.ifdef  "SYNTHESIS" {
    } else {
      sv.always posedge %clock {
        %PRINTF_COND_ = sv.macro.ref< "PRINTF_COND_"> : i1
        %2 = comb.and bin %PRINTF_COND_, %0 : i1
        sv.if %2 {
          sv.fwrite %c-2147483646_i32, "shiftOut:\0A%d %d %d %d\0A%d %d %d %d\0A%d %d %d %d\0A%d %d %d %d\0A"(%Shifter.io_shiftOut_0_0, %Shifter.io_shiftOut_0_1, %Shifter.io_shiftOut_0_2, %Shifter.io_shiftOut_0_3, %Shifter.io_shiftOut_1_0, %Shifter.io_shiftOut_1_1, %Shifter.io_shiftOut_1_2, %Shifter.io_shiftOut_1_3, %Shifter.io_shiftOut_2_0, %Shifter.io_shiftOut_2_1, %Shifter.io_shiftOut_2_2, %Shifter.io_shiftOut_2_3, %Shifter.io_shiftOut_3_0, %Shifter.io_shiftOut_3_1, %Shifter.io_shiftOut_3_2, %Shifter.io_shiftOut_3_3) : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8
        }
        %3 = comb.and bin %PRINTF_COND_, %1 : i1
        sv.if %3 {
          sv.fwrite %c-2147483646_i32, "accOut:\0A%d %d %d %d\0A%d %d %d %d\0A%d %d %d %d\0A%d %d %d %d\0A"(%TwoMulTwoAcc.io_accOut_0_0, %TwoMulTwoAcc.io_accOut_0_1, %TwoMulTwoAcc.io_accOut_0_2, %TwoMulTwoAcc.io_accOut_0_3, %TwoMulTwoAcc.io_accOut_1_0, %TwoMulTwoAcc.io_accOut_1_1, %TwoMulTwoAcc.io_accOut_1_2, %TwoMulTwoAcc.io_accOut_1_3, %TwoMulTwoAcc.io_accOut_2_0, %TwoMulTwoAcc.io_accOut_2_1, %TwoMulTwoAcc.io_accOut_2_2, %TwoMulTwoAcc.io_accOut_2_3, %TwoMulTwoAcc.io_accOut_3_0, %TwoMulTwoAcc.io_accOut_3_1, %TwoMulTwoAcc.io_accOut_3_2, %TwoMulTwoAcc.io_accOut_3_3) : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8
        }
      }
    }
    hw.output %TwoMulTwoAcc.io_outValid, %TwoMulTwoAcc.io_accOut_0_0, %TwoMulTwoAcc.io_accOut_0_1, %TwoMulTwoAcc.io_accOut_0_2, %TwoMulTwoAcc.io_accOut_0_3, %TwoMulTwoAcc.io_accOut_1_0, %TwoMulTwoAcc.io_accOut_1_1, %TwoMulTwoAcc.io_accOut_1_2, %TwoMulTwoAcc.io_accOut_1_3, %TwoMulTwoAcc.io_accOut_2_0, %TwoMulTwoAcc.io_accOut_2_1, %TwoMulTwoAcc.io_accOut_2_2, %TwoMulTwoAcc.io_accOut_2_3, %TwoMulTwoAcc.io_accOut_3_0, %TwoMulTwoAcc.io_accOut_3_1, %TwoMulTwoAcc.io_accOut_3_2, %TwoMulTwoAcc.io_accOut_3_3 : i1, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8
  }
  hw.module private @Accumulator(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_1(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_2(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_3(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_4(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_5(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_6(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_7(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_8(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_9(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_10(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_11(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_12(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_13(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_14(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @Accumulator_15(%io_in_0: i8) -> (io_out: i8) {
    hw.output %io_in_0 : i8
  }
  hw.module private @OutputAcc(%clock: i1, %reset: i1, %io_outputAccIn_0_0_0: i8, %io_outputAccIn_0_0_1: i8, %io_outputAccIn_0_0_2: i8, %io_outputAccIn_0_0_3: i8, %io_outputAccIn_0_1_0: i8, %io_outputAccIn_0_1_1: i8, %io_outputAccIn_0_1_2: i8, %io_outputAccIn_0_1_3: i8, %io_outputAccIn_0_2_0: i8, %io_outputAccIn_0_2_1: i8, %io_outputAccIn_0_2_2: i8, %io_outputAccIn_0_2_3: i8, %io_outputAccIn_0_3_0: i8, %io_outputAccIn_0_3_1: i8, %io_outputAccIn_0_3_2: i8, %io_outputAccIn_0_3_3: i8, %io_inValid: i1, %io_matrixFirst: i1) -> (io_outputAccOut_0_0: i8, io_outputAccOut_0_1: i8, io_outputAccOut_0_2: i8, io_outputAccOut_0_3: i8, io_outputAccOut_1_0: i8, io_outputAccOut_1_1: i8, io_outputAccOut_1_2: i8, io_outputAccOut_1_3: i8, io_outputAccOut_2_0: i8, io_outputAccOut_2_1: i8, io_outputAccOut_2_2: i8, io_outputAccOut_2_3: i8, io_outputAccOut_3_0: i8, io_outputAccOut_3_1: i8, io_outputAccOut_3_2: i8, io_outputAccOut_3_3: i8, io_outValid: i1) {
    %c0_i8 = hw.constant 0 : i8
    %Accumulator.io_out = hw.instance "Accumulator" @Accumulator(io_in_0: %io_outputAccIn_0_0_0: i8) -> (io_out: i8)
    %Accumulator_1.io_out = hw.instance "Accumulator_1" @Accumulator_1(io_in_0: %io_outputAccIn_0_0_1: i8) -> (io_out: i8)
    %Accumulator_2.io_out = hw.instance "Accumulator_2" @Accumulator_2(io_in_0: %io_outputAccIn_0_0_2: i8) -> (io_out: i8)
    %Accumulator_3.io_out = hw.instance "Accumulator_3" @Accumulator_3(io_in_0: %io_outputAccIn_0_0_3: i8) -> (io_out: i8)
    %Accumulator_4.io_out = hw.instance "Accumulator_4" @Accumulator_4(io_in_0: %io_outputAccIn_0_1_0: i8) -> (io_out: i8)
    %Accumulator_5.io_out = hw.instance "Accumulator_5" @Accumulator_5(io_in_0: %io_outputAccIn_0_1_1: i8) -> (io_out: i8)
    %Accumulator_6.io_out = hw.instance "Accumulator_6" @Accumulator_6(io_in_0: %io_outputAccIn_0_1_2: i8) -> (io_out: i8)
    %Accumulator_7.io_out = hw.instance "Accumulator_7" @Accumulator_7(io_in_0: %io_outputAccIn_0_1_3: i8) -> (io_out: i8)
    %Accumulator_8.io_out = hw.instance "Accumulator_8" @Accumulator_8(io_in_0: %io_outputAccIn_0_2_0: i8) -> (io_out: i8)
    %Accumulator_9.io_out = hw.instance "Accumulator_9" @Accumulator_9(io_in_0: %io_outputAccIn_0_2_1: i8) -> (io_out: i8)
    %Accumulator_10.io_out = hw.instance "Accumulator_10" @Accumulator_10(io_in_0: %io_outputAccIn_0_2_2: i8) -> (io_out: i8)
    %Accumulator_11.io_out = hw.instance "Accumulator_11" @Accumulator_11(io_in_0: %io_outputAccIn_0_2_3: i8) -> (io_out: i8)
    %Accumulator_12.io_out = hw.instance "Accumulator_12" @Accumulator_12(io_in_0: %io_outputAccIn_0_3_0: i8) -> (io_out: i8)
    %Accumulator_13.io_out = hw.instance "Accumulator_13" @Accumulator_13(io_in_0: %io_outputAccIn_0_3_1: i8) -> (io_out: i8)
    %Accumulator_14.io_out = hw.instance "Accumulator_14" @Accumulator_14(io_in_0: %io_outputAccIn_0_3_2: i8) -> (io_out: i8)
    %Accumulator_15.io_out = hw.instance "Accumulator_15" @Accumulator_15(io_in_0: %io_outputAccIn_0_3_3: i8) -> (io_out: i8)
    %prevOutput_0_0 = seq.firreg %1 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_0_1 = seq.firreg %3 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_0_2 = seq.firreg %5 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_0_3 = seq.firreg %7 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_1_0 = seq.firreg %9 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_1_1 = seq.firreg %11 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_1_2 = seq.firreg %13 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_1_3 = seq.firreg %15 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_2_0 = seq.firreg %17 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_2_1 = seq.firreg %19 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_2_2 = seq.firreg %21 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_2_3 = seq.firreg %23 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_3_0 = seq.firreg %25 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_3_1 = seq.firreg %27 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_3_2 = seq.firreg %29 clock %clock reset sync %reset, %c0_i8 : i8
    %prevOutput_3_3 = seq.firreg %31 clock %clock reset sync %reset, %c0_i8 : i8
    %0 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_0_0 {sv.namehint = "_io_outputAccOut_0_0_T"} : i8
    %1 = comb.add %Accumulator.io_out, %0 {sv.namehint = ".io_outputAccOut_0_0.output"} : i8
    %2 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_0_1 {sv.namehint = "_io_outputAccOut_0_1_T"} : i8
    %3 = comb.add %Accumulator_1.io_out, %2 {sv.namehint = ".io_outputAccOut_0_1.output"} : i8
    %4 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_0_2 {sv.namehint = "_io_outputAccOut_0_2_T"} : i8
    %5 = comb.add %Accumulator_2.io_out, %4 {sv.namehint = ".io_outputAccOut_0_2.output"} : i8
    %6 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_0_3 {sv.namehint = "_io_outputAccOut_0_3_T"} : i8
    %7 = comb.add %Accumulator_3.io_out, %6 {sv.namehint = ".io_outputAccOut_0_3.output"} : i8
    %8 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_1_0 {sv.namehint = "_io_outputAccOut_1_0_T"} : i8
    %9 = comb.add %Accumulator_4.io_out, %8 {sv.namehint = ".io_outputAccOut_1_0.output"} : i8
    %10 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_1_1 {sv.namehint = "_io_outputAccOut_1_1_T"} : i8
    %11 = comb.add %Accumulator_5.io_out, %10 {sv.namehint = ".io_outputAccOut_1_1.output"} : i8
    %12 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_1_2 {sv.namehint = "_io_outputAccOut_1_2_T"} : i8
    %13 = comb.add %Accumulator_6.io_out, %12 {sv.namehint = ".io_outputAccOut_1_2.output"} : i8
    %14 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_1_3 {sv.namehint = "_io_outputAccOut_1_3_T"} : i8
    %15 = comb.add %Accumulator_7.io_out, %14 {sv.namehint = ".io_outputAccOut_1_3.output"} : i8
    %16 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_2_0 {sv.namehint = "_io_outputAccOut_2_0_T"} : i8
    %17 = comb.add %Accumulator_8.io_out, %16 {sv.namehint = ".io_outputAccOut_2_0.output"} : i8
    %18 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_2_1 {sv.namehint = "_io_outputAccOut_2_1_T"} : i8
    %19 = comb.add %Accumulator_9.io_out, %18 {sv.namehint = ".io_outputAccOut_2_1.output"} : i8
    %20 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_2_2 {sv.namehint = "_io_outputAccOut_2_2_T"} : i8
    %21 = comb.add %Accumulator_10.io_out, %20 {sv.namehint = ".io_outputAccOut_2_2.output"} : i8
    %22 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_2_3 {sv.namehint = "_io_outputAccOut_2_3_T"} : i8
    %23 = comb.add %Accumulator_11.io_out, %22 {sv.namehint = ".io_outputAccOut_2_3.output"} : i8
    %24 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_3_0 {sv.namehint = "_io_outputAccOut_3_0_T"} : i8
    %25 = comb.add %Accumulator_12.io_out, %24 {sv.namehint = ".io_outputAccOut_3_0.output"} : i8
    %26 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_3_1 {sv.namehint = "_io_outputAccOut_3_1_T"} : i8
    %27 = comb.add %Accumulator_13.io_out, %26 {sv.namehint = ".io_outputAccOut_3_1.output"} : i8
    %28 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_3_2 {sv.namehint = "_io_outputAccOut_3_2_T"} : i8
    %29 = comb.add %Accumulator_14.io_out, %28 {sv.namehint = ".io_outputAccOut_3_2.output"} : i8
    %30 = comb.mux bin %io_matrixFirst, %c0_i8, %prevOutput_3_3 {sv.namehint = "_io_outputAccOut_3_3_T"} : i8
    %31 = comb.add %Accumulator_15.io_out, %30 {sv.namehint = ".io_outputAccOut_3_3.output"} : i8
    hw.output %1, %3, %5, %7, %9, %11, %13, %15, %17, %19, %21, %23, %25, %27, %29, %31, %io_inValid : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i1
  }
  hw.module private @OTransCtrl(%clock: i1, %reset: i1, %io_inputAll_0_0: i8, %io_inputAll_0_1: i8, %io_inputAll_0_2: i8, %io_inputAll_0_3: i8, %io_inputConvertCnt_0_0: i4, %io_inputConvertCnt_0_1: i4, %io_inputConvertEn_0_0: i1, %io_inputConvertEn_0_1: i1, %io_inValid: i1, %io_matrixFirst: i1) -> (io_outValid: i1, io_accOut_0_0: i8, io_accOut_0_1: i8, io_accOut_0_2: i8, io_accOut_0_3: i8, io_accOut_1_0: i8, io_accOut_1_1: i8, io_accOut_1_2: i8, io_accOut_1_3: i8, io_accOut_2_0: i8, io_accOut_2_1: i8, io_accOut_2_2: i8, io_accOut_2_3: i8, io_accOut_3_0: i8, io_accOut_3_1: i8, io_accOut_3_2: i8, io_accOut_3_3: i8) {
    %false = hw.constant false
    %OTransPE.io_outValid, %OTransPE.io_accOut_0_0, %OTransPE.io_accOut_0_1, %OTransPE.io_accOut_0_2, %OTransPE.io_accOut_0_3, %OTransPE.io_accOut_1_0, %OTransPE.io_accOut_1_1, %OTransPE.io_accOut_1_2, %OTransPE.io_accOut_1_3, %OTransPE.io_accOut_2_0, %OTransPE.io_accOut_2_1, %OTransPE.io_accOut_2_2, %OTransPE.io_accOut_2_3, %OTransPE.io_accOut_3_0, %OTransPE.io_accOut_3_1, %OTransPE.io_accOut_3_2, %OTransPE.io_accOut_3_3 = hw.instance "OTransPE" @OTransPE(clock: %clock: i1, reset: %reset: i1, io_inValid: %io_inValid: i1, io_inputA: %io_inputAll_0_0: i8, io_inputB: %io_inputAll_0_1: i8, io_inputC: %io_inputAll_0_2: i8, io_inputD: %io_inputAll_0_3: i8, io_matrixFirst: %io_matrixFirst: i1, io_convertEn_0: %io_inputConvertEn_0_0: i1, io_convertEn_1: %io_inputConvertEn_0_1: i1, io_convertCnt_0: %io_inputConvertCnt_0_0: i4, io_convertCnt_1: %io_inputConvertCnt_0_1: i4) -> (io_outValid: i1, io_accOut_0_0: i8, io_accOut_0_1: i8, io_accOut_0_2: i8, io_accOut_0_3: i8, io_accOut_1_0: i8, io_accOut_1_1: i8, io_accOut_1_2: i8, io_accOut_1_3: i8, io_accOut_2_0: i8, io_accOut_2_1: i8, io_accOut_2_2: i8, io_accOut_2_3: i8, io_accOut_3_0: i8, io_accOut_3_1: i8, io_accOut_3_2: i8, io_accOut_3_3: i8) {sv.namehint = "inValidDelayForAcc"}
    %matrixFirstDelay_0 = seq.firreg %io_matrixFirst clock %clock reset sync %reset, %false : i1
    %matrixFirstDelay_1 = seq.firreg %matrixFirstDelay_0 clock %clock reset sync %reset, %false : i1
    %matrixFirstDelay_2 = seq.firreg %matrixFirstDelay_1 clock %clock reset sync %reset, %false : i1
    %outputAcc.io_outputAccOut_0_0, %outputAcc.io_outputAccOut_0_1, %outputAcc.io_outputAccOut_0_2, %outputAcc.io_outputAccOut_0_3, %outputAcc.io_outputAccOut_1_0, %outputAcc.io_outputAccOut_1_1, %outputAcc.io_outputAccOut_1_2, %outputAcc.io_outputAccOut_1_3, %outputAcc.io_outputAccOut_2_0, %outputAcc.io_outputAccOut_2_1, %outputAcc.io_outputAccOut_2_2, %outputAcc.io_outputAccOut_2_3, %outputAcc.io_outputAccOut_3_0, %outputAcc.io_outputAccOut_3_1, %outputAcc.io_outputAccOut_3_2, %outputAcc.io_outputAccOut_3_3, %outputAcc.io_outValid = hw.instance "outputAcc" @OutputAcc(clock: %clock: i1, reset: %reset: i1, io_outputAccIn_0_0_0: %OTransPE.io_accOut_0_0: i8, io_outputAccIn_0_0_1: %OTransPE.io_accOut_0_1: i8, io_outputAccIn_0_0_2: %OTransPE.io_accOut_0_2: i8, io_outputAccIn_0_0_3: %OTransPE.io_accOut_0_3: i8, io_outputAccIn_0_1_0: %OTransPE.io_accOut_1_0: i8, io_outputAccIn_0_1_1: %OTransPE.io_accOut_1_1: i8, io_outputAccIn_0_1_2: %OTransPE.io_accOut_1_2: i8, io_outputAccIn_0_1_3: %OTransPE.io_accOut_1_3: i8, io_outputAccIn_0_2_0: %OTransPE.io_accOut_2_0: i8, io_outputAccIn_0_2_1: %OTransPE.io_accOut_2_1: i8, io_outputAccIn_0_2_2: %OTransPE.io_accOut_2_2: i8, io_outputAccIn_0_2_3: %OTransPE.io_accOut_2_3: i8, io_outputAccIn_0_3_0: %OTransPE.io_accOut_3_0: i8, io_outputAccIn_0_3_1: %OTransPE.io_accOut_3_1: i8, io_outputAccIn_0_3_2: %OTransPE.io_accOut_3_2: i8, io_outputAccIn_0_3_3: %OTransPE.io_accOut_3_3: i8, io_inValid: %OTransPE.io_outValid: i1, io_matrixFirst: %matrixFirstDelay_2: i1) -> (io_outputAccOut_0_0: i8, io_outputAccOut_0_1: i8, io_outputAccOut_0_2: i8, io_outputAccOut_0_3: i8, io_outputAccOut_1_0: i8, io_outputAccOut_1_1: i8, io_outputAccOut_1_2: i8, io_outputAccOut_1_3: i8, io_outputAccOut_2_0: i8, io_outputAccOut_2_1: i8, io_outputAccOut_2_2: i8, io_outputAccOut_2_3: i8, io_outputAccOut_3_0: i8, io_outputAccOut_3_1: i8, io_outputAccOut_3_2: i8, io_outputAccOut_3_3: i8, io_outValid: i1)
    hw.output %outputAcc.io_outValid, %outputAcc.io_outputAccOut_0_0, %outputAcc.io_outputAccOut_0_1, %outputAcc.io_outputAccOut_0_2, %outputAcc.io_outputAccOut_0_3, %outputAcc.io_outputAccOut_1_0, %outputAcc.io_outputAccOut_1_1, %outputAcc.io_outputAccOut_1_2, %outputAcc.io_outputAccOut_1_3, %outputAcc.io_outputAccOut_2_0, %outputAcc.io_outputAccOut_2_1, %outputAcc.io_outputAccOut_2_2, %outputAcc.io_outputAccOut_2_3, %outputAcc.io_outputAccOut_3_0, %outputAcc.io_outputAccOut_3_1, %outputAcc.io_outputAccOut_3_2, %outputAcc.io_outputAccOut_3_3 : i1, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8
  }
  hw.module private @YMatrixConverter(%clock: i1, %reset: i1, %io_Y_0_0: i8, %io_Y_0_1: i8, %io_Y_0_2: i8, %io_Y_0_3: i8, %io_Y_1_0: i8, %io_Y_1_1: i8, %io_Y_1_2: i8, %io_Y_1_3: i8, %io_Y_2_0: i8, %io_Y_2_1: i8, %io_Y_2_2: i8, %io_Y_2_3: i8, %io_Y_3_0: i8, %io_Y_3_1: i8, %io_Y_3_2: i8, %io_Y_3_3: i8, %io_inputValid: i1, %io_repeatCount: i32) -> (io_outAll_0_0: i8, io_outAll_0_1: i8, io_outAll_0_2: i8, io_outAll_0_3: i8, io_outConvertCnt_0_0: i6, io_outConvertCnt_0_1: i6, io_outConvertEn_0_0: i1, io_outConvertEn_0_1: i1, io_outValid: i1, io_matrixFirst: i1) {
    %true = hw.constant true
    %c2_i4 = hw.constant 2 : i4
    %c-1_i4 = hw.constant -1 : i4
    %false = hw.constant false
    %c0_i4 = hw.constant 0 : i4
    %c1_i4 = hw.constant 1 : i4
    %c-1_i2 = hw.constant -1 : i2
    %c0_i2 = hw.constant 0 : i2
    %c0_i3 = hw.constant 0 : i3
    %c0_i8 = hw.constant 0 : i8
    %c0_i6 = hw.constant 0 : i6
    %colIndex_temp = seq.firreg %115 clock %clock reset sync %reset, %c0_i4 {sv.namehint = "col_index"} : i4
    %rowIndex_temp = seq.firreg %113 clock %clock reset sync %reset, %c0_i4 {sv.namehint = "row_index"} : i4
    %run_flag = seq.firreg %122 clock %clock reset sync %reset, %false : i1
    %repeatReg = seq.firreg %118 clock %clock reset sync %reset, %c0_i4 : i4
    %0 = comb.mux bin %io_inputValid, %c0_i4, %colIndex_temp : i4
    %1 = comb.mux bin %io_inputValid, %c0_i4, %rowIndex_temp : i4
    %2 = comb.or %io_inputValid, %run_flag : i1
    %3 = comb.extract %io_repeatCount from 0 : (i32) -> i4
    %4 = comb.mux bin %io_inputValid, %3, %repeatReg : i4
    %5 = comb.icmp bin eq %colIndex_temp, %c0_i4 {sv.namehint = "_T"} : i4
    %6 = comb.icmp bin eq %rowIndex_temp, %c0_i4 {sv.namehint = "_T_1"} : i4
    %7 = comb.extract %rowIndex_temp from 1 : (i4) -> i3
    %8 = comb.icmp bin ne %7, %c0_i3 {sv.namehint = "_T_3"} : i3
    %9 = comb.icmp bin ne %rowIndex_temp, %c0_i4 : i4
    %10 = comb.icmp bin ne %colIndex_temp, %c0_i4 : i4
    %11 = comb.concat %c0_i2, %colIndex_temp : i2, i4
    %12 = comb.extract %colIndex_temp from 0 : (i4) -> i1
    %13 = comb.concat %12, %false : i1, i1
    %14 = comb.add %13, %c-1_i2 {sv.namehint = "_io_outAll_0_0_T_3"} : i2
    %15 = hw.array_create %io_Y_0_3, %io_Y_0_2, %io_Y_0_1, %io_Y_0_0 : i8
    %16 = hw.array_get %15[%14] : !hw.array<4xi8>, i2
    %17 = comb.mux bin %10, %16, %io_Y_0_0 : i8
    %18 = comb.extract %colIndex_temp from 0 : (i4) -> i1
    %19 = comb.concat %18, %false {sv.namehint = "_io_outAll_0_1_T_1"} : i1, i1
    %20 = hw.array_get %15[%19] : !hw.array<4xi8>, i2
    %21 = comb.mux bin %10, %20, %io_Y_0_3 : i8
    %22 = comb.extract %colIndex_temp from 0 : (i4) -> i1
    %23 = comb.concat %22, %false : i1, i1
    %24 = comb.add %23, %c-1_i2 {sv.namehint = "_io_outAll_0_2_T_3"} : i2
    %25 = hw.array_create %io_Y_3_3, %io_Y_3_2, %io_Y_3_1, %io_Y_3_0 : i8
    %26 = hw.array_get %25[%24] : !hw.array<4xi8>, i2
    %27 = comb.mux bin %10, %26, %io_Y_3_0 : i8
    %28 = comb.extract %colIndex_temp from 0 : (i4) -> i1
    %29 = comb.concat %28, %false {sv.namehint = "_io_outAll_0_3_T_1"} : i1, i1
    %30 = hw.array_get %25[%29] : !hw.array<4xi8>, i2
    %31 = comb.mux bin %10, %30, %io_Y_3_3 : i8
    %32 = comb.concat %c0_i2, %rowIndex_temp : i2, i4
    %33 = comb.extract %rowIndex_temp from 0 : (i4) -> i1
    %34 = comb.concat %33, %false : i1, i1
    %35 = comb.add %34, %c-1_i2 {sv.namehint = "_io_outAll_0_0_T_7"} : i2
    %36 = hw.array_create %io_Y_3_0, %io_Y_2_0, %io_Y_1_0, %io_Y_0_0 : i8
    %37 = hw.array_get %36[%35] : !hw.array<4xi8>, i2
    %38 = comb.extract %rowIndex_temp from 0 : (i4) -> i1
    %39 = comb.concat %38, %false : i1, i1
    %40 = comb.add %39, %c-1_i2 {sv.namehint = "_io_outAll_0_1_T_5"} : i2
    %41 = hw.array_create %io_Y_3_3, %io_Y_2_3, %io_Y_1_3, %io_Y_0_3 : i8
    %42 = hw.array_get %41[%40] : !hw.array<4xi8>, i2
    %43 = comb.extract %rowIndex_temp from 0 : (i4) -> i1
    %44 = comb.concat %43, %false {sv.namehint = "_io_outAll_0_2_T_5"} : i1, i1
    %45 = hw.array_get %36[%44] : !hw.array<4xi8>, i2
    %46 = comb.extract %rowIndex_temp from 0 : (i4) -> i1
    %47 = comb.concat %46, %false {sv.namehint = "_io_outAll_0_3_T_3"} : i1, i1
    %48 = hw.array_get %41[%47] : !hw.array<4xi8>, i2
    %49 = comb.extract %rowIndex_temp from 0 : (i4) -> i1
    %50 = comb.concat %49, %false : i1, i1
    %51 = comb.add %50, %c-1_i2 {sv.namehint = "_io_outAll_0_0_T_11"} : i2
    %52 = comb.extract %colIndex_temp from 0 : (i4) -> i1
    %53 = comb.concat %52, %false : i1, i1
    %54 = comb.add %53, %c-1_i2 {sv.namehint = "_io_outAll_0_0_T_15"} : i2
    %55 = hw.array_get %36[%51] : !hw.array<4xi8>, i2
    %56 = hw.array_create %io_Y_3_1, %io_Y_2_1, %io_Y_1_1, %io_Y_0_1 : i8
    %57 = hw.array_get %56[%51] : !hw.array<4xi8>, i2
    %58 = hw.array_create %io_Y_3_2, %io_Y_2_2, %io_Y_1_2, %io_Y_0_2 : i8
    %59 = hw.array_get %58[%51] : !hw.array<4xi8>, i2
    %60 = hw.array_get %41[%51] : !hw.array<4xi8>, i2
    %61 = hw.array_create %60, %59, %57, %55 : i8
    %62 = hw.array_get %61[%54] : !hw.array<4xi8>, i2
    %63 = comb.mux bin %10, %62, %37 : i8
    %64 = comb.mux bin %9, %63, %17 : i8
    %65 = comb.extract %rowIndex_temp from 0 : (i4) -> i1
    %66 = comb.concat %65, %false : i1, i1
    %67 = comb.add %66, %c-1_i2 {sv.namehint = "_io_outAll_0_1_T_9"} : i2
    %68 = comb.extract %colIndex_temp from 0 : (i4) -> i1
    %69 = comb.concat %68, %false {sv.namehint = "_io_outAll_0_1_T_11"} : i1, i1
    %70 = hw.array_get %36[%67] : !hw.array<4xi8>, i2
    %71 = hw.array_get %56[%67] : !hw.array<4xi8>, i2
    %72 = hw.array_get %58[%67] : !hw.array<4xi8>, i2
    %73 = hw.array_get %41[%67] : !hw.array<4xi8>, i2
    %74 = hw.array_create %73, %72, %71, %70 : i8
    %75 = hw.array_get %74[%69] : !hw.array<4xi8>, i2
    %76 = comb.mux bin %10, %75, %42 : i8
    %77 = comb.mux bin %9, %76, %21 : i8
    %78 = comb.extract %rowIndex_temp from 0 : (i4) -> i1
    %79 = comb.concat %78, %false {sv.namehint = "_io_outAll_0_2_T_7"} : i1, i1
    %80 = comb.extract %colIndex_temp from 0 : (i4) -> i1
    %81 = comb.concat %80, %false : i1, i1
    %82 = comb.add %81, %c-1_i2 {sv.namehint = "_io_outAll_0_2_T_11"} : i2
    %83 = hw.array_get %36[%79] : !hw.array<4xi8>, i2
    %84 = hw.array_get %56[%79] : !hw.array<4xi8>, i2
    %85 = hw.array_get %58[%79] : !hw.array<4xi8>, i2
    %86 = hw.array_get %41[%79] : !hw.array<4xi8>, i2
    %87 = hw.array_create %86, %85, %84, %83 : i8
    %88 = hw.array_get %87[%82] : !hw.array<4xi8>, i2
    %89 = comb.mux bin %10, %88, %45 : i8
    %90 = comb.mux bin %9, %89, %27 : i8
    %91 = comb.extract %rowIndex_temp from 0 : (i4) -> i1
    %92 = comb.concat %91, %false {sv.namehint = "_io_outAll_0_3_T_5"} : i1, i1
    %93 = comb.extract %colIndex_temp from 0 : (i4) -> i1
    %94 = comb.concat %93, %false {sv.namehint = "_io_outAll_0_3_T_7"} : i1, i1
    %95 = hw.array_get %36[%92] : !hw.array<4xi8>, i2
    %96 = hw.array_get %56[%92] : !hw.array<4xi8>, i2
    %97 = hw.array_get %58[%92] : !hw.array<4xi8>, i2
    %98 = hw.array_get %41[%92] : !hw.array<4xi8>, i2
    %99 = hw.array_create %98, %97, %96, %95 : i8
    %100 = hw.array_get %99[%94] : !hw.array<4xi8>, i2
    %101 = comb.mux bin %10, %100, %48 : i8
    %102 = comb.mux bin %9, %101, %31 : i8
    %103 = comb.xor %8, %true : i1
    %104 = comb.xor %8, %true : i1
    %105 = comb.add %colIndex_temp, %c1_i4 {sv.namehint = "increment"} : i4
    %106 = comb.divu bin %105, %c2_i4 {sv.namehint = "_rowIndex_temp_T"} : i4
    %107 = comb.add %106, %rowIndex_temp {sv.namehint = "_rowIndex_temp_T_2"} : i4
    %108 = comb.modu bin %105, %c2_i4 {sv.namehint = "_colIndex_temp_T"} : i4
    %109 = comb.extract %108 from 0 {sv.namehint = "_colIndex_temp_T"} : (i4) -> i2
    %110 = comb.concat %c0_i2, %109 : i2, i2
    %111 = comb.icmp bin ne %rowIndex_temp, %c0_i4 {sv.namehint = "_T_9"} : i4
    %112 = comb.mux bin %111, %c0_i4, %107 : i4
    %113 = comb.mux bin %run_flag, %112, %1 : i4
    %114 = comb.mux bin %111, %c0_i4, %110 : i4
    %115 = comb.mux bin %run_flag, %114, %0 : i4
    %116 = comb.add %repeatReg, %c-1_i4 {sv.namehint = "_repeatReg_T_1"} : i4
    %117 = comb.and bin %run_flag, %111 : i1
    %118 = comb.mux bin %117, %116, %4 : i4
    %119 = comb.icmp bin ult %repeatReg, %c2_i4 {sv.namehint = "_T_10"} : i4
    %120 = comb.and bin %run_flag, %111, %119 : i1
    %121 = comb.xor %120, %true : i1
    %122 = comb.and %121, %2 : i1
    %123 = comb.xor %run_flag, %true : i1
    %124 = comb.or %123, %8 : i1
    %125 = comb.mux bin %124, %c0_i8, %64 : i8
    %126 = comb.xor %run_flag, %true : i1
    %127 = comb.or %126, %8 : i1
    %128 = comb.mux bin %127, %c0_i8, %77 : i8
    %129 = comb.xor %run_flag, %true : i1
    %130 = comb.or %129, %8 : i1
    %131 = comb.mux bin %130, %c0_i8, %90 : i8
    %132 = comb.xor %run_flag, %true : i1
    %133 = comb.or %132, %8 : i1
    %134 = comb.mux bin %133, %c0_i8, %102 : i8
    %135 = comb.xor %run_flag, %true : i1
    %136 = comb.or %135, %8 : i1
    %137 = comb.mux bin %136, %c0_i6, %32 : i6
    %138 = comb.xor %run_flag, %true : i1
    %139 = comb.or %138, %8 : i1
    %140 = comb.mux bin %139, %c0_i6, %11 : i6
    %141 = comb.and %run_flag, %103, %10 : i1
    %142 = comb.and %run_flag, %104, %9 : i1
    %143 = comb.and %run_flag, %5, %6 : i1
    hw.output %125, %128, %131, %134, %137, %140, %141, %142, %run_flag, %143 : i8, i8, i8, i8, i6, i6, i1, i1, i1, i1
  }
  hw.module private @OTransModule(%clock: i1, %reset: i1, %io_tileN: i32, %io_OTransStart: i1, %io_dIn_0_0: i8, %io_dIn_0_1: i8, %io_dIn_0_2: i8, %io_dIn_0_3: i8, %io_dIn_1_0: i8, %io_dIn_1_1: i8, %io_dIn_1_2: i8, %io_dIn_1_3: i8, %io_dIn_2_0: i8, %io_dIn_2_1: i8, %io_dIn_2_2: i8, %io_dIn_2_3: i8, %io_dIn_3_0: i8, %io_dIn_3_1: i8, %io_dIn_3_2: i8, %io_dIn_3_3: i8) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8, io_dOut_1_0: i8, io_dOut_1_1: i8, io_dOut_1_2: i8, io_dOut_1_3: i8, io_dOut_2_0: i8, io_dOut_2_1: i8, io_dOut_2_2: i8, io_dOut_2_3: i8, io_dOut_3_0: i8, io_dOut_3_1: i8, io_dOut_3_2: i8, io_dOut_3_3: i8, io_sValid: i1) {
    %OTransCtrl.io_outValid, %OTransCtrl.io_accOut_0_0, %OTransCtrl.io_accOut_0_1, %OTransCtrl.io_accOut_0_2, %OTransCtrl.io_accOut_0_3, %OTransCtrl.io_accOut_1_0, %OTransCtrl.io_accOut_1_1, %OTransCtrl.io_accOut_1_2, %OTransCtrl.io_accOut_1_3, %OTransCtrl.io_accOut_2_0, %OTransCtrl.io_accOut_2_1, %OTransCtrl.io_accOut_2_2, %OTransCtrl.io_accOut_2_3, %OTransCtrl.io_accOut_3_0, %OTransCtrl.io_accOut_3_1, %OTransCtrl.io_accOut_3_2, %OTransCtrl.io_accOut_3_3 = hw.instance "OTransCtrl" @OTransCtrl(clock: %clock: i1, reset: %reset: i1, io_inputAll_0_0: %OTransRouter.io_outAll_0_0: i8, io_inputAll_0_1: %OTransRouter.io_outAll_0_1: i8, io_inputAll_0_2: %OTransRouter.io_outAll_0_2: i8, io_inputAll_0_3: %OTransRouter.io_outAll_0_3: i8, io_inputConvertCnt_0_0: %0: i4, io_inputConvertCnt_0_1: %1: i4, io_inputConvertEn_0_0: %OTransRouter.io_outConvertEn_0_0: i1, io_inputConvertEn_0_1: %OTransRouter.io_outConvertEn_0_1: i1, io_inValid: %OTransRouter.io_outValid: i1, io_matrixFirst: %OTransRouter.io_matrixFirst: i1) -> (io_outValid: i1, io_accOut_0_0: i8, io_accOut_0_1: i8, io_accOut_0_2: i8, io_accOut_0_3: i8, io_accOut_1_0: i8, io_accOut_1_1: i8, io_accOut_1_2: i8, io_accOut_1_3: i8, io_accOut_2_0: i8, io_accOut_2_1: i8, io_accOut_2_2: i8, io_accOut_2_3: i8, io_accOut_3_0: i8, io_accOut_3_1: i8, io_accOut_3_2: i8, io_accOut_3_3: i8)
    %OTransRouter.io_outAll_0_0, %OTransRouter.io_outAll_0_1, %OTransRouter.io_outAll_0_2, %OTransRouter.io_outAll_0_3, %OTransRouter.io_outConvertCnt_0_0, %OTransRouter.io_outConvertCnt_0_1, %OTransRouter.io_outConvertEn_0_0, %OTransRouter.io_outConvertEn_0_1, %OTransRouter.io_outValid, %OTransRouter.io_matrixFirst = hw.instance "OTransRouter" @YMatrixConverter(clock: %clock: i1, reset: %reset: i1, io_Y_0_0: %io_dIn_0_0: i8, io_Y_0_1: %io_dIn_0_1: i8, io_Y_0_2: %io_dIn_0_2: i8, io_Y_0_3: %io_dIn_0_3: i8, io_Y_1_0: %io_dIn_1_0: i8, io_Y_1_1: %io_dIn_1_1: i8, io_Y_1_2: %io_dIn_1_2: i8, io_Y_1_3: %io_dIn_1_3: i8, io_Y_2_0: %io_dIn_2_0: i8, io_Y_2_1: %io_dIn_2_1: i8, io_Y_2_2: %io_dIn_2_2: i8, io_Y_2_3: %io_dIn_2_3: i8, io_Y_3_0: %io_dIn_3_0: i8, io_Y_3_1: %io_dIn_3_1: i8, io_Y_3_2: %io_dIn_3_2: i8, io_Y_3_3: %io_dIn_3_3: i8, io_inputValid: %io_OTransStart: i1, io_repeatCount: %io_tileN: i32) -> (io_outAll_0_0: i8, io_outAll_0_1: i8, io_outAll_0_2: i8, io_outAll_0_3: i8, io_outConvertCnt_0_0: i6, io_outConvertCnt_0_1: i6, io_outConvertEn_0_0: i1, io_outConvertEn_0_1: i1, io_outValid: i1, io_matrixFirst: i1)
    %0 = comb.extract %OTransRouter.io_outConvertCnt_0_0 from 0 : (i6) -> i4
    %1 = comb.extract %OTransRouter.io_outConvertCnt_0_1 from 0 : (i6) -> i4
    hw.output %OTransCtrl.io_accOut_0_0, %OTransCtrl.io_accOut_0_1, %OTransCtrl.io_accOut_0_2, %OTransCtrl.io_accOut_0_3, %OTransCtrl.io_accOut_1_0, %OTransCtrl.io_accOut_1_1, %OTransCtrl.io_accOut_1_2, %OTransCtrl.io_accOut_1_3, %OTransCtrl.io_accOut_2_0, %OTransCtrl.io_accOut_2_1, %OTransCtrl.io_accOut_2_2, %OTransCtrl.io_accOut_2_3, %OTransCtrl.io_accOut_3_0, %OTransCtrl.io_accOut_3_1, %OTransCtrl.io_accOut_3_2, %OTransCtrl.io_accOut_3_3, %OTransCtrl.io_outValid : i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i8, i1
  }
  hw.module @WinoGenTopWrapped(%clock: i1, %reset: i1, %io_tileN: i32, %io_IPStart: i1, %io_dReady: i1, %io_dIn: i8, %io_dIn_RowAddr: i8, %io_dIn_ColAddr: i8, %io_dIn_en: i1, %io_VIn: i8, %io_VIn_RowAddr: i8, %io_VIn_ColAddr: i8, %io_VIn_en: i1, %io_dOut_RowAddr: i8, %io_dOut_ColAddr: i8) -> (io_dOut: i8, io_IPDone: i1) {
    %c-1_i2 = hw.constant -1 : i2
    %c0_i2 = hw.constant 0 : i2
    %c1_i2 = hw.constant 1 : i2
    %c-2_i2 = hw.constant -2 : i2
    %c0_i8 = hw.constant 0 : i8
    %dRegFile_0_0 = seq.firreg %5 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_0_1 = seq.firreg %8 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_0_2 = seq.firreg %11 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_0_3 = seq.firreg %14 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_1_0 = seq.firreg %17 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_1_1 = seq.firreg %19 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_1_2 = seq.firreg %21 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_1_3 = seq.firreg %23 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_2_0 = seq.firreg %26 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_2_1 = seq.firreg %28 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_2_2 = seq.firreg %30 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_2_3 = seq.firreg %32 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_3_0 = seq.firreg %35 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_3_1 = seq.firreg %37 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_3_2 = seq.firreg %39 clock %clock reset sync %reset, %c0_i8 : i8
    %dRegFile_3_3 = seq.firreg %41 clock %clock reset sync %reset, %c0_i8 : i8
    %vRegFile.io_VOut_0_0, %vRegFile.io_VOut_0_1, %vRegFile.io_VOut_0_2, %vRegFile.io_VOut_0_3, %vRegFile.io_VOut_1_0, %vRegFile.io_VOut_1_1, %vRegFile.io_VOut_1_2, %vRegFile.io_VOut_1_3, %vRegFile.io_VOut_2_0, %vRegFile.io_VOut_2_1, %vRegFile.io_VOut_2_2, %vRegFile.io_VOut_2_3, %vRegFile.io_VOut_3_0, %vRegFile.io_VOut_3_1, %vRegFile.io_VOut_3_2, %vRegFile.io_VOut_3_3 = hw.instance "vRegFile" @VRegFileSingleIn(clock: %clock: i1, reset: %reset: i1, io_VIn: %io_VIn: i8, io_VIn_RowAddr: %io_VIn_RowAddr: i8, io_VIn_ColAddr: %io_VIn_ColAddr: i8, io_VIn_en: %io_VIn_en: i1) -> (io_VOut_0_0: i8, io_VOut_0_1: i8, io_VOut_0_2: i8, io_VOut_0_3: i8, io_VOut_1_0: i8, io_VOut_1_1: i8, io_VOut_1_2: i8, io_VOut_1_3: i8, io_VOut_2_0: i8, io_VOut_2_1: i8, io_VOut_2_2: i8, io_VOut_2_3: i8, io_VOut_3_0: i8, io_VOut_3_1: i8, io_VOut_3_2: i8, io_VOut_3_3: i8)
    %TopController.io_out_IpDone, %TopController.io_out_tileN, %TopController.io_out_ITStart, %TopController.io_out_EWMStart, %TopController.io_out_OTStart = hw.instance "TopController" @TopController(clock: %clock: i1, reset: %reset: i1, io_in_TILE_N: %io_tileN: i32, io_in_DReady: %io_dReady: i1, io_in_IPStart: %io_IPStart: i1, io_in_SValid: %OTransModule.io_sValid: i1) -> (io_out_IpDone: i1, io_out_tileN: i32, io_out_ITStart: i1, io_out_EWMStart: i1, io_out_OTStart: i1)
    %ITransModule.io_dOut_0_0, %ITransModule.io_dOut_0_1, %ITransModule.io_dOut_0_2, %ITransModule.io_dOut_0_3, %ITransModule.io_dOut_1_0, %ITransModule.io_dOut_1_1, %ITransModule.io_dOut_1_2, %ITransModule.io_dOut_1_3, %ITransModule.io_dOut_2_0, %ITransModule.io_dOut_2_1, %ITransModule.io_dOut_2_2, %ITransModule.io_dOut_2_3, %ITransModule.io_dOut_3_0, %ITransModule.io_dOut_3_1, %ITransModule.io_dOut_3_2, %ITransModule.io_dOut_3_3 = hw.instance "ITransModule" @ITransModule(clock: %clock: i1, reset: %reset: i1, io_tileN: %TopController.io_out_tileN: i32, io_ITransStart: %TopController.io_out_ITStart: i1, io_dIn_0_0: %dRegFile_0_0: i8, io_dIn_0_1: %dRegFile_0_1: i8, io_dIn_0_2: %dRegFile_0_2: i8, io_dIn_0_3: %dRegFile_0_3: i8, io_dIn_1_0: %dRegFile_1_0: i8, io_dIn_1_1: %dRegFile_1_1: i8, io_dIn_1_2: %dRegFile_1_2: i8, io_dIn_1_3: %dRegFile_1_3: i8, io_dIn_2_0: %dRegFile_2_0: i8, io_dIn_2_1: %dRegFile_2_1: i8, io_dIn_2_2: %dRegFile_2_2: i8, io_dIn_2_3: %dRegFile_2_3: i8, io_dIn_3_0: %dRegFile_3_0: i8, io_dIn_3_1: %dRegFile_3_1: i8, io_dIn_3_2: %dRegFile_3_2: i8, io_dIn_3_3: %dRegFile_3_3: i8) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8, io_dOut_1_0: i8, io_dOut_1_1: i8, io_dOut_1_2: i8, io_dOut_1_3: i8, io_dOut_2_0: i8, io_dOut_2_1: i8, io_dOut_2_2: i8, io_dOut_2_3: i8, io_dOut_3_0: i8, io_dOut_3_1: i8, io_dOut_3_2: i8, io_dOut_3_3: i8)
    %EWMModule.io_dOut_0_0, %EWMModule.io_dOut_0_1, %EWMModule.io_dOut_0_2, %EWMModule.io_dOut_0_3, %EWMModule.io_dOut_1_0, %EWMModule.io_dOut_1_1, %EWMModule.io_dOut_1_2, %EWMModule.io_dOut_1_3, %EWMModule.io_dOut_2_0, %EWMModule.io_dOut_2_1, %EWMModule.io_dOut_2_2, %EWMModule.io_dOut_2_3, %EWMModule.io_dOut_3_0, %EWMModule.io_dOut_3_1, %EWMModule.io_dOut_3_2, %EWMModule.io_dOut_3_3 = hw.instance "EWMModule" @EWMModuleCombLogic(clock: %clock: i1, reset: %reset: i1, io_tileN: %TopController.io_out_tileN: i32, io_EWMStart: %TopController.io_out_EWMStart: i1, io_dInD_0_0: %ITransModule.io_dOut_0_0: i8, io_dInD_0_1: %ITransModule.io_dOut_0_1: i8, io_dInD_0_2: %ITransModule.io_dOut_0_2: i8, io_dInD_0_3: %ITransModule.io_dOut_0_3: i8, io_dInD_1_0: %ITransModule.io_dOut_1_0: i8, io_dInD_1_1: %ITransModule.io_dOut_1_1: i8, io_dInD_1_2: %ITransModule.io_dOut_1_2: i8, io_dInD_1_3: %ITransModule.io_dOut_1_3: i8, io_dInD_2_0: %ITransModule.io_dOut_2_0: i8, io_dInD_2_1: %ITransModule.io_dOut_2_1: i8, io_dInD_2_2: %ITransModule.io_dOut_2_2: i8, io_dInD_2_3: %ITransModule.io_dOut_2_3: i8, io_dInD_3_0: %ITransModule.io_dOut_3_0: i8, io_dInD_3_1: %ITransModule.io_dOut_3_1: i8, io_dInD_3_2: %ITransModule.io_dOut_3_2: i8, io_dInD_3_3: %ITransModule.io_dOut_3_3: i8, io_dInV_0_0: %vRegFile.io_VOut_0_0: i8, io_dInV_0_1: %vRegFile.io_VOut_0_1: i8, io_dInV_0_2: %vRegFile.io_VOut_0_2: i8, io_dInV_0_3: %vRegFile.io_VOut_0_3: i8, io_dInV_1_0: %vRegFile.io_VOut_1_0: i8, io_dInV_1_1: %vRegFile.io_VOut_1_1: i8, io_dInV_1_2: %vRegFile.io_VOut_1_2: i8, io_dInV_1_3: %vRegFile.io_VOut_1_3: i8, io_dInV_2_0: %vRegFile.io_VOut_2_0: i8, io_dInV_2_1: %vRegFile.io_VOut_2_1: i8, io_dInV_2_2: %vRegFile.io_VOut_2_2: i8, io_dInV_2_3: %vRegFile.io_VOut_2_3: i8, io_dInV_3_0: %vRegFile.io_VOut_3_0: i8, io_dInV_3_1: %vRegFile.io_VOut_3_1: i8, io_dInV_3_2: %vRegFile.io_VOut_3_2: i8, io_dInV_3_3: %vRegFile.io_VOut_3_3: i8) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8, io_dOut_1_0: i8, io_dOut_1_1: i8, io_dOut_1_2: i8, io_dOut_1_3: i8, io_dOut_2_0: i8, io_dOut_2_1: i8, io_dOut_2_2: i8, io_dOut_2_3: i8, io_dOut_3_0: i8, io_dOut_3_1: i8, io_dOut_3_2: i8, io_dOut_3_3: i8)
    %OTransModule.io_dOut_0_0, %OTransModule.io_dOut_0_1, %OTransModule.io_dOut_0_2, %OTransModule.io_dOut_0_3, %OTransModule.io_dOut_1_0, %OTransModule.io_dOut_1_1, %OTransModule.io_dOut_1_2, %OTransModule.io_dOut_1_3, %OTransModule.io_dOut_2_0, %OTransModule.io_dOut_2_1, %OTransModule.io_dOut_2_2, %OTransModule.io_dOut_2_3, %OTransModule.io_dOut_3_0, %OTransModule.io_dOut_3_1, %OTransModule.io_dOut_3_2, %OTransModule.io_dOut_3_3, %OTransModule.io_sValid = hw.instance "OTransModule" @OTransModule(clock: %clock: i1, reset: %reset: i1, io_tileN: %TopController.io_out_tileN: i32, io_OTransStart: %TopController.io_out_OTStart: i1, io_dIn_0_0: %EWMModule.io_dOut_0_0: i8, io_dIn_0_1: %EWMModule.io_dOut_0_1: i8, io_dIn_0_2: %EWMModule.io_dOut_0_2: i8, io_dIn_0_3: %EWMModule.io_dOut_0_3: i8, io_dIn_1_0: %EWMModule.io_dOut_1_0: i8, io_dIn_1_1: %EWMModule.io_dOut_1_1: i8, io_dIn_1_2: %EWMModule.io_dOut_1_2: i8, io_dIn_1_3: %EWMModule.io_dOut_1_3: i8, io_dIn_2_0: %EWMModule.io_dOut_2_0: i8, io_dIn_2_1: %EWMModule.io_dOut_2_1: i8, io_dIn_2_2: %EWMModule.io_dOut_2_2: i8, io_dIn_2_3: %EWMModule.io_dOut_2_3: i8, io_dIn_3_0: %EWMModule.io_dOut_3_0: i8, io_dIn_3_1: %EWMModule.io_dOut_3_1: i8, io_dIn_3_2: %EWMModule.io_dOut_3_2: i8, io_dIn_3_3: %EWMModule.io_dOut_3_3: i8) -> (io_dOut_0_0: i8, io_dOut_0_1: i8, io_dOut_0_2: i8, io_dOut_0_3: i8, io_dOut_1_0: i8, io_dOut_1_1: i8, io_dOut_1_2: i8, io_dOut_1_3: i8, io_dOut_2_0: i8, io_dOut_2_1: i8, io_dOut_2_2: i8, io_dOut_2_3: i8, io_dOut_3_0: i8, io_dOut_3_1: i8, io_dOut_3_2: i8, io_dOut_3_3: i8, io_sValid: i1)
    %0 = comb.extract %io_dIn_RowAddr from 0 {sv.namehint = "_T"} : (i8) -> i2
    %1 = comb.extract %io_dIn_ColAddr from 0 {sv.namehint = "_T_1"} : (i8) -> i2
    %2 = comb.icmp bin eq %0, %c0_i2 : i2
    %3 = comb.icmp bin eq %1, %c0_i2 : i2
    %4 = comb.and bin %io_dIn_en, %2, %3 : i1
    %5 = comb.mux bin %4, %io_dIn, %dRegFile_0_0 : i8
    %6 = comb.icmp bin eq %1, %c1_i2 : i2
    %7 = comb.and bin %io_dIn_en, %2, %6 : i1
    %8 = comb.mux bin %7, %io_dIn, %dRegFile_0_1 : i8
    %9 = comb.icmp bin eq %1, %c-2_i2 : i2
    %10 = comb.and bin %io_dIn_en, %2, %9 : i1
    %11 = comb.mux bin %10, %io_dIn, %dRegFile_0_2 : i8
    %12 = comb.icmp bin eq %1, %c-1_i2 : i2
    %13 = comb.and bin %io_dIn_en, %2, %12 : i1
    %14 = comb.mux bin %13, %io_dIn, %dRegFile_0_3 : i8
    %15 = comb.icmp bin eq %0, %c1_i2 : i2
    %16 = comb.and bin %io_dIn_en, %15, %3 : i1
    %17 = comb.mux bin %16, %io_dIn, %dRegFile_1_0 : i8
    %18 = comb.and bin %io_dIn_en, %15, %6 : i1
    %19 = comb.mux bin %18, %io_dIn, %dRegFile_1_1 : i8
    %20 = comb.and bin %io_dIn_en, %15, %9 : i1
    %21 = comb.mux bin %20, %io_dIn, %dRegFile_1_2 : i8
    %22 = comb.and bin %io_dIn_en, %15, %12 : i1
    %23 = comb.mux bin %22, %io_dIn, %dRegFile_1_3 : i8
    %24 = comb.icmp bin eq %0, %c-2_i2 : i2
    %25 = comb.and bin %io_dIn_en, %24, %3 : i1
    %26 = comb.mux bin %25, %io_dIn, %dRegFile_2_0 : i8
    %27 = comb.and bin %io_dIn_en, %24, %6 : i1
    %28 = comb.mux bin %27, %io_dIn, %dRegFile_2_1 : i8
    %29 = comb.and bin %io_dIn_en, %24, %9 : i1
    %30 = comb.mux bin %29, %io_dIn, %dRegFile_2_2 : i8
    %31 = comb.and bin %io_dIn_en, %24, %12 : i1
    %32 = comb.mux bin %31, %io_dIn, %dRegFile_2_3 : i8
    %33 = comb.icmp bin eq %0, %c-1_i2 : i2
    %34 = comb.and bin %io_dIn_en, %33, %3 : i1
    %35 = comb.mux bin %34, %io_dIn, %dRegFile_3_0 : i8
    %36 = comb.and bin %io_dIn_en, %33, %6 : i1
    %37 = comb.mux bin %36, %io_dIn, %dRegFile_3_1 : i8
    %38 = comb.and bin %io_dIn_en, %33, %9 : i1
    %39 = comb.mux bin %38, %io_dIn, %dRegFile_3_2 : i8
    %40 = comb.and bin %io_dIn_en, %33, %12 : i1
    %41 = comb.mux bin %40, %io_dIn, %dRegFile_3_3 : i8
    %42 = comb.extract %io_dOut_RowAddr from 0 {sv.namehint = "_outWire_T"} : (i8) -> i2
    %43 = comb.extract %io_dOut_ColAddr from 0 {sv.namehint = "_outWire_T_1"} : (i8) -> i2
    %44 = hw.array_create %OTransModule.io_dOut_3_0, %OTransModule.io_dOut_2_0, %OTransModule.io_dOut_1_0, %OTransModule.io_dOut_0_0 : i8
    %45 = hw.array_get %44[%42] : !hw.array<4xi8>, i2
    %46 = hw.array_create %OTransModule.io_dOut_3_1, %OTransModule.io_dOut_2_1, %OTransModule.io_dOut_1_1, %OTransModule.io_dOut_0_1 : i8
    %47 = hw.array_get %46[%42] : !hw.array<4xi8>, i2
    %48 = hw.array_create %OTransModule.io_dOut_3_2, %OTransModule.io_dOut_2_2, %OTransModule.io_dOut_1_2, %OTransModule.io_dOut_0_2 : i8
    %49 = hw.array_get %48[%42] : !hw.array<4xi8>, i2
    %50 = hw.array_create %OTransModule.io_dOut_3_3, %OTransModule.io_dOut_2_3, %OTransModule.io_dOut_1_3, %OTransModule.io_dOut_0_3 : i8
    %51 = hw.array_get %50[%42] : !hw.array<4xi8>, i2
    %52 = hw.array_create %51, %49, %47, %45 : i8
    %53 = hw.array_get %52[%43] {sv.namehint = "outWire"} : !hw.array<4xi8>, i2
    hw.output %53, %TopController.io_out_IpDone : i8, i1
  }
}
