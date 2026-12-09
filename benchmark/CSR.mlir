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
  sv.verbatim "\0A// Users can define 'ASSERT_VERBOSE_COND' to add an extra gate to assert error printing."
  sv.ifdef  "ASSERT_VERBOSE_COND_" {
  } else {
    sv.ifdef  "ASSERT_VERBOSE_COND" {
      sv.verbatim "`define ASSERT_VERBOSE_COND_ (`ASSERT_VERBOSE_COND)"
    } else {
      sv.verbatim "`define ASSERT_VERBOSE_COND_ 1"
    }
  }
  sv.verbatim "\0A// Users can define 'STOP_COND' to add an extra gate to stop conditions."
  sv.ifdef  "STOP_COND_" {
  } else {
    sv.ifdef  "STOP_COND" {
      sv.verbatim "`define STOP_COND_ (`STOP_COND)"
    } else {
      sv.verbatim "`define STOP_COND_ 1"
    }
  }
  sv.verbatim ""
  hw.generator.schema @FIRRTLMem, "FIRRTL_Memory", ["depth", "numReadPorts", "numWritePorts", "numReadWritePorts", "readLatency", "writeLatency", "width", "maskGran", "readUnderWrite", "writeUnderWrite", "writeClockIDs", "initFilename", "initIsBinary", "initIsInline"]
  hw.module private @HPerfCounter_16(%clock: i1, %io_hpm_event: i64, %io_events_sets_0_value: i6, %io_events_sets_1_value: i6, %io_events_sets_2_value: i6, %io_events_sets_3_value: i6, %io_events_sets_4_value: i6, %io_events_sets_5_value: i6, %io_events_sets_6_value: i6, %io_events_sets_7_value: i6, %io_events_sets_8_value: i6, %io_events_sets_9_value: i6, %io_events_sets_10_value: i6, %io_events_sets_11_value: i6, %io_events_sets_12_value: i6, %io_events_sets_13_value: i6, %io_events_sets_14_value: i6, %io_events_sets_15_value: i6, %io_events_sets_16_value: i6, %io_events_sets_17_value: i6, %io_events_sets_18_value: i6, %io_events_sets_19_value: i6, %io_events_sets_20_value: i6, %io_events_sets_21_value: i6, %io_events_sets_22_value: i6, %io_events_sets_23_value: i6, %io_events_sets_24_value: i6, %io_events_sets_25_value: i6, %io_events_sets_26_value: i6, %io_events_sets_27_value: i6, %io_events_sets_28_value: i6, %io_events_sets_29_value: i6, %io_events_sets_30_value: i6, %io_events_sets_31_value: i6, %io_events_sets_32_value: i6, %io_events_sets_33_value: i6, %io_events_sets_34_value: i6, %io_events_sets_35_value: i6, %io_events_sets_36_value: i6, %io_events_sets_37_value: i6, %io_events_sets_38_value: i6, %io_events_sets_39_value: i6, %io_events_sets_40_value: i6, %io_events_sets_41_value: i6, %io_events_sets_42_value: i6, %io_events_sets_43_value: i6, %io_events_sets_44_value: i6, %io_events_sets_45_value: i6, %io_events_sets_46_value: i6, %io_events_sets_47_value: i6, %io_events_sets_48_value: i6, %io_events_sets_49_value: i6) -> (io_perf_0_value: i6) {
    %0 = comb.extract %io_hpm_event from 0 {sv.namehint = "_events_incr_0_T_1"} : (i64) -> i6
    %events_incr_0_value = seq.firreg %2 clock %clock : i6
    %1 = hw.array_create %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_49_value, %io_events_sets_48_value, %io_events_sets_47_value, %io_events_sets_46_value, %io_events_sets_45_value, %io_events_sets_44_value, %io_events_sets_43_value, %io_events_sets_42_value, %io_events_sets_41_value, %io_events_sets_40_value, %io_events_sets_39_value, %io_events_sets_38_value, %io_events_sets_37_value, %io_events_sets_36_value, %io_events_sets_35_value, %io_events_sets_34_value, %io_events_sets_33_value, %io_events_sets_32_value, %io_events_sets_31_value, %io_events_sets_30_value, %io_events_sets_29_value, %io_events_sets_28_value, %io_events_sets_27_value, %io_events_sets_26_value, %io_events_sets_25_value, %io_events_sets_24_value, %io_events_sets_23_value, %io_events_sets_22_value, %io_events_sets_21_value, %io_events_sets_20_value, %io_events_sets_19_value, %io_events_sets_18_value, %io_events_sets_17_value, %io_events_sets_16_value, %io_events_sets_15_value, %io_events_sets_14_value, %io_events_sets_13_value, %io_events_sets_12_value, %io_events_sets_11_value, %io_events_sets_10_value, %io_events_sets_9_value, %io_events_sets_8_value, %io_events_sets_7_value, %io_events_sets_6_value, %io_events_sets_5_value, %io_events_sets_4_value, %io_events_sets_3_value, %io_events_sets_2_value, %io_events_sets_1_value, %io_events_sets_0_value : i6
    %2 = hw.array_get %1[%0] : !hw.array<64xi6>, i6
    %3 = comb.extract %io_hpm_event from 10 {sv.namehint = "_events_incr_1_T_1"} : (i64) -> i6
    %events_incr_1_value = seq.firreg %4 clock %clock : i6
    %4 = hw.array_get %1[%3] : !hw.array<64xi6>, i6
    %5 = comb.extract %io_hpm_event from 20 {sv.namehint = "_events_incr_2_T_1"} : (i64) -> i6
    %events_incr_2_value = seq.firreg %6 clock %clock : i6
    %6 = hw.array_get %1[%5] : !hw.array<64xi6>, i6
    %7 = comb.extract %io_hpm_event from 30 {sv.namehint = "_events_incr_3_T_1"} : (i64) -> i6
    %events_incr_3_value = seq.firreg %8 clock %clock : i6
    %8 = hw.array_get %1[%7] : !hw.array<64xi6>, i6
    %9 = comb.extract %io_hpm_event from 40 {sv.namehint = "_event_op_0_T"} : (i64) -> i5
    %event_op_0 = seq.firreg %9 clock %clock : i5
    %10 = comb.extract %io_hpm_event from 45 {sv.namehint = "_event_op_1_T"} : (i64) -> i5
    %event_op_1 = seq.firreg %10 clock %clock : i5
    %11 = comb.extract %io_hpm_event from 50 {sv.namehint = "_event_op_2_T"} : (i64) -> i5
    %event_op_2 = seq.firreg %11 clock %clock : i5
    %12 = comb.extract %event_op_0 from 0 {sv.namehint = "_event_step_0_T"} : (i5) -> i1
    %13 = comb.and bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_1"} : i6
    %14 = comb.extract %event_op_0 from 1 {sv.namehint = "_event_step_0_T_2"} : (i5) -> i1
    %15 = comb.xor bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_3"} : i6
    %16 = comb.extract %event_op_0 from 2 {sv.namehint = "_event_step_0_T_4"} : (i5) -> i1
    %17 = comb.add %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_6"} : i6
    %18 = comb.or bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_7"} : i6
    %19 = comb.mux bin %16, %17, %18 {sv.namehint = "_event_step_0_T_8"} : i6
    %20 = comb.mux bin %14, %15, %19 {sv.namehint = "_event_step_0_T_9"} : i6
    %21 = comb.mux bin %12, %13, %20 {sv.namehint = "event_step_0"} : i6
    %22 = comb.extract %event_op_1 from 0 {sv.namehint = "_event_step_1_T"} : (i5) -> i1
    %23 = comb.and bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_1"} : i6
    %24 = comb.extract %event_op_1 from 1 {sv.namehint = "_event_step_1_T_2"} : (i5) -> i1
    %25 = comb.xor bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_3"} : i6
    %26 = comb.extract %event_op_1 from 2 {sv.namehint = "_event_step_1_T_4"} : (i5) -> i1
    %27 = comb.add %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_6"} : i6
    %28 = comb.or bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_7"} : i6
    %29 = comb.mux bin %26, %27, %28 {sv.namehint = "_event_step_1_T_8"} : i6
    %30 = comb.mux bin %24, %25, %29 {sv.namehint = "_event_step_1_T_9"} : i6
    %31 = comb.mux bin %22, %23, %30 {sv.namehint = "event_step_1"} : i6
    %event_op_2_reg = seq.firreg %event_op_2 clock %clock : i5
    %event_step_0_reg = seq.firreg %21 clock %clock : i6
    %event_step_1_reg = seq.firreg %31 clock %clock : i6
    %32 = comb.extract %event_op_2_reg from 0 {sv.namehint = "_selected_T"} : (i5) -> i1
    %33 = comb.and bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_1"} : i6
    %34 = comb.extract %event_op_2_reg from 1 {sv.namehint = "_selected_T_2"} : (i5) -> i1
    %35 = comb.xor bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_3"} : i6
    %36 = comb.extract %event_op_2_reg from 2 {sv.namehint = "_selected_T_4"} : (i5) -> i1
    %37 = comb.add %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_6"} : i6
    %38 = comb.or bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_7"} : i6
    %39 = comb.mux bin %36, %37, %38 {sv.namehint = "_selected_T_8"} : i6
    %40 = comb.mux bin %34, %35, %39 {sv.namehint = "_selected_T_9"} : i6
    %41 = comb.mux bin %32, %33, %40 {sv.namehint = "selected"} : i6
    %io_perf_0_value_REG = seq.firreg %41 clock %clock : i6
    %io_perf_0_value_REG_1 = seq.firreg %io_perf_0_value_REG clock %clock : i6
    hw.output %io_perf_0_value_REG_1 : i6
  }
  hw.module private @HPerfCounter_17(%clock: i1, %io_hpm_event: i64, %io_events_sets_0_value: i6, %io_events_sets_1_value: i6, %io_events_sets_2_value: i6, %io_events_sets_3_value: i6, %io_events_sets_4_value: i6, %io_events_sets_5_value: i6, %io_events_sets_6_value: i6, %io_events_sets_7_value: i6, %io_events_sets_8_value: i6, %io_events_sets_9_value: i6, %io_events_sets_10_value: i6, %io_events_sets_11_value: i6, %io_events_sets_12_value: i6, %io_events_sets_13_value: i6, %io_events_sets_14_value: i6, %io_events_sets_15_value: i6, %io_events_sets_16_value: i6, %io_events_sets_17_value: i6, %io_events_sets_18_value: i6, %io_events_sets_19_value: i6, %io_events_sets_20_value: i6, %io_events_sets_21_value: i6, %io_events_sets_22_value: i6, %io_events_sets_23_value: i6, %io_events_sets_24_value: i6, %io_events_sets_25_value: i6, %io_events_sets_26_value: i6, %io_events_sets_27_value: i6, %io_events_sets_28_value: i6, %io_events_sets_29_value: i6, %io_events_sets_30_value: i6, %io_events_sets_31_value: i6, %io_events_sets_32_value: i6, %io_events_sets_33_value: i6, %io_events_sets_34_value: i6, %io_events_sets_35_value: i6, %io_events_sets_36_value: i6, %io_events_sets_37_value: i6, %io_events_sets_38_value: i6, %io_events_sets_39_value: i6, %io_events_sets_40_value: i6, %io_events_sets_41_value: i6, %io_events_sets_42_value: i6, %io_events_sets_43_value: i6, %io_events_sets_44_value: i6, %io_events_sets_45_value: i6, %io_events_sets_46_value: i6, %io_events_sets_47_value: i6, %io_events_sets_48_value: i6, %io_events_sets_49_value: i6) -> (io_perf_0_value: i6) {
    %0 = comb.extract %io_hpm_event from 0 {sv.namehint = "_events_incr_0_T_1"} : (i64) -> i6
    %events_incr_0_value = seq.firreg %2 clock %clock : i6
    %1 = hw.array_create %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_49_value, %io_events_sets_48_value, %io_events_sets_47_value, %io_events_sets_46_value, %io_events_sets_45_value, %io_events_sets_44_value, %io_events_sets_43_value, %io_events_sets_42_value, %io_events_sets_41_value, %io_events_sets_40_value, %io_events_sets_39_value, %io_events_sets_38_value, %io_events_sets_37_value, %io_events_sets_36_value, %io_events_sets_35_value, %io_events_sets_34_value, %io_events_sets_33_value, %io_events_sets_32_value, %io_events_sets_31_value, %io_events_sets_30_value, %io_events_sets_29_value, %io_events_sets_28_value, %io_events_sets_27_value, %io_events_sets_26_value, %io_events_sets_25_value, %io_events_sets_24_value, %io_events_sets_23_value, %io_events_sets_22_value, %io_events_sets_21_value, %io_events_sets_20_value, %io_events_sets_19_value, %io_events_sets_18_value, %io_events_sets_17_value, %io_events_sets_16_value, %io_events_sets_15_value, %io_events_sets_14_value, %io_events_sets_13_value, %io_events_sets_12_value, %io_events_sets_11_value, %io_events_sets_10_value, %io_events_sets_9_value, %io_events_sets_8_value, %io_events_sets_7_value, %io_events_sets_6_value, %io_events_sets_5_value, %io_events_sets_4_value, %io_events_sets_3_value, %io_events_sets_2_value, %io_events_sets_1_value, %io_events_sets_0_value : i6
    %2 = hw.array_get %1[%0] : !hw.array<64xi6>, i6
    %3 = comb.extract %io_hpm_event from 10 {sv.namehint = "_events_incr_1_T_1"} : (i64) -> i6
    %events_incr_1_value = seq.firreg %4 clock %clock : i6
    %4 = hw.array_get %1[%3] : !hw.array<64xi6>, i6
    %5 = comb.extract %io_hpm_event from 20 {sv.namehint = "_events_incr_2_T_1"} : (i64) -> i6
    %events_incr_2_value = seq.firreg %6 clock %clock : i6
    %6 = hw.array_get %1[%5] : !hw.array<64xi6>, i6
    %7 = comb.extract %io_hpm_event from 30 {sv.namehint = "_events_incr_3_T_1"} : (i64) -> i6
    %events_incr_3_value = seq.firreg %8 clock %clock : i6
    %8 = hw.array_get %1[%7] : !hw.array<64xi6>, i6
    %9 = comb.extract %io_hpm_event from 40 {sv.namehint = "_event_op_0_T"} : (i64) -> i5
    %event_op_0 = seq.firreg %9 clock %clock : i5
    %10 = comb.extract %io_hpm_event from 45 {sv.namehint = "_event_op_1_T"} : (i64) -> i5
    %event_op_1 = seq.firreg %10 clock %clock : i5
    %11 = comb.extract %io_hpm_event from 50 {sv.namehint = "_event_op_2_T"} : (i64) -> i5
    %event_op_2 = seq.firreg %11 clock %clock : i5
    %12 = comb.extract %event_op_0 from 0 {sv.namehint = "_event_step_0_T"} : (i5) -> i1
    %13 = comb.and bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_1"} : i6
    %14 = comb.extract %event_op_0 from 1 {sv.namehint = "_event_step_0_T_2"} : (i5) -> i1
    %15 = comb.xor bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_3"} : i6
    %16 = comb.extract %event_op_0 from 2 {sv.namehint = "_event_step_0_T_4"} : (i5) -> i1
    %17 = comb.add %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_6"} : i6
    %18 = comb.or bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_7"} : i6
    %19 = comb.mux bin %16, %17, %18 {sv.namehint = "_event_step_0_T_8"} : i6
    %20 = comb.mux bin %14, %15, %19 {sv.namehint = "_event_step_0_T_9"} : i6
    %21 = comb.mux bin %12, %13, %20 {sv.namehint = "event_step_0"} : i6
    %22 = comb.extract %event_op_1 from 0 {sv.namehint = "_event_step_1_T"} : (i5) -> i1
    %23 = comb.and bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_1"} : i6
    %24 = comb.extract %event_op_1 from 1 {sv.namehint = "_event_step_1_T_2"} : (i5) -> i1
    %25 = comb.xor bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_3"} : i6
    %26 = comb.extract %event_op_1 from 2 {sv.namehint = "_event_step_1_T_4"} : (i5) -> i1
    %27 = comb.add %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_6"} : i6
    %28 = comb.or bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_7"} : i6
    %29 = comb.mux bin %26, %27, %28 {sv.namehint = "_event_step_1_T_8"} : i6
    %30 = comb.mux bin %24, %25, %29 {sv.namehint = "_event_step_1_T_9"} : i6
    %31 = comb.mux bin %22, %23, %30 {sv.namehint = "event_step_1"} : i6
    %event_op_2_reg = seq.firreg %event_op_2 clock %clock : i5
    %event_step_0_reg = seq.firreg %21 clock %clock : i6
    %event_step_1_reg = seq.firreg %31 clock %clock : i6
    %32 = comb.extract %event_op_2_reg from 0 {sv.namehint = "_selected_T"} : (i5) -> i1
    %33 = comb.and bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_1"} : i6
    %34 = comb.extract %event_op_2_reg from 1 {sv.namehint = "_selected_T_2"} : (i5) -> i1
    %35 = comb.xor bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_3"} : i6
    %36 = comb.extract %event_op_2_reg from 2 {sv.namehint = "_selected_T_4"} : (i5) -> i1
    %37 = comb.add %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_6"} : i6
    %38 = comb.or bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_7"} : i6
    %39 = comb.mux bin %36, %37, %38 {sv.namehint = "_selected_T_8"} : i6
    %40 = comb.mux bin %34, %35, %39 {sv.namehint = "_selected_T_9"} : i6
    %41 = comb.mux bin %32, %33, %40 {sv.namehint = "selected"} : i6
    %io_perf_0_value_REG = seq.firreg %41 clock %clock : i6
    %io_perf_0_value_REG_1 = seq.firreg %io_perf_0_value_REG clock %clock : i6
    hw.output %io_perf_0_value_REG_1 : i6
  }
  hw.module private @HPerfCounter_18(%clock: i1, %io_hpm_event: i64, %io_events_sets_0_value: i6, %io_events_sets_1_value: i6, %io_events_sets_2_value: i6, %io_events_sets_3_value: i6, %io_events_sets_4_value: i6, %io_events_sets_5_value: i6, %io_events_sets_6_value: i6, %io_events_sets_7_value: i6, %io_events_sets_8_value: i6, %io_events_sets_9_value: i6, %io_events_sets_10_value: i6, %io_events_sets_11_value: i6, %io_events_sets_12_value: i6, %io_events_sets_13_value: i6, %io_events_sets_14_value: i6, %io_events_sets_15_value: i6, %io_events_sets_16_value: i6, %io_events_sets_17_value: i6, %io_events_sets_18_value: i6, %io_events_sets_19_value: i6, %io_events_sets_20_value: i6, %io_events_sets_21_value: i6, %io_events_sets_22_value: i6, %io_events_sets_23_value: i6, %io_events_sets_24_value: i6, %io_events_sets_25_value: i6, %io_events_sets_26_value: i6, %io_events_sets_27_value: i6, %io_events_sets_28_value: i6, %io_events_sets_29_value: i6, %io_events_sets_30_value: i6, %io_events_sets_31_value: i6, %io_events_sets_32_value: i6, %io_events_sets_33_value: i6, %io_events_sets_34_value: i6, %io_events_sets_35_value: i6, %io_events_sets_36_value: i6, %io_events_sets_37_value: i6, %io_events_sets_38_value: i6, %io_events_sets_39_value: i6, %io_events_sets_40_value: i6, %io_events_sets_41_value: i6, %io_events_sets_42_value: i6, %io_events_sets_43_value: i6, %io_events_sets_44_value: i6, %io_events_sets_45_value: i6, %io_events_sets_46_value: i6, %io_events_sets_47_value: i6, %io_events_sets_48_value: i6, %io_events_sets_49_value: i6) -> (io_perf_0_value: i6) {
    %0 = comb.extract %io_hpm_event from 0 {sv.namehint = "_events_incr_0_T_1"} : (i64) -> i6
    %events_incr_0_value = seq.firreg %2 clock %clock : i6
    %1 = hw.array_create %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_49_value, %io_events_sets_48_value, %io_events_sets_47_value, %io_events_sets_46_value, %io_events_sets_45_value, %io_events_sets_44_value, %io_events_sets_43_value, %io_events_sets_42_value, %io_events_sets_41_value, %io_events_sets_40_value, %io_events_sets_39_value, %io_events_sets_38_value, %io_events_sets_37_value, %io_events_sets_36_value, %io_events_sets_35_value, %io_events_sets_34_value, %io_events_sets_33_value, %io_events_sets_32_value, %io_events_sets_31_value, %io_events_sets_30_value, %io_events_sets_29_value, %io_events_sets_28_value, %io_events_sets_27_value, %io_events_sets_26_value, %io_events_sets_25_value, %io_events_sets_24_value, %io_events_sets_23_value, %io_events_sets_22_value, %io_events_sets_21_value, %io_events_sets_20_value, %io_events_sets_19_value, %io_events_sets_18_value, %io_events_sets_17_value, %io_events_sets_16_value, %io_events_sets_15_value, %io_events_sets_14_value, %io_events_sets_13_value, %io_events_sets_12_value, %io_events_sets_11_value, %io_events_sets_10_value, %io_events_sets_9_value, %io_events_sets_8_value, %io_events_sets_7_value, %io_events_sets_6_value, %io_events_sets_5_value, %io_events_sets_4_value, %io_events_sets_3_value, %io_events_sets_2_value, %io_events_sets_1_value, %io_events_sets_0_value : i6
    %2 = hw.array_get %1[%0] : !hw.array<64xi6>, i6
    %3 = comb.extract %io_hpm_event from 10 {sv.namehint = "_events_incr_1_T_1"} : (i64) -> i6
    %events_incr_1_value = seq.firreg %4 clock %clock : i6
    %4 = hw.array_get %1[%3] : !hw.array<64xi6>, i6
    %5 = comb.extract %io_hpm_event from 20 {sv.namehint = "_events_incr_2_T_1"} : (i64) -> i6
    %events_incr_2_value = seq.firreg %6 clock %clock : i6
    %6 = hw.array_get %1[%5] : !hw.array<64xi6>, i6
    %7 = comb.extract %io_hpm_event from 30 {sv.namehint = "_events_incr_3_T_1"} : (i64) -> i6
    %events_incr_3_value = seq.firreg %8 clock %clock : i6
    %8 = hw.array_get %1[%7] : !hw.array<64xi6>, i6
    %9 = comb.extract %io_hpm_event from 40 {sv.namehint = "_event_op_0_T"} : (i64) -> i5
    %event_op_0 = seq.firreg %9 clock %clock : i5
    %10 = comb.extract %io_hpm_event from 45 {sv.namehint = "_event_op_1_T"} : (i64) -> i5
    %event_op_1 = seq.firreg %10 clock %clock : i5
    %11 = comb.extract %io_hpm_event from 50 {sv.namehint = "_event_op_2_T"} : (i64) -> i5
    %event_op_2 = seq.firreg %11 clock %clock : i5
    %12 = comb.extract %event_op_0 from 0 {sv.namehint = "_event_step_0_T"} : (i5) -> i1
    %13 = comb.and bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_1"} : i6
    %14 = comb.extract %event_op_0 from 1 {sv.namehint = "_event_step_0_T_2"} : (i5) -> i1
    %15 = comb.xor bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_3"} : i6
    %16 = comb.extract %event_op_0 from 2 {sv.namehint = "_event_step_0_T_4"} : (i5) -> i1
    %17 = comb.add %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_6"} : i6
    %18 = comb.or bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_7"} : i6
    %19 = comb.mux bin %16, %17, %18 {sv.namehint = "_event_step_0_T_8"} : i6
    %20 = comb.mux bin %14, %15, %19 {sv.namehint = "_event_step_0_T_9"} : i6
    %21 = comb.mux bin %12, %13, %20 {sv.namehint = "event_step_0"} : i6
    %22 = comb.extract %event_op_1 from 0 {sv.namehint = "_event_step_1_T"} : (i5) -> i1
    %23 = comb.and bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_1"} : i6
    %24 = comb.extract %event_op_1 from 1 {sv.namehint = "_event_step_1_T_2"} : (i5) -> i1
    %25 = comb.xor bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_3"} : i6
    %26 = comb.extract %event_op_1 from 2 {sv.namehint = "_event_step_1_T_4"} : (i5) -> i1
    %27 = comb.add %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_6"} : i6
    %28 = comb.or bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_7"} : i6
    %29 = comb.mux bin %26, %27, %28 {sv.namehint = "_event_step_1_T_8"} : i6
    %30 = comb.mux bin %24, %25, %29 {sv.namehint = "_event_step_1_T_9"} : i6
    %31 = comb.mux bin %22, %23, %30 {sv.namehint = "event_step_1"} : i6
    %event_op_2_reg = seq.firreg %event_op_2 clock %clock : i5
    %event_step_0_reg = seq.firreg %21 clock %clock : i6
    %event_step_1_reg = seq.firreg %31 clock %clock : i6
    %32 = comb.extract %event_op_2_reg from 0 {sv.namehint = "_selected_T"} : (i5) -> i1
    %33 = comb.and bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_1"} : i6
    %34 = comb.extract %event_op_2_reg from 1 {sv.namehint = "_selected_T_2"} : (i5) -> i1
    %35 = comb.xor bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_3"} : i6
    %36 = comb.extract %event_op_2_reg from 2 {sv.namehint = "_selected_T_4"} : (i5) -> i1
    %37 = comb.add %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_6"} : i6
    %38 = comb.or bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_7"} : i6
    %39 = comb.mux bin %36, %37, %38 {sv.namehint = "_selected_T_8"} : i6
    %40 = comb.mux bin %34, %35, %39 {sv.namehint = "_selected_T_9"} : i6
    %41 = comb.mux bin %32, %33, %40 {sv.namehint = "selected"} : i6
    %io_perf_0_value_REG = seq.firreg %41 clock %clock : i6
    %io_perf_0_value_REG_1 = seq.firreg %io_perf_0_value_REG clock %clock : i6
    hw.output %io_perf_0_value_REG_1 : i6
  }
  hw.module private @HPerfCounter_19(%clock: i1, %io_hpm_event: i64, %io_events_sets_0_value: i6, %io_events_sets_1_value: i6, %io_events_sets_2_value: i6, %io_events_sets_3_value: i6, %io_events_sets_4_value: i6, %io_events_sets_5_value: i6, %io_events_sets_6_value: i6, %io_events_sets_7_value: i6, %io_events_sets_8_value: i6, %io_events_sets_9_value: i6, %io_events_sets_10_value: i6, %io_events_sets_11_value: i6, %io_events_sets_12_value: i6, %io_events_sets_13_value: i6, %io_events_sets_14_value: i6, %io_events_sets_15_value: i6, %io_events_sets_16_value: i6, %io_events_sets_17_value: i6, %io_events_sets_18_value: i6, %io_events_sets_19_value: i6, %io_events_sets_20_value: i6, %io_events_sets_21_value: i6, %io_events_sets_22_value: i6, %io_events_sets_23_value: i6, %io_events_sets_24_value: i6, %io_events_sets_25_value: i6, %io_events_sets_26_value: i6, %io_events_sets_27_value: i6, %io_events_sets_28_value: i6, %io_events_sets_29_value: i6, %io_events_sets_30_value: i6, %io_events_sets_31_value: i6, %io_events_sets_32_value: i6, %io_events_sets_33_value: i6, %io_events_sets_34_value: i6, %io_events_sets_35_value: i6, %io_events_sets_36_value: i6, %io_events_sets_37_value: i6, %io_events_sets_38_value: i6, %io_events_sets_39_value: i6, %io_events_sets_40_value: i6, %io_events_sets_41_value: i6, %io_events_sets_42_value: i6, %io_events_sets_43_value: i6, %io_events_sets_44_value: i6, %io_events_sets_45_value: i6, %io_events_sets_46_value: i6, %io_events_sets_47_value: i6, %io_events_sets_48_value: i6, %io_events_sets_49_value: i6) -> (io_perf_0_value: i6) {
    %0 = comb.extract %io_hpm_event from 0 {sv.namehint = "_events_incr_0_T_1"} : (i64) -> i6
    %events_incr_0_value = seq.firreg %2 clock %clock : i6
    %1 = hw.array_create %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_49_value, %io_events_sets_48_value, %io_events_sets_47_value, %io_events_sets_46_value, %io_events_sets_45_value, %io_events_sets_44_value, %io_events_sets_43_value, %io_events_sets_42_value, %io_events_sets_41_value, %io_events_sets_40_value, %io_events_sets_39_value, %io_events_sets_38_value, %io_events_sets_37_value, %io_events_sets_36_value, %io_events_sets_35_value, %io_events_sets_34_value, %io_events_sets_33_value, %io_events_sets_32_value, %io_events_sets_31_value, %io_events_sets_30_value, %io_events_sets_29_value, %io_events_sets_28_value, %io_events_sets_27_value, %io_events_sets_26_value, %io_events_sets_25_value, %io_events_sets_24_value, %io_events_sets_23_value, %io_events_sets_22_value, %io_events_sets_21_value, %io_events_sets_20_value, %io_events_sets_19_value, %io_events_sets_18_value, %io_events_sets_17_value, %io_events_sets_16_value, %io_events_sets_15_value, %io_events_sets_14_value, %io_events_sets_13_value, %io_events_sets_12_value, %io_events_sets_11_value, %io_events_sets_10_value, %io_events_sets_9_value, %io_events_sets_8_value, %io_events_sets_7_value, %io_events_sets_6_value, %io_events_sets_5_value, %io_events_sets_4_value, %io_events_sets_3_value, %io_events_sets_2_value, %io_events_sets_1_value, %io_events_sets_0_value : i6
    %2 = hw.array_get %1[%0] : !hw.array<64xi6>, i6
    %3 = comb.extract %io_hpm_event from 10 {sv.namehint = "_events_incr_1_T_1"} : (i64) -> i6
    %events_incr_1_value = seq.firreg %4 clock %clock : i6
    %4 = hw.array_get %1[%3] : !hw.array<64xi6>, i6
    %5 = comb.extract %io_hpm_event from 20 {sv.namehint = "_events_incr_2_T_1"} : (i64) -> i6
    %events_incr_2_value = seq.firreg %6 clock %clock : i6
    %6 = hw.array_get %1[%5] : !hw.array<64xi6>, i6
    %7 = comb.extract %io_hpm_event from 30 {sv.namehint = "_events_incr_3_T_1"} : (i64) -> i6
    %events_incr_3_value = seq.firreg %8 clock %clock : i6
    %8 = hw.array_get %1[%7] : !hw.array<64xi6>, i6
    %9 = comb.extract %io_hpm_event from 40 {sv.namehint = "_event_op_0_T"} : (i64) -> i5
    %event_op_0 = seq.firreg %9 clock %clock : i5
    %10 = comb.extract %io_hpm_event from 45 {sv.namehint = "_event_op_1_T"} : (i64) -> i5
    %event_op_1 = seq.firreg %10 clock %clock : i5
    %11 = comb.extract %io_hpm_event from 50 {sv.namehint = "_event_op_2_T"} : (i64) -> i5
    %event_op_2 = seq.firreg %11 clock %clock : i5
    %12 = comb.extract %event_op_0 from 0 {sv.namehint = "_event_step_0_T"} : (i5) -> i1
    %13 = comb.and bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_1"} : i6
    %14 = comb.extract %event_op_0 from 1 {sv.namehint = "_event_step_0_T_2"} : (i5) -> i1
    %15 = comb.xor bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_3"} : i6
    %16 = comb.extract %event_op_0 from 2 {sv.namehint = "_event_step_0_T_4"} : (i5) -> i1
    %17 = comb.add %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_6"} : i6
    %18 = comb.or bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_7"} : i6
    %19 = comb.mux bin %16, %17, %18 {sv.namehint = "_event_step_0_T_8"} : i6
    %20 = comb.mux bin %14, %15, %19 {sv.namehint = "_event_step_0_T_9"} : i6
    %21 = comb.mux bin %12, %13, %20 {sv.namehint = "event_step_0"} : i6
    %22 = comb.extract %event_op_1 from 0 {sv.namehint = "_event_step_1_T"} : (i5) -> i1
    %23 = comb.and bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_1"} : i6
    %24 = comb.extract %event_op_1 from 1 {sv.namehint = "_event_step_1_T_2"} : (i5) -> i1
    %25 = comb.xor bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_3"} : i6
    %26 = comb.extract %event_op_1 from 2 {sv.namehint = "_event_step_1_T_4"} : (i5) -> i1
    %27 = comb.add %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_6"} : i6
    %28 = comb.or bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_7"} : i6
    %29 = comb.mux bin %26, %27, %28 {sv.namehint = "_event_step_1_T_8"} : i6
    %30 = comb.mux bin %24, %25, %29 {sv.namehint = "_event_step_1_T_9"} : i6
    %31 = comb.mux bin %22, %23, %30 {sv.namehint = "event_step_1"} : i6
    %event_op_2_reg = seq.firreg %event_op_2 clock %clock : i5
    %event_step_0_reg = seq.firreg %21 clock %clock : i6
    %event_step_1_reg = seq.firreg %31 clock %clock : i6
    %32 = comb.extract %event_op_2_reg from 0 {sv.namehint = "_selected_T"} : (i5) -> i1
    %33 = comb.and bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_1"} : i6
    %34 = comb.extract %event_op_2_reg from 1 {sv.namehint = "_selected_T_2"} : (i5) -> i1
    %35 = comb.xor bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_3"} : i6
    %36 = comb.extract %event_op_2_reg from 2 {sv.namehint = "_selected_T_4"} : (i5) -> i1
    %37 = comb.add %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_6"} : i6
    %38 = comb.or bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_7"} : i6
    %39 = comb.mux bin %36, %37, %38 {sv.namehint = "_selected_T_8"} : i6
    %40 = comb.mux bin %34, %35, %39 {sv.namehint = "_selected_T_9"} : i6
    %41 = comb.mux bin %32, %33, %40 {sv.namehint = "selected"} : i6
    %io_perf_0_value_REG = seq.firreg %41 clock %clock : i6
    %io_perf_0_value_REG_1 = seq.firreg %io_perf_0_value_REG clock %clock : i6
    hw.output %io_perf_0_value_REG_1 : i6
  }
  hw.module private @HPerfCounter_20(%clock: i1, %io_hpm_event: i64, %io_events_sets_0_value: i6, %io_events_sets_1_value: i6, %io_events_sets_2_value: i6, %io_events_sets_3_value: i6, %io_events_sets_4_value: i6, %io_events_sets_5_value: i6, %io_events_sets_6_value: i6, %io_events_sets_7_value: i6, %io_events_sets_8_value: i6, %io_events_sets_9_value: i6, %io_events_sets_10_value: i6, %io_events_sets_11_value: i6, %io_events_sets_12_value: i6, %io_events_sets_13_value: i6, %io_events_sets_14_value: i6, %io_events_sets_15_value: i6, %io_events_sets_16_value: i6, %io_events_sets_17_value: i6, %io_events_sets_18_value: i6, %io_events_sets_19_value: i6, %io_events_sets_20_value: i6, %io_events_sets_21_value: i6, %io_events_sets_22_value: i6, %io_events_sets_23_value: i6, %io_events_sets_24_value: i6, %io_events_sets_25_value: i6, %io_events_sets_26_value: i6, %io_events_sets_27_value: i6, %io_events_sets_28_value: i6, %io_events_sets_29_value: i6, %io_events_sets_30_value: i6, %io_events_sets_31_value: i6, %io_events_sets_32_value: i6, %io_events_sets_33_value: i6, %io_events_sets_34_value: i6, %io_events_sets_35_value: i6, %io_events_sets_36_value: i6, %io_events_sets_37_value: i6, %io_events_sets_38_value: i6, %io_events_sets_39_value: i6, %io_events_sets_40_value: i6, %io_events_sets_41_value: i6, %io_events_sets_42_value: i6, %io_events_sets_43_value: i6, %io_events_sets_44_value: i6, %io_events_sets_45_value: i6, %io_events_sets_46_value: i6, %io_events_sets_47_value: i6, %io_events_sets_48_value: i6, %io_events_sets_49_value: i6) -> (io_perf_0_value: i6) {
    %0 = comb.extract %io_hpm_event from 0 {sv.namehint = "_events_incr_0_T_1"} : (i64) -> i6
    %events_incr_0_value = seq.firreg %2 clock %clock : i6
    %1 = hw.array_create %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_0_value, %io_events_sets_49_value, %io_events_sets_48_value, %io_events_sets_47_value, %io_events_sets_46_value, %io_events_sets_45_value, %io_events_sets_44_value, %io_events_sets_43_value, %io_events_sets_42_value, %io_events_sets_41_value, %io_events_sets_40_value, %io_events_sets_39_value, %io_events_sets_38_value, %io_events_sets_37_value, %io_events_sets_36_value, %io_events_sets_35_value, %io_events_sets_34_value, %io_events_sets_33_value, %io_events_sets_32_value, %io_events_sets_31_value, %io_events_sets_30_value, %io_events_sets_29_value, %io_events_sets_28_value, %io_events_sets_27_value, %io_events_sets_26_value, %io_events_sets_25_value, %io_events_sets_24_value, %io_events_sets_23_value, %io_events_sets_22_value, %io_events_sets_21_value, %io_events_sets_20_value, %io_events_sets_19_value, %io_events_sets_18_value, %io_events_sets_17_value, %io_events_sets_16_value, %io_events_sets_15_value, %io_events_sets_14_value, %io_events_sets_13_value, %io_events_sets_12_value, %io_events_sets_11_value, %io_events_sets_10_value, %io_events_sets_9_value, %io_events_sets_8_value, %io_events_sets_7_value, %io_events_sets_6_value, %io_events_sets_5_value, %io_events_sets_4_value, %io_events_sets_3_value, %io_events_sets_2_value, %io_events_sets_1_value, %io_events_sets_0_value : i6
    %2 = hw.array_get %1[%0] : !hw.array<64xi6>, i6
    %3 = comb.extract %io_hpm_event from 10 {sv.namehint = "_events_incr_1_T_1"} : (i64) -> i6
    %events_incr_1_value = seq.firreg %4 clock %clock : i6
    %4 = hw.array_get %1[%3] : !hw.array<64xi6>, i6
    %5 = comb.extract %io_hpm_event from 20 {sv.namehint = "_events_incr_2_T_1"} : (i64) -> i6
    %events_incr_2_value = seq.firreg %6 clock %clock : i6
    %6 = hw.array_get %1[%5] : !hw.array<64xi6>, i6
    %7 = comb.extract %io_hpm_event from 30 {sv.namehint = "_events_incr_3_T_1"} : (i64) -> i6
    %events_incr_3_value = seq.firreg %8 clock %clock : i6
    %8 = hw.array_get %1[%7] : !hw.array<64xi6>, i6
    %9 = comb.extract %io_hpm_event from 40 {sv.namehint = "_event_op_0_T"} : (i64) -> i5
    %event_op_0 = seq.firreg %9 clock %clock : i5
    %10 = comb.extract %io_hpm_event from 45 {sv.namehint = "_event_op_1_T"} : (i64) -> i5
    %event_op_1 = seq.firreg %10 clock %clock : i5
    %11 = comb.extract %io_hpm_event from 50 {sv.namehint = "_event_op_2_T"} : (i64) -> i5
    %event_op_2 = seq.firreg %11 clock %clock : i5
    %12 = comb.extract %event_op_0 from 0 {sv.namehint = "_event_step_0_T"} : (i5) -> i1
    %13 = comb.and bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_1"} : i6
    %14 = comb.extract %event_op_0 from 1 {sv.namehint = "_event_step_0_T_2"} : (i5) -> i1
    %15 = comb.xor bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_3"} : i6
    %16 = comb.extract %event_op_0 from 2 {sv.namehint = "_event_step_0_T_4"} : (i5) -> i1
    %17 = comb.add %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_6"} : i6
    %18 = comb.or bin %events_incr_0_value, %events_incr_1_value {sv.namehint = "_event_step_0_T_7"} : i6
    %19 = comb.mux bin %16, %17, %18 {sv.namehint = "_event_step_0_T_8"} : i6
    %20 = comb.mux bin %14, %15, %19 {sv.namehint = "_event_step_0_T_9"} : i6
    %21 = comb.mux bin %12, %13, %20 {sv.namehint = "event_step_0"} : i6
    %22 = comb.extract %event_op_1 from 0 {sv.namehint = "_event_step_1_T"} : (i5) -> i1
    %23 = comb.and bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_1"} : i6
    %24 = comb.extract %event_op_1 from 1 {sv.namehint = "_event_step_1_T_2"} : (i5) -> i1
    %25 = comb.xor bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_3"} : i6
    %26 = comb.extract %event_op_1 from 2 {sv.namehint = "_event_step_1_T_4"} : (i5) -> i1
    %27 = comb.add %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_6"} : i6
    %28 = comb.or bin %events_incr_2_value, %events_incr_3_value {sv.namehint = "_event_step_1_T_7"} : i6
    %29 = comb.mux bin %26, %27, %28 {sv.namehint = "_event_step_1_T_8"} : i6
    %30 = comb.mux bin %24, %25, %29 {sv.namehint = "_event_step_1_T_9"} : i6
    %31 = comb.mux bin %22, %23, %30 {sv.namehint = "event_step_1"} : i6
    %event_op_2_reg = seq.firreg %event_op_2 clock %clock : i5
    %event_step_0_reg = seq.firreg %21 clock %clock : i6
    %event_step_1_reg = seq.firreg %31 clock %clock : i6
    %32 = comb.extract %event_op_2_reg from 0 {sv.namehint = "_selected_T"} : (i5) -> i1
    %33 = comb.and bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_1"} : i6
    %34 = comb.extract %event_op_2_reg from 1 {sv.namehint = "_selected_T_2"} : (i5) -> i1
    %35 = comb.xor bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_3"} : i6
    %36 = comb.extract %event_op_2_reg from 2 {sv.namehint = "_selected_T_4"} : (i5) -> i1
    %37 = comb.add %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_6"} : i6
    %38 = comb.or bin %event_step_0_reg, %event_step_1_reg {sv.namehint = "_selected_T_7"} : i6
    %39 = comb.mux bin %36, %37, %38 {sv.namehint = "_selected_T_8"} : i6
    %40 = comb.mux bin %34, %35, %39 {sv.namehint = "_selected_T_9"} : i6
    %41 = comb.mux bin %32, %33, %40 {sv.namehint = "selected"} : i6
    %io_perf_0_value_REG = seq.firreg %41 clock %clock : i6
    %io_perf_0_value_REG_1 = seq.firreg %io_perf_0_value_REG clock %clock : i6
    hw.output %io_perf_0_value_REG_1 : i6
  }
  hw.module private @HPerfMonitor_2(%clock: i1, %io_hpm_event_0: i64, %io_hpm_event_1: i64, %io_hpm_event_2: i64, %io_hpm_event_3: i64, %io_hpm_event_4: i64, %io_events_sets_0_value: i6, %io_events_sets_1_value: i6, %io_events_sets_2_value: i6, %io_events_sets_3_value: i6, %io_events_sets_4_value: i6, %io_events_sets_5_value: i6, %io_events_sets_6_value: i6, %io_events_sets_7_value: i6, %io_events_sets_8_value: i6, %io_events_sets_9_value: i6, %io_events_sets_10_value: i6, %io_events_sets_11_value: i6, %io_events_sets_12_value: i6, %io_events_sets_13_value: i6, %io_events_sets_14_value: i6, %io_events_sets_15_value: i6, %io_events_sets_16_value: i6, %io_events_sets_17_value: i6, %io_events_sets_18_value: i6, %io_events_sets_19_value: i6, %io_events_sets_20_value: i6, %io_events_sets_21_value: i6, %io_events_sets_22_value: i6, %io_events_sets_23_value: i6, %io_events_sets_24_value: i6, %io_events_sets_25_value: i6, %io_events_sets_26_value: i6, %io_events_sets_27_value: i6, %io_events_sets_28_value: i6, %io_events_sets_29_value: i6, %io_events_sets_30_value: i6, %io_events_sets_31_value: i6, %io_events_sets_32_value: i6, %io_events_sets_33_value: i6, %io_events_sets_34_value: i6, %io_events_sets_35_value: i6, %io_events_sets_36_value: i6, %io_events_sets_37_value: i6, %io_events_sets_38_value: i6, %io_events_sets_39_value: i6, %io_events_sets_40_value: i6, %io_events_sets_41_value: i6, %io_events_sets_42_value: i6, %io_events_sets_43_value: i6, %io_events_sets_44_value: i6, %io_events_sets_45_value: i6, %io_events_sets_46_value: i6, %io_events_sets_47_value: i6, %io_events_sets_48_value: i6, %io_events_sets_49_value: i6) -> (io_perf_0_value: i6, io_perf_1_value: i6, io_perf_2_value: i6, io_perf_3_value: i6, io_perf_4_value: i6) {
    %hpc.io_perf_0_value = hw.instance "hpc" @HPerfCounter_16(clock: %clock: i1, io_hpm_event: %io_hpm_event_0: i64, io_events_sets_0_value: %io_events_sets_0_value: i6, io_events_sets_1_value: %io_events_sets_1_value: i6, io_events_sets_2_value: %io_events_sets_2_value: i6, io_events_sets_3_value: %io_events_sets_3_value: i6, io_events_sets_4_value: %io_events_sets_4_value: i6, io_events_sets_5_value: %io_events_sets_5_value: i6, io_events_sets_6_value: %io_events_sets_6_value: i6, io_events_sets_7_value: %io_events_sets_7_value: i6, io_events_sets_8_value: %io_events_sets_8_value: i6, io_events_sets_9_value: %io_events_sets_9_value: i6, io_events_sets_10_value: %io_events_sets_10_value: i6, io_events_sets_11_value: %io_events_sets_11_value: i6, io_events_sets_12_value: %io_events_sets_12_value: i6, io_events_sets_13_value: %io_events_sets_13_value: i6, io_events_sets_14_value: %io_events_sets_14_value: i6, io_events_sets_15_value: %io_events_sets_15_value: i6, io_events_sets_16_value: %io_events_sets_16_value: i6, io_events_sets_17_value: %io_events_sets_17_value: i6, io_events_sets_18_value: %io_events_sets_18_value: i6, io_events_sets_19_value: %io_events_sets_19_value: i6, io_events_sets_20_value: %io_events_sets_20_value: i6, io_events_sets_21_value: %io_events_sets_21_value: i6, io_events_sets_22_value: %io_events_sets_22_value: i6, io_events_sets_23_value: %io_events_sets_23_value: i6, io_events_sets_24_value: %io_events_sets_24_value: i6, io_events_sets_25_value: %io_events_sets_25_value: i6, io_events_sets_26_value: %io_events_sets_26_value: i6, io_events_sets_27_value: %io_events_sets_27_value: i6, io_events_sets_28_value: %io_events_sets_28_value: i6, io_events_sets_29_value: %io_events_sets_29_value: i6, io_events_sets_30_value: %io_events_sets_30_value: i6, io_events_sets_31_value: %io_events_sets_31_value: i6, io_events_sets_32_value: %io_events_sets_32_value: i6, io_events_sets_33_value: %io_events_sets_33_value: i6, io_events_sets_34_value: %io_events_sets_34_value: i6, io_events_sets_35_value: %io_events_sets_35_value: i6, io_events_sets_36_value: %io_events_sets_36_value: i6, io_events_sets_37_value: %io_events_sets_37_value: i6, io_events_sets_38_value: %io_events_sets_38_value: i6, io_events_sets_39_value: %io_events_sets_39_value: i6, io_events_sets_40_value: %io_events_sets_40_value: i6, io_events_sets_41_value: %io_events_sets_41_value: i6, io_events_sets_42_value: %io_events_sets_42_value: i6, io_events_sets_43_value: %io_events_sets_43_value: i6, io_events_sets_44_value: %io_events_sets_44_value: i6, io_events_sets_45_value: %io_events_sets_45_value: i6, io_events_sets_46_value: %io_events_sets_46_value: i6, io_events_sets_47_value: %io_events_sets_47_value: i6, io_events_sets_48_value: %io_events_sets_48_value: i6, io_events_sets_49_value: %io_events_sets_49_value: i6) -> (io_perf_0_value: i6)
    %hpc_1.io_perf_0_value = hw.instance "hpc_1" @HPerfCounter_17(clock: %clock: i1, io_hpm_event: %io_hpm_event_1: i64, io_events_sets_0_value: %io_events_sets_0_value: i6, io_events_sets_1_value: %io_events_sets_1_value: i6, io_events_sets_2_value: %io_events_sets_2_value: i6, io_events_sets_3_value: %io_events_sets_3_value: i6, io_events_sets_4_value: %io_events_sets_4_value: i6, io_events_sets_5_value: %io_events_sets_5_value: i6, io_events_sets_6_value: %io_events_sets_6_value: i6, io_events_sets_7_value: %io_events_sets_7_value: i6, io_events_sets_8_value: %io_events_sets_8_value: i6, io_events_sets_9_value: %io_events_sets_9_value: i6, io_events_sets_10_value: %io_events_sets_10_value: i6, io_events_sets_11_value: %io_events_sets_11_value: i6, io_events_sets_12_value: %io_events_sets_12_value: i6, io_events_sets_13_value: %io_events_sets_13_value: i6, io_events_sets_14_value: %io_events_sets_14_value: i6, io_events_sets_15_value: %io_events_sets_15_value: i6, io_events_sets_16_value: %io_events_sets_16_value: i6, io_events_sets_17_value: %io_events_sets_17_value: i6, io_events_sets_18_value: %io_events_sets_18_value: i6, io_events_sets_19_value: %io_events_sets_19_value: i6, io_events_sets_20_value: %io_events_sets_20_value: i6, io_events_sets_21_value: %io_events_sets_21_value: i6, io_events_sets_22_value: %io_events_sets_22_value: i6, io_events_sets_23_value: %io_events_sets_23_value: i6, io_events_sets_24_value: %io_events_sets_24_value: i6, io_events_sets_25_value: %io_events_sets_25_value: i6, io_events_sets_26_value: %io_events_sets_26_value: i6, io_events_sets_27_value: %io_events_sets_27_value: i6, io_events_sets_28_value: %io_events_sets_28_value: i6, io_events_sets_29_value: %io_events_sets_29_value: i6, io_events_sets_30_value: %io_events_sets_30_value: i6, io_events_sets_31_value: %io_events_sets_31_value: i6, io_events_sets_32_value: %io_events_sets_32_value: i6, io_events_sets_33_value: %io_events_sets_33_value: i6, io_events_sets_34_value: %io_events_sets_34_value: i6, io_events_sets_35_value: %io_events_sets_35_value: i6, io_events_sets_36_value: %io_events_sets_36_value: i6, io_events_sets_37_value: %io_events_sets_37_value: i6, io_events_sets_38_value: %io_events_sets_38_value: i6, io_events_sets_39_value: %io_events_sets_39_value: i6, io_events_sets_40_value: %io_events_sets_40_value: i6, io_events_sets_41_value: %io_events_sets_41_value: i6, io_events_sets_42_value: %io_events_sets_42_value: i6, io_events_sets_43_value: %io_events_sets_43_value: i6, io_events_sets_44_value: %io_events_sets_44_value: i6, io_events_sets_45_value: %io_events_sets_45_value: i6, io_events_sets_46_value: %io_events_sets_46_value: i6, io_events_sets_47_value: %io_events_sets_47_value: i6, io_events_sets_48_value: %io_events_sets_48_value: i6, io_events_sets_49_value: %io_events_sets_49_value: i6) -> (io_perf_0_value: i6)
    %hpc_2.io_perf_0_value = hw.instance "hpc_2" @HPerfCounter_18(clock: %clock: i1, io_hpm_event: %io_hpm_event_2: i64, io_events_sets_0_value: %io_events_sets_0_value: i6, io_events_sets_1_value: %io_events_sets_1_value: i6, io_events_sets_2_value: %io_events_sets_2_value: i6, io_events_sets_3_value: %io_events_sets_3_value: i6, io_events_sets_4_value: %io_events_sets_4_value: i6, io_events_sets_5_value: %io_events_sets_5_value: i6, io_events_sets_6_value: %io_events_sets_6_value: i6, io_events_sets_7_value: %io_events_sets_7_value: i6, io_events_sets_8_value: %io_events_sets_8_value: i6, io_events_sets_9_value: %io_events_sets_9_value: i6, io_events_sets_10_value: %io_events_sets_10_value: i6, io_events_sets_11_value: %io_events_sets_11_value: i6, io_events_sets_12_value: %io_events_sets_12_value: i6, io_events_sets_13_value: %io_events_sets_13_value: i6, io_events_sets_14_value: %io_events_sets_14_value: i6, io_events_sets_15_value: %io_events_sets_15_value: i6, io_events_sets_16_value: %io_events_sets_16_value: i6, io_events_sets_17_value: %io_events_sets_17_value: i6, io_events_sets_18_value: %io_events_sets_18_value: i6, io_events_sets_19_value: %io_events_sets_19_value: i6, io_events_sets_20_value: %io_events_sets_20_value: i6, io_events_sets_21_value: %io_events_sets_21_value: i6, io_events_sets_22_value: %io_events_sets_22_value: i6, io_events_sets_23_value: %io_events_sets_23_value: i6, io_events_sets_24_value: %io_events_sets_24_value: i6, io_events_sets_25_value: %io_events_sets_25_value: i6, io_events_sets_26_value: %io_events_sets_26_value: i6, io_events_sets_27_value: %io_events_sets_27_value: i6, io_events_sets_28_value: %io_events_sets_28_value: i6, io_events_sets_29_value: %io_events_sets_29_value: i6, io_events_sets_30_value: %io_events_sets_30_value: i6, io_events_sets_31_value: %io_events_sets_31_value: i6, io_events_sets_32_value: %io_events_sets_32_value: i6, io_events_sets_33_value: %io_events_sets_33_value: i6, io_events_sets_34_value: %io_events_sets_34_value: i6, io_events_sets_35_value: %io_events_sets_35_value: i6, io_events_sets_36_value: %io_events_sets_36_value: i6, io_events_sets_37_value: %io_events_sets_37_value: i6, io_events_sets_38_value: %io_events_sets_38_value: i6, io_events_sets_39_value: %io_events_sets_39_value: i6, io_events_sets_40_value: %io_events_sets_40_value: i6, io_events_sets_41_value: %io_events_sets_41_value: i6, io_events_sets_42_value: %io_events_sets_42_value: i6, io_events_sets_43_value: %io_events_sets_43_value: i6, io_events_sets_44_value: %io_events_sets_44_value: i6, io_events_sets_45_value: %io_events_sets_45_value: i6, io_events_sets_46_value: %io_events_sets_46_value: i6, io_events_sets_47_value: %io_events_sets_47_value: i6, io_events_sets_48_value: %io_events_sets_48_value: i6, io_events_sets_49_value: %io_events_sets_49_value: i6) -> (io_perf_0_value: i6)
    %hpc_3.io_perf_0_value = hw.instance "hpc_3" @HPerfCounter_19(clock: %clock: i1, io_hpm_event: %io_hpm_event_3: i64, io_events_sets_0_value: %io_events_sets_0_value: i6, io_events_sets_1_value: %io_events_sets_1_value: i6, io_events_sets_2_value: %io_events_sets_2_value: i6, io_events_sets_3_value: %io_events_sets_3_value: i6, io_events_sets_4_value: %io_events_sets_4_value: i6, io_events_sets_5_value: %io_events_sets_5_value: i6, io_events_sets_6_value: %io_events_sets_6_value: i6, io_events_sets_7_value: %io_events_sets_7_value: i6, io_events_sets_8_value: %io_events_sets_8_value: i6, io_events_sets_9_value: %io_events_sets_9_value: i6, io_events_sets_10_value: %io_events_sets_10_value: i6, io_events_sets_11_value: %io_events_sets_11_value: i6, io_events_sets_12_value: %io_events_sets_12_value: i6, io_events_sets_13_value: %io_events_sets_13_value: i6, io_events_sets_14_value: %io_events_sets_14_value: i6, io_events_sets_15_value: %io_events_sets_15_value: i6, io_events_sets_16_value: %io_events_sets_16_value: i6, io_events_sets_17_value: %io_events_sets_17_value: i6, io_events_sets_18_value: %io_events_sets_18_value: i6, io_events_sets_19_value: %io_events_sets_19_value: i6, io_events_sets_20_value: %io_events_sets_20_value: i6, io_events_sets_21_value: %io_events_sets_21_value: i6, io_events_sets_22_value: %io_events_sets_22_value: i6, io_events_sets_23_value: %io_events_sets_23_value: i6, io_events_sets_24_value: %io_events_sets_24_value: i6, io_events_sets_25_value: %io_events_sets_25_value: i6, io_events_sets_26_value: %io_events_sets_26_value: i6, io_events_sets_27_value: %io_events_sets_27_value: i6, io_events_sets_28_value: %io_events_sets_28_value: i6, io_events_sets_29_value: %io_events_sets_29_value: i6, io_events_sets_30_value: %io_events_sets_30_value: i6, io_events_sets_31_value: %io_events_sets_31_value: i6, io_events_sets_32_value: %io_events_sets_32_value: i6, io_events_sets_33_value: %io_events_sets_33_value: i6, io_events_sets_34_value: %io_events_sets_34_value: i6, io_events_sets_35_value: %io_events_sets_35_value: i6, io_events_sets_36_value: %io_events_sets_36_value: i6, io_events_sets_37_value: %io_events_sets_37_value: i6, io_events_sets_38_value: %io_events_sets_38_value: i6, io_events_sets_39_value: %io_events_sets_39_value: i6, io_events_sets_40_value: %io_events_sets_40_value: i6, io_events_sets_41_value: %io_events_sets_41_value: i6, io_events_sets_42_value: %io_events_sets_42_value: i6, io_events_sets_43_value: %io_events_sets_43_value: i6, io_events_sets_44_value: %io_events_sets_44_value: i6, io_events_sets_45_value: %io_events_sets_45_value: i6, io_events_sets_46_value: %io_events_sets_46_value: i6, io_events_sets_47_value: %io_events_sets_47_value: i6, io_events_sets_48_value: %io_events_sets_48_value: i6, io_events_sets_49_value: %io_events_sets_49_value: i6) -> (io_perf_0_value: i6)
    %hpc_4.io_perf_0_value = hw.instance "hpc_4" @HPerfCounter_20(clock: %clock: i1, io_hpm_event: %io_hpm_event_4: i64, io_events_sets_0_value: %io_events_sets_0_value: i6, io_events_sets_1_value: %io_events_sets_1_value: i6, io_events_sets_2_value: %io_events_sets_2_value: i6, io_events_sets_3_value: %io_events_sets_3_value: i6, io_events_sets_4_value: %io_events_sets_4_value: i6, io_events_sets_5_value: %io_events_sets_5_value: i6, io_events_sets_6_value: %io_events_sets_6_value: i6, io_events_sets_7_value: %io_events_sets_7_value: i6, io_events_sets_8_value: %io_events_sets_8_value: i6, io_events_sets_9_value: %io_events_sets_9_value: i6, io_events_sets_10_value: %io_events_sets_10_value: i6, io_events_sets_11_value: %io_events_sets_11_value: i6, io_events_sets_12_value: %io_events_sets_12_value: i6, io_events_sets_13_value: %io_events_sets_13_value: i6, io_events_sets_14_value: %io_events_sets_14_value: i6, io_events_sets_15_value: %io_events_sets_15_value: i6, io_events_sets_16_value: %io_events_sets_16_value: i6, io_events_sets_17_value: %io_events_sets_17_value: i6, io_events_sets_18_value: %io_events_sets_18_value: i6, io_events_sets_19_value: %io_events_sets_19_value: i6, io_events_sets_20_value: %io_events_sets_20_value: i6, io_events_sets_21_value: %io_events_sets_21_value: i6, io_events_sets_22_value: %io_events_sets_22_value: i6, io_events_sets_23_value: %io_events_sets_23_value: i6, io_events_sets_24_value: %io_events_sets_24_value: i6, io_events_sets_25_value: %io_events_sets_25_value: i6, io_events_sets_26_value: %io_events_sets_26_value: i6, io_events_sets_27_value: %io_events_sets_27_value: i6, io_events_sets_28_value: %io_events_sets_28_value: i6, io_events_sets_29_value: %io_events_sets_29_value: i6, io_events_sets_30_value: %io_events_sets_30_value: i6, io_events_sets_31_value: %io_events_sets_31_value: i6, io_events_sets_32_value: %io_events_sets_32_value: i6, io_events_sets_33_value: %io_events_sets_33_value: i6, io_events_sets_34_value: %io_events_sets_34_value: i6, io_events_sets_35_value: %io_events_sets_35_value: i6, io_events_sets_36_value: %io_events_sets_36_value: i6, io_events_sets_37_value: %io_events_sets_37_value: i6, io_events_sets_38_value: %io_events_sets_38_value: i6, io_events_sets_39_value: %io_events_sets_39_value: i6, io_events_sets_40_value: %io_events_sets_40_value: i6, io_events_sets_41_value: %io_events_sets_41_value: i6, io_events_sets_42_value: %io_events_sets_42_value: i6, io_events_sets_43_value: %io_events_sets_43_value: i6, io_events_sets_44_value: %io_events_sets_44_value: i6, io_events_sets_45_value: %io_events_sets_45_value: i6, io_events_sets_46_value: %io_events_sets_46_value: i6, io_events_sets_47_value: %io_events_sets_47_value: i6, io_events_sets_48_value: %io_events_sets_48_value: i6, io_events_sets_49_value: %io_events_sets_49_value: i6) -> (io_perf_0_value: i6)
    %io_perf_0_value_REG = seq.firreg %hpc.io_perf_0_value clock %clock : i6
    %io_perf_0_value_REG_1 = seq.firreg %io_perf_0_value_REG clock %clock : i6
    %io_perf_1_value_REG = seq.firreg %hpc_1.io_perf_0_value clock %clock : i6
    %io_perf_1_value_REG_1 = seq.firreg %io_perf_1_value_REG clock %clock : i6
    %io_perf_2_value_REG = seq.firreg %hpc_2.io_perf_0_value clock %clock : i6
    %io_perf_2_value_REG_1 = seq.firreg %io_perf_2_value_REG clock %clock : i6
    %io_perf_3_value_REG = seq.firreg %hpc_3.io_perf_0_value clock %clock : i6
    %io_perf_3_value_REG_1 = seq.firreg %io_perf_3_value_REG clock %clock : i6
    %io_perf_4_value_REG = seq.firreg %hpc_4.io_perf_0_value clock %clock : i6
    %io_perf_4_value_REG_1 = seq.firreg %io_perf_4_value_REG clock %clock : i6
    hw.output %io_perf_0_value_REG_1, %io_perf_1_value_REG_1, %io_perf_2_value_REG_1, %io_perf_3_value_REG_1, %io_perf_4_value_REG_1 : i6, i6, i6, i6, i6
  }
  hw.module private @DelayN_147(%clock: i1, %io_in: i1) -> (io_out: i1) {
    %REG = seq.firreg %io_in clock %clock : i1
    %REG_1 = seq.firreg %REG clock %clock : i1
    %REG_2 = seq.firreg %REG_1 clock %clock : i1
    %REG_3 = seq.firreg %REG_2 clock %clock : i1
    %REG_4 = seq.firreg %REG_3 clock %clock : i1
    hw.output %REG_4 : i1
  }
  hw.module private @DelayN_148(%clock: i1, %io_in_w_valid: i1, %io_in_w_bits_addr: i12, %io_in_w_bits_data: i64) -> (io_out_w_valid: i1, io_out_w_bits_addr: i12, io_out_w_bits_data: i64) {
    %REG_w_valid = seq.firreg %io_in_w_valid clock %clock : i1
    %REG_w_bits_addr = seq.firreg %io_in_w_bits_addr clock %clock : i12
    %REG_w_bits_data = seq.firreg %io_in_w_bits_data clock %clock : i64
    %REG_1_w_valid = seq.firreg %REG_w_valid clock %clock : i1
    %REG_1_w_bits_addr = seq.firreg %REG_w_bits_addr clock %clock : i12
    %REG_1_w_bits_data = seq.firreg %REG_w_bits_data clock %clock : i64
    hw.output %REG_1_w_valid, %REG_1_w_bits_addr, %REG_1_w_bits_data : i1, i12, i64
  }
  hw.module private @DelayN_149(%clock: i1, %io_in_w_valid: i1, %io_in_w_bits_addr: i12, %io_in_w_bits_data: i64) -> (io_out_w_valid: i1, io_out_w_bits_addr: i12, io_out_w_bits_data: i64) {
    %REG_w_valid = seq.firreg %io_in_w_valid clock %clock : i1
    %REG_w_bits_addr = seq.firreg %io_in_w_bits_addr clock %clock : i12
    %REG_w_bits_data = seq.firreg %io_in_w_bits_data clock %clock : i64
    %REG_1_w_valid = seq.firreg %REG_w_valid clock %clock : i1
    %REG_1_w_bits_addr = seq.firreg %REG_w_bits_addr clock %clock : i12
    %REG_1_w_bits_data = seq.firreg %REG_w_bits_data clock %clock : i64
    hw.output %REG_1_w_valid, %REG_1_w_bits_addr, %REG_1_w_bits_data : i1, i12, i64
  }
  hw.module private @CSRCacheErrorDecoder(%clock: i1, %reset: i1, %io_encoded_cache_error: i64) {
    %c-2147483646_i32 = hw.constant -2147483646 : i32
    %true = hw.constant true
    %0 = comb.extract %io_encoded_cache_error from 0 {sv.namehint = "decoded_cache_error_valid"} : (i64) -> i1
    %1 = comb.extract %io_encoded_cache_error from 1 {sv.namehint = "decoded_cache_error_report_to_beu"} : (i64) -> i1
    %2 = comb.extract %io_encoded_cache_error from 2 {sv.namehint = "decoded_cache_error_paddr"} : (i64) -> i36
    %3 = comb.extract %io_encoded_cache_error from 38 {sv.namehint = "decoded_cache_error_opType_atom"} : (i64) -> i1
    %4 = comb.extract %io_encoded_cache_error from 39 {sv.namehint = "decoded_cache_error_opType_release"} : (i64) -> i1
    %5 = comb.extract %io_encoded_cache_error from 40 {sv.namehint = "decoded_cache_error_opType_probe"} : (i64) -> i1
    %6 = comb.extract %io_encoded_cache_error from 41 {sv.namehint = "decoded_cache_error_opType_store"} : (i64) -> i1
    %7 = comb.extract %io_encoded_cache_error from 42 {sv.namehint = "decoded_cache_error_opType_load"} : (i64) -> i1
    %8 = comb.extract %io_encoded_cache_error from 43 {sv.namehint = "decoded_cache_error_opType_fetch"} : (i64) -> i1
    %9 = comb.extract %io_encoded_cache_error from 44 {sv.namehint = "decoded_cache_error_source_l2"} : (i64) -> i1
    %10 = comb.extract %io_encoded_cache_error from 45 {sv.namehint = "decoded_cache_error_source_data"} : (i64) -> i1
    %11 = comb.extract %io_encoded_cache_error from 46 {sv.namehint = "decoded_cache_error_source_tag"} : (i64) -> i1
    %REG = seq.firreg %0 clock %clock : i1
    %12 = comb.xor bin %REG, %true {sv.namehint = "_T"} : i1
    %13 = comb.and bin %0, %12 {sv.namehint = "_T_1"} : i1
    %14 = comb.xor bin %reset, %true {sv.namehint = "_T_3"} : i1
    %15 = comb.xor bin %reset, %true {sv.namehint = "_T_5"} : i1
    %16 = comb.xor bin %reset, %true {sv.namehint = "_T_7"} : i1
    %17 = comb.xor bin %reset, %true {sv.namehint = "_T_9"} : i1
    %18 = comb.xor bin %reset, %true {sv.namehint = "_T_11"} : i1
    %19 = comb.xor bin %reset, %true {sv.namehint = "_T_13"} : i1
    %20 = comb.xor bin %reset, %true {sv.namehint = "_T_15"} : i1
    %21 = comb.xor bin %reset, %true {sv.namehint = "_T_17"} : i1
    %22 = comb.xor bin %reset, %true {sv.namehint = "_T_19"} : i1
    %23 = comb.xor bin %reset, %true {sv.namehint = "_T_21"} : i1
    %24 = comb.xor bin %reset, %true {sv.namehint = "_T_23"} : i1
    %25 = comb.xor bin %reset, %true {sv.namehint = "_T_25"} : i1
    %26 = comb.xor bin %reset, %true {sv.namehint = "_T_27"} : i1
    sv.ifdef  "SYNTHESIS" {
    } else {
      sv.always posedge %clock {
        %PRINTF_COND_ = sv.macro.ref< "PRINTF_COND_"> : i1
        %27 = comb.and bin %PRINTF_COND_, %13, %14 : i1
        sv.if %27 {
          sv.fwrite %c-2147483646_i32, "CACHE_ERROR CSR reported an error:\0A"
        }
        %28 = comb.and bin %PRINTF_COND_, %13, %15 : i1
        sv.if %28 {
          sv.fwrite %c-2147483646_i32, "  paddr 0x%x\0A"(%2) : i36
        }
        %29 = comb.and bin %PRINTF_COND_, %13, %1, %16 : i1
        sv.if %29 {
          sv.fwrite %c-2147483646_i32, "  report to bus error unit\0A"
        }
        %30 = comb.and bin %PRINTF_COND_, %13, %11, %17 : i1
        sv.if %30 {
          sv.fwrite %c-2147483646_i32, "  tag\0A"
        }
        %31 = comb.and bin %PRINTF_COND_, %13, %10, %18 : i1
        sv.if %31 {
          sv.fwrite %c-2147483646_i32, "  data\0A"
        }
        %32 = comb.and bin %PRINTF_COND_, %13, %9, %19 : i1
        sv.if %32 {
          sv.fwrite %c-2147483646_i32, "  l2\0A"
        }
        %33 = comb.and bin %PRINTF_COND_, %13, %8, %20 : i1
        sv.if %33 {
          sv.fwrite %c-2147483646_i32, "  fetch\0A"
        }
        %34 = comb.and bin %PRINTF_COND_, %13, %7, %21 : i1
        sv.if %34 {
          sv.fwrite %c-2147483646_i32, "  load\0A"
        }
        %35 = comb.and bin %PRINTF_COND_, %13, %6, %22 : i1
        sv.if %35 {
          sv.fwrite %c-2147483646_i32, "  store\0A"
        }
        %36 = comb.and bin %PRINTF_COND_, %13, %5, %23 : i1
        sv.if %36 {
          sv.fwrite %c-2147483646_i32, "  probe\0A"
        }
        %37 = comb.and bin %PRINTF_COND_, %13, %4, %24 : i1
        sv.if %37 {
          sv.fwrite %c-2147483646_i32, "  release\0A"
        }
        %38 = comb.and bin %PRINTF_COND_, %13, %3, %25 : i1
        sv.if %38 {
          sv.fwrite %c-2147483646_i32, "  atom\0A"
        }
        %39 = comb.and bin %PRINTF_COND_, %13, %26 : i1
        sv.if %39 {
          sv.fwrite %c-2147483646_i32, "It should not happen in normal execution flow\0A"
        }
      }
    }
    hw.output
  }
  hw.module.extern private @DifftestArchEvent(%clock: i1, %enable: i1, %io_valid: i1, %io_interrupt: i32, %io_exception: i32, %io_exceptionPC: i64, %io_exceptionInst: i32, %io_coreid: i8) attributes {verilogName = "DifftestArchEvent"}
  hw.module private @DummyDPICWrapper_11(%clock: i1, %io: i169) {
    %0 = comb.extract %io from 0 {sv.namehint = "unpack_coreid"} : (i169) -> i8
    %1 = comb.extract %io from 8 {sv.namehint = "unpack_exceptionInst"} : (i169) -> i32
    %2 = comb.extract %io from 40 {sv.namehint = "unpack_exceptionPC"} : (i169) -> i64
    %3 = comb.extract %io from 104 {sv.namehint = "unpack_exception"} : (i169) -> i32
    %4 = comb.extract %io from 136 {sv.namehint = "unpack_interrupt"} : (i169) -> i32
    %5 = comb.extract %io from 168 {sv.namehint = "unpack_valid"} : (i169) -> i1
    hw.instance "dpic" @DifftestArchEvent(clock: %clock: i1, enable: %5: i1, io_valid: %5: i1, io_interrupt: %4: i32, io_exception: %3: i32, io_exceptionPC: %2: i64, io_exceptionInst: %1: i32, io_coreid: %0: i8) -> ()
    hw.output
  }
  hw.module private @Delayer_1(%clock: i1, %reset: i1, %i_valid: i1, %i_interrupt: i32, %i_exception: i32, %i_exceptionPC: i64) -> (o_valid: i1, o_interrupt: i32, o_exception: i32, o_exceptionPC: i64) {
    %c0_i64 = hw.constant 0 : i64
    %false = hw.constant false
    %c0_i32 = hw.constant 0 : i32
    %REG_valid = seq.firreg %i_valid clock %clock reset async %reset, %false : i1
    %REG_interrupt = seq.firreg %i_interrupt clock %clock reset async %reset, %c0_i32 : i32
    %REG_exception = seq.firreg %i_exception clock %clock reset async %reset, %c0_i32 : i32
    %REG_exceptionPC = seq.firreg %i_exceptionPC clock %clock reset async %reset, %c0_i64 : i64
    %REG_1_valid = seq.firreg %REG_valid clock %clock reset async %reset, %false : i1
    %REG_1_interrupt = seq.firreg %REG_interrupt clock %clock reset async %reset, %c0_i32 : i32
    %REG_1_exception = seq.firreg %REG_exception clock %clock reset async %reset, %c0_i32 : i32
    %REG_1_exceptionPC = seq.firreg %REG_exceptionPC clock %clock reset async %reset, %c0_i64 : i64
    %REG_2_valid = seq.firreg %REG_1_valid clock %clock reset async %reset, %false : i1
    %REG_2_interrupt = seq.firreg %REG_1_interrupt clock %clock reset async %reset, %c0_i32 : i32
    %REG_2_exception = seq.firreg %REG_1_exception clock %clock reset async %reset, %c0_i32 : i32
    %REG_2_exceptionPC = seq.firreg %REG_1_exceptionPC clock %clock reset async %reset, %c0_i64 : i64
    hw.output %REG_2_valid, %REG_2_interrupt, %REG_2_exception, %REG_2_exceptionPC : i1, i32, i32, i64
  }
  hw.module.extern private @DifftestCSRState(%clock: i1, %enable: i1, %io_priviledgeMode: i64, %io_mstatus: i64, %io_sstatus: i64, %io_mepc: i64, %io_sepc: i64, %io_mtval: i64, %io_stval: i64, %io_mtvec: i64, %io_stvec: i64, %io_mcause: i64, %io_scause: i64, %io_satp: i64, %io_mip: i64, %io_mie: i64, %io_mscratch: i64, %io_sscratch: i64, %io_mideleg: i64, %io_medeleg: i64, %io_coreid: i8) attributes {verilogName = "DifftestCSRState"}
  hw.module private @DummyDPICWrapper_12(%clock: i1, %io: i1160) {
    %true = hw.constant true
    %0 = comb.extract %io from 0 {sv.namehint = "unpack_coreid"} : (i1160) -> i8
    %1 = comb.extract %io from 8 {sv.namehint = "unpack_medeleg"} : (i1160) -> i64
    %2 = comb.extract %io from 72 {sv.namehint = "unpack_mideleg"} : (i1160) -> i64
    %3 = comb.extract %io from 136 {sv.namehint = "unpack_sscratch"} : (i1160) -> i64
    %4 = comb.extract %io from 200 {sv.namehint = "unpack_mscratch"} : (i1160) -> i64
    %5 = comb.extract %io from 264 {sv.namehint = "unpack_mie"} : (i1160) -> i64
    %6 = comb.extract %io from 328 {sv.namehint = "unpack_mip"} : (i1160) -> i64
    %7 = comb.extract %io from 392 {sv.namehint = "unpack_satp"} : (i1160) -> i64
    %8 = comb.extract %io from 456 {sv.namehint = "unpack_scause"} : (i1160) -> i64
    %9 = comb.extract %io from 520 {sv.namehint = "unpack_mcause"} : (i1160) -> i64
    %10 = comb.extract %io from 584 {sv.namehint = "unpack_stvec"} : (i1160) -> i64
    %11 = comb.extract %io from 648 {sv.namehint = "unpack_mtvec"} : (i1160) -> i64
    %12 = comb.extract %io from 712 {sv.namehint = "unpack_stval"} : (i1160) -> i64
    %13 = comb.extract %io from 776 {sv.namehint = "unpack_mtval"} : (i1160) -> i64
    %14 = comb.extract %io from 840 {sv.namehint = "unpack_sepc"} : (i1160) -> i64
    %15 = comb.extract %io from 904 {sv.namehint = "unpack_mepc"} : (i1160) -> i64
    %16 = comb.extract %io from 968 {sv.namehint = "unpack_sstatus"} : (i1160) -> i64
    %17 = comb.extract %io from 1032 {sv.namehint = "unpack_mstatus"} : (i1160) -> i64
    %18 = comb.extract %io from 1096 {sv.namehint = "unpack_priviledgeMode"} : (i1160) -> i64
    hw.instance "dpic" @DifftestCSRState(clock: %clock: i1, enable: %true: i1, io_priviledgeMode: %18: i64, io_mstatus: %17: i64, io_sstatus: %16: i64, io_mepc: %15: i64, io_sepc: %14: i64, io_mtval: %13: i64, io_stval: %12: i64, io_mtvec: %11: i64, io_stvec: %10: i64, io_mcause: %9: i64, io_scause: %8: i64, io_satp: %7: i64, io_mip: %6: i64, io_mie: %5: i64, io_mscratch: %4: i64, io_sscratch: %3: i64, io_mideleg: %2: i64, io_medeleg: %1: i64, io_coreid: %0: i8) -> ()
    hw.output
  }
  hw.module.extern private @DifftestDebugMode(%clock: i1, %enable: i1, %io_debugMode: i1, %io_dcsr: i64, %io_dpc: i64, %io_dscratch0: i64, %io_dscratch1: i64, %io_coreid: i8) attributes {verilogName = "DifftestDebugMode"}
  hw.module private @DummyDPICWrapper_13(%clock: i1, %io: i265) {
    %true = hw.constant true
    %0 = comb.extract %io from 0 {sv.namehint = "unpack_coreid"} : (i265) -> i8
    %1 = comb.extract %io from 8 {sv.namehint = "unpack_dscratch1"} : (i265) -> i64
    %2 = comb.extract %io from 72 {sv.namehint = "unpack_dscratch0"} : (i265) -> i64
    %3 = comb.extract %io from 136 {sv.namehint = "unpack_dpc"} : (i265) -> i64
    %4 = comb.extract %io from 200 {sv.namehint = "unpack_dcsr"} : (i265) -> i64
    %5 = comb.extract %io from 264 {sv.namehint = "unpack_debugMode"} : (i265) -> i1
    hw.instance "dpic" @DifftestDebugMode(clock: %clock: i1, enable: %true: i1, io_debugMode: %5: i1, io_dcsr: %4: i64, io_dpc: %3: i64, io_dscratch0: %2: i64, io_dscratch1: %1: i64, io_coreid: %0: i8) -> ()
    hw.output
  }
  hw.module @CSR(%clock: i1, %reset: i1, %io_in_valid: i1, %io_in_bits_src_0: i64, %io_in_bits_uop_cf_trigger_backendHit_0: i1, %io_in_bits_uop_cf_trigger_backendHit_1: i1, %io_in_bits_uop_cf_trigger_backendHit_2: i1, %io_in_bits_uop_cf_trigger_backendHit_3: i1, %io_in_bits_uop_cf_trigger_backendHit_4: i1, %io_in_bits_uop_cf_trigger_backendHit_5: i1, %io_in_bits_uop_cf_pd_isRVC: i1, %io_in_bits_uop_cf_pd_brType: i2, %io_in_bits_uop_cf_pd_isCall: i1, %io_in_bits_uop_cf_pd_isRet: i1, %io_in_bits_uop_ctrl_fuOpType: i7, %io_in_bits_uop_ctrl_rfWen: i1, %io_in_bits_uop_ctrl_fpWen: i1, %io_in_bits_uop_ctrl_imm: i20, %io_in_bits_uop_pdest: i6, %io_in_bits_uop_robIdx_flag: i1, %io_in_bits_uop_robIdx_value: i5, %io_in_bits_uop_lqIdx_flag: i1, %io_in_bits_uop_lqIdx_value: i4, %io_in_bits_uop_sqIdx_flag: i1, %io_in_bits_uop_sqIdx_value: i4, %io_in_bits_uop_debugInfo_enqRsTime: i64, %io_in_bits_uop_debugInfo_selectTime: i64, %io_in_bits_uop_debugInfo_issueTime: i64, %io_in_bits_uop_debugInfo_tlbFirstReqTime: i64, %io_in_bits_uop_debugInfo_tlbRespTime: i64, %io_redirectIn_valid: i1, %csrio_perf_perfEventsFrontend_0_value: i6, %csrio_perf_perfEventsFrontend_1_value: i6, %csrio_perf_perfEventsFrontend_2_value: i6, %csrio_perf_perfEventsFrontend_3_value: i6, %csrio_perf_perfEventsFrontend_4_value: i6, %csrio_perf_perfEventsFrontend_5_value: i6, %csrio_perf_perfEventsFrontend_6_value: i6, %csrio_perf_perfEventsFrontend_7_value: i6, %csrio_perf_perfEventsCtrl_0_value: i6, %csrio_perf_perfEventsCtrl_1_value: i6, %csrio_perf_perfEventsCtrl_2_value: i6, %csrio_perf_perfEventsCtrl_3_value: i6, %csrio_perf_perfEventsCtrl_4_value: i6, %csrio_perf_perfEventsCtrl_5_value: i6, %csrio_perf_perfEventsCtrl_6_value: i6, %csrio_perf_perfEventsCtrl_7_value: i6, %csrio_perf_perfEventsLsu_0_value: i6, %csrio_perf_perfEventsLsu_1_value: i6, %csrio_perf_perfEventsLsu_2_value: i6, %csrio_perf_perfEventsLsu_3_value: i6, %csrio_perf_perfEventsLsu_4_value: i6, %csrio_perf_perfEventsLsu_5_value: i6, %csrio_perf_perfEventsLsu_6_value: i6, %csrio_perf_perfEventsLsu_7_value: i6, %csrio_perf_perfEventsHc_0_value: i6, %csrio_perf_perfEventsHc_1_value: i6, %csrio_perf_perfEventsHc_2_value: i6, %csrio_perf_perfEventsHc_3_value: i6, %csrio_perf_perfEventsHc_4_value: i6, %csrio_perf_perfEventsHc_5_value: i6, %csrio_perf_perfEventsHc_6_value: i6, %csrio_perf_perfEventsHc_7_value: i6, %csrio_perf_perfEventsHc_8_value: i6, %csrio_perf_perfEventsHc_9_value: i6, %csrio_perf_perfEventsHc_10_value: i6, %csrio_perf_perfEventsHc_11_value: i6, %csrio_perf_perfEventsHc_12_value: i6, %csrio_perf_perfEventsHc_13_value: i6, %csrio_perf_perfEventsHc_14_value: i6, %csrio_perf_perfEventsHc_15_value: i6, %csrio_perf_perfEventsHc_16_value: i6, %csrio_perf_perfEventsHc_17_value: i6, %csrio_perf_perfEventsHc_18_value: i6, %csrio_perf_perfEventsHc_19_value: i6, %csrio_perf_perfEventsHc_20_value: i6, %csrio_perf_perfEventsHc_21_value: i6, %csrio_perf_perfEventsHc_22_value: i6, %csrio_perf_perfEventsHc_23_value: i6, %csrio_perf_perfEventsHc_24_value: i6, %csrio_perf_perfEventsHc_25_value: i6, %csrio_perf_perfEventsHc_26_value: i6, %csrio_perf_perfEventsHc_27_value: i6, %csrio_perf_perfEventsHc_28_value: i6, %csrio_perf_perfEventsHc_29_value: i6, %csrio_perf_perfEventsHc_30_value: i6, %csrio_perf_perfEventsHc_31_value: i6, %csrio_perf_perfEventsHc_32_value: i6, %csrio_perf_perfEventsHc_33_value: i6, %csrio_perf_perfEventsHc_34_value: i6, %csrio_perf_perfEventsHc_35_value: i6, %csrio_perf_perfEventsHc_36_value: i6, %csrio_perf_perfEventsHc_37_value: i6, %csrio_perf_perfEventsHc_38_value: i6, %csrio_perf_perfEventsHc_39_value: i6, %csrio_perf_perfEventsHc_40_value: i6, %csrio_perf_perfEventsHc_41_value: i6, %csrio_perf_perfEventsHc_42_value: i6, %csrio_perf_perfEventsHc_43_value: i6, %csrio_perf_perfEventsHc_44_value: i6, %csrio_perf_perfEventsHc_45_value: i6, %csrio_perf_perfEventsHc_46_value: i6, %csrio_perf_perfEventsHc_47_value: i6, %csrio_perf_perfEventsHc_48_value: i6, %csrio_perf_perfEventsHc_49_value: i6, %csrio_perf_retiredInstr: i3, %csrio_fpu_fflags_valid: i1, %csrio_fpu_fflags_bits: i5, %csrio_fpu_dirty_fs: i1, %csrio_exception_valid: i1, %csrio_exception_bits_uop_cf_pc: i39, %csrio_exception_bits_uop_cf_exceptionVec_0: i1, %csrio_exception_bits_uop_cf_exceptionVec_1: i1, %csrio_exception_bits_uop_cf_exceptionVec_2: i1, %csrio_exception_bits_uop_cf_exceptionVec_3: i1, %csrio_exception_bits_uop_cf_exceptionVec_4: i1, %csrio_exception_bits_uop_cf_exceptionVec_5: i1, %csrio_exception_bits_uop_cf_exceptionVec_6: i1, %csrio_exception_bits_uop_cf_exceptionVec_7: i1, %csrio_exception_bits_uop_cf_exceptionVec_8: i1, %csrio_exception_bits_uop_cf_exceptionVec_9: i1, %csrio_exception_bits_uop_cf_exceptionVec_11: i1, %csrio_exception_bits_uop_cf_exceptionVec_12: i1, %csrio_exception_bits_uop_cf_exceptionVec_13: i1, %csrio_exception_bits_uop_cf_exceptionVec_15: i1, %csrio_exception_bits_uop_cf_trigger_frontendHit_0: i1, %csrio_exception_bits_uop_cf_trigger_frontendHit_1: i1, %csrio_exception_bits_uop_cf_trigger_frontendHit_2: i1, %csrio_exception_bits_uop_cf_trigger_frontendHit_3: i1, %csrio_exception_bits_uop_cf_trigger_backendHit_0: i1, %csrio_exception_bits_uop_cf_trigger_backendHit_1: i1, %csrio_exception_bits_uop_cf_trigger_backendHit_2: i1, %csrio_exception_bits_uop_cf_trigger_backendHit_3: i1, %csrio_exception_bits_uop_cf_trigger_backendHit_4: i1, %csrio_exception_bits_uop_cf_trigger_backendHit_5: i1, %csrio_exception_bits_uop_cf_crossPageIPFFix: i1, %csrio_exception_bits_uop_ctrl_singleStep: i1, %csrio_exception_bits_isInterrupt: i1, %csrio_memExceptionVAddr: i39, %csrio_externalInterrupt_mtip: i1, %csrio_externalInterrupt_msip: i1, %csrio_externalInterrupt_meip: i1, %csrio_externalInterrupt_seip: i1, %csrio_externalInterrupt_debug: i1, %csrio_distributedUpdate_0_w_valid: i1, %csrio_distributedUpdate_0_w_bits_addr: i12, %csrio_distributedUpdate_0_w_bits_data: i64, %csrio_distributedUpdate_1_w_valid: i1, %csrio_distributedUpdate_1_w_bits_addr: i12, %csrio_distributedUpdate_1_w_bits_data: i64) -> (io_out_valid: i1, io_out_bits_data: i64, io_out_bits_uop_cf_exceptionVec_2: i1, io_out_bits_uop_cf_exceptionVec_3: i1, io_out_bits_uop_cf_exceptionVec_8: i1, io_out_bits_uop_cf_exceptionVec_9: i1, io_out_bits_uop_cf_exceptionVec_11: i1, io_out_bits_uop_cf_trigger_backendHit_0: i1, io_out_bits_uop_cf_trigger_backendHit_1: i1, io_out_bits_uop_cf_trigger_backendHit_2: i1, io_out_bits_uop_cf_trigger_backendHit_3: i1, io_out_bits_uop_cf_trigger_backendHit_4: i1, io_out_bits_uop_cf_trigger_backendHit_5: i1, io_out_bits_uop_cf_pd_isRVC: i1, io_out_bits_uop_cf_pd_brType: i2, io_out_bits_uop_cf_pd_isCall: i1, io_out_bits_uop_cf_pd_isRet: i1, io_out_bits_uop_ctrl_rfWen: i1, io_out_bits_uop_ctrl_fpWen: i1, io_out_bits_uop_ctrl_flushPipe: i1, io_out_bits_uop_ctrl_imm: i20, io_out_bits_uop_pdest: i6, io_out_bits_uop_robIdx_flag: i1, io_out_bits_uop_robIdx_value: i5, io_out_bits_uop_lqIdx_flag: i1, io_out_bits_uop_lqIdx_value: i4, io_out_bits_uop_sqIdx_flag: i1, io_out_bits_uop_sqIdx_value: i4, io_out_bits_uop_debugInfo_enqRsTime: i64, io_out_bits_uop_debugInfo_selectTime: i64, io_out_bits_uop_debugInfo_issueTime: i64, io_out_bits_uop_debugInfo_tlbFirstReqTime: i64, io_out_bits_uop_debugInfo_tlbRespTime: i64, csrio_isPerfCnt: i1, csrio_fpu_frm: i3, csrio_isXRet: i1, csrio_trapTarget: i39, csrio_interrupt: i1, csrio_wfi_event: i1, csrio_tlb_satp_mode: i4, csrio_tlb_satp_asid: i16, csrio_tlb_satp_ppn: i44, csrio_tlb_satp_changed: i1, csrio_tlb_priv_mxr: i1, csrio_tlb_priv_sum: i1, csrio_tlb_priv_imode: i2, csrio_tlb_priv_dmode: i2, csrio_disableSfence: i1, csrio_customCtrl_l2_pf_store_only: i1, csrio_customCtrl_icache_parity_enable: i1, csrio_customCtrl_lvpred_timeout: i5, csrio_customCtrl_bp_ctrl_ubtb_enable: i1, csrio_customCtrl_bp_ctrl_btb_enable: i1, csrio_customCtrl_bp_ctrl_tage_enable: i1, csrio_customCtrl_bp_ctrl_sc_enable: i1, csrio_customCtrl_bp_ctrl_ras_enable: i1, csrio_customCtrl_ldld_vio_check_enable: i1, csrio_customCtrl_cache_error_enable: i1, csrio_customCtrl_uncache_write_outstanding_enable: i1, csrio_customCtrl_fusion_enable: i1, csrio_customCtrl_wfi_enable: i1, csrio_customCtrl_svinval_enable: i1, csrio_customCtrl_distribute_csr_w_valid: i1, csrio_customCtrl_distribute_csr_w_bits_addr: i12, csrio_customCtrl_distribute_csr_w_bits_data: i64, csrio_customCtrl_singlestep: i1, csrio_customCtrl_frontend_trigger_t_valid: i1, csrio_customCtrl_frontend_trigger_t_bits_addr: i2, csrio_customCtrl_frontend_trigger_t_bits_tdata_matchType: i2, csrio_customCtrl_frontend_trigger_t_bits_tdata_select: i1, csrio_customCtrl_frontend_trigger_t_bits_tdata_timing: i1, csrio_customCtrl_frontend_trigger_t_bits_tdata_chain: i1, csrio_customCtrl_frontend_trigger_t_bits_tdata_tdata2: i64, csrio_customCtrl_mem_trigger_t_valid: i1, csrio_customCtrl_mem_trigger_t_bits_addr: i3, csrio_customCtrl_mem_trigger_t_bits_tdata_matchType: i2, csrio_customCtrl_mem_trigger_t_bits_tdata_select: i1, csrio_customCtrl_mem_trigger_t_bits_tdata_chain: i1, csrio_customCtrl_mem_trigger_t_bits_tdata_tdata2: i64, csrio_customCtrl_trigger_enable_0: i1, csrio_customCtrl_trigger_enable_1: i1, csrio_customCtrl_trigger_enable_2: i1, csrio_customCtrl_trigger_enable_3: i1, csrio_customCtrl_trigger_enable_4: i1, csrio_customCtrl_trigger_enable_5: i1, csrio_customCtrl_trigger_enable_6: i1, csrio_customCtrl_trigger_enable_7: i1, csrio_customCtrl_trigger_enable_8: i1, csrio_customCtrl_trigger_enable_9: i1) {
    %c0_i40 = hw.constant 0 : i40
    %c-8288683_i63 = hw.constant -8288683 : i63
    %false = hw.constant false
    %c-49963_i22 = hw.constant -49963 : i22
    %c0_i43 = hw.constant 0 : i43
    %c-811299_i63 = hw.constant -811299 : i63
    %c-118639_i19 = hw.constant -118639 : i19
    %c0_i16 = hw.constant 0 : i16
    %c-18409_i16 = hw.constant -18409 : i16
    %c0_i32 = hw.constant 0 : i32 {sv.namehint = "difftest_sink_exceptionInst"}
    %c0_i28 = hw.constant 0 : i28
    %true = hw.constant true
    %c58728576_i35 = hw.constant 58728576 : i35
    %c0_i33 = hw.constant 0 : i33
    %c0_i25 = hw.constant 0 : i25
    %c0_i3 = hw.constant 0 : i3
    %c2_i39 = hw.constant 2 : i39
    %c0_i4 = hw.constant 0 : i4
    %c0_i59 = hw.constant 0 : i59
    %c0_i2 = hw.constant 0 : i2
    %c0_i30 = hw.constant 0 : i30
    %c0_i38 = hw.constant 0 : i38
    %c0_i7 = hw.constant 0 : i7
    %c2_i4 = hw.constant 2 : i4
    %c-1_i54 = hw.constant -1 : i54
    %c-1_i9 = hw.constant -1 : i9
    %c0_i62 = hw.constant 0 : i62
    %c0_i64 = hw.constant 0 : i64
    %c0_i4091 = hw.constant 0 : i4091
    %c832_i12 = hw.constant 832 : i12
    %c799_i12 = hw.constant 799 : i12
    %c-1248_i12 = hw.constant -1248 : i12
    %c-1281_i12 = hw.constant -1281 : i12
    %c-1_i59 = hw.constant -1 : i59
    %c-1_i5 = hw.constant -1 : i5
    %c0_i58 = hw.constant 0 : i58
    %c0_i61 = hw.constant 0 : i61
    %c1_i64 = hw.constant 1 : i64
    %c-239_i9 = hw.constant -239 : i9
    %c0_i52 = hw.constant 0 : i52
    %c4_i7 = hw.constant 4 : i7
    %c258_i12 = hw.constant 258 : i12
    %c10_i64 = hw.constant 10 : i64
    %c1490_i12 = hw.constant 1490 : i12
    %c803_i12 = hw.constant 803 : i12
    %c322_i12 = hw.constant 322 : i12
    %c822_i12 = hw.constant 822 : i12
    %c928_i12 = hw.constant 928 : i12
    %c955_i12 = hw.constant 955 : i12
    %c1473_i12 = hw.constant 1473 : i12
    %c828_i12 = hw.constant 828 : i12
    %c807_i12 = hw.constant 807 : i12
    %c1495_i12 = hw.constant 1495 : i12
    %c262_i12 = hw.constant 262 : i12
    %c835_i12 = hw.constant 835 : i12
    %c950_i12 = hw.constant 950 : i12
    %c1480_i12 = hw.constant 1480 : i12
    %c1986_i12 = hw.constant 1986 : i12
    %c818_i12 = hw.constant 818 : i12
    %c833_i12 = hw.constant 833 : i12
    %c1957_i12 = hw.constant 1957 : i12
    %c2003_i12 = hw.constant 2003 : i12
    %c1994_i12 = hw.constant 1994 : i12
    %c1491_i12 = hw.constant 1491 : i12
    %c2004_i12 = hw.constant 2004 : i12
    %c946_i12 = hw.constant 946 : i12
    %c1481_i12 = hw.constant 1481 : i12
    %c1476_i12 = hw.constant 1476 : i12
    %c813_i12 = hw.constant 813 : i12
    %c1998_i12 = hw.constant 1998 : i12
    %c771_i12 = hw.constant 771 : i12
    %c1485_i12 = hw.constant 1485 : i12
    %c808_i12 = hw.constant 808 : i12
    %c951_i12 = hw.constant 951 : i12
    %c1484_i12 = hw.constant 1484 : i12
    %c954_i12 = hw.constant 954 : i12
    %c823_i12 = hw.constant 823 : i12
    %c1472_i12 = hw.constant 1472 : i12
    %c812_i12 = hw.constant 812 : i12
    %c944_i12 = hw.constant 944 : i12
    %c2005_i12 = hw.constant 2005 : i12
    %c827_i12 = hw.constant 827 : i12
    %c768_i12 = hw.constant 768 : i12
    %c1496_i12 = hw.constant 1496 : i12
    %c3_i12 = hw.constant 3 : i12
    %c1477_i12 = hw.constant 1477 : i12
    %c959_i12 = hw.constant 959 : i12
    %c1474_i12 = hw.constant 1474 : i12
    %c1952_i12 = hw.constant 1952 : i12
    %c1993_i12 = hw.constant 1993 : i12
    %c323_i12 = hw.constant 323 : i12
    %c769_i12 = hw.constant 769 : i12
    %c816_i12 = hw.constant 816 : i12
    %c811_i12 = hw.constant 811 : i12
    %c1969_i12 = hw.constant 1969 : i12
    %c1492_i12 = hw.constant 1492 : i12
    %c947_i12 = hw.constant 947 : i12
    %c804_i12 = hw.constant 804 : i12
    %c1997_i12 = hw.constant 1997 : i12
    %c1488_i12 = hw.constant 1488 : i12
    %c958_i12 = hw.constant 958 : i12
    %c826_i12 = hw.constant 826 : i12
    %c772_i12 = hw.constant 772 : i12
    %c819_i12 = hw.constant 819 : i12
    %c1483_i12 = hw.constant 1483 : i12
    %c824_i12 = hw.constant 824 : i12
    %c2001_i12 = hw.constant 2001 : i12
    %c1996_i12 = hw.constant 1996 : i12
    %c773_i12 = hw.constant 773 : i12
    %c953_i12 = hw.constant 953 : i12
    %c805_i12 = hw.constant 805 : i12
    %c2_i12 = hw.constant 2 : i12
    %c1984_i12 = hw.constant 1984 : i12
    %c2006_i12 = hw.constant 2006 : i12
    %c1478_i12 = hw.constant 1478 : i12
    %c1493_i12 = hw.constant 1493 : i12
    %c256_i12 = hw.constant 256 : i12
    %c1970_i12 = hw.constant 1970 : i12
    %c1953_i12 = hw.constant 1953 : i12
    %c948_i12 = hw.constant 948 : i12
    %c324_i12 = hw.constant 324 : i12
    %c830_i12 = hw.constant 830 : i12
    %c1968_i12 = hw.constant 1968 : i12
    %c815_i12 = hw.constant 815 : i12
    %c1487_i12 = hw.constant 1487 : i12
    %c820_i12 = hw.constant 820 : i12
    %c260_i12 = hw.constant 260 : i12
    %c952_i12 = hw.constant 952 : i12
    %c825_i12 = hw.constant 825 : i12
    %c957_i12 = hw.constant 957 : i12
    %c2000_i12 = hw.constant 2000 : i12
    %c810_i12 = hw.constant 810 : i12
    %c1_i12 = hw.constant 1 : i12
    %c2002_i12 = hw.constant 2002 : i12
    %c774_i12 = hw.constant 774 : i12
    %c956_i12 = hw.constant 956 : i12
    %c821_i12 = hw.constant 821 : i12
    %c806_i12 = hw.constant 806 : i12
    %c834_i12 = hw.constant 834 : i12
    %c321_i12 = hw.constant 321 : i12
    %c1489_i12 = hw.constant 1489 : i12
    %c2007_i12 = hw.constant 2007 : i12
    %c261_i12 = hw.constant 261 : i12
    %c1494_i12 = hw.constant 1494 : i12
    %c770_i12 = hw.constant 770 : i12
    %c1479_i12 = hw.constant 1479 : i12
    %c817_i12 = hw.constant 817 : i12
    %c949_i12 = hw.constant 949 : i12
    %c1992_i12 = hw.constant 1992 : i12
    %c1482_i12 = hw.constant 1482 : i12
    %c320_i12 = hw.constant 320 : i12
    %c1475_i12 = hw.constant 1475 : i12
    %c829_i12 = hw.constant 829 : i12
    %c1954_i12 = hw.constant 1954 : i12
    %c930_i12 = hw.constant 930 : i12
    %c945_i12 = hw.constant 945 : i12
    %c814_i12 = hw.constant 814 : i12
    %c1999_i12 = hw.constant 1999 : i12
    %c1497_i12 = hw.constant 1497 : i12
    %c1486_i12 = hw.constant 1486 : i12
    %c1971_i12 = hw.constant 1971 : i12
    %c1956_i12 = hw.constant 1956 : i12
    %c1995_i12 = hw.constant 1995 : i12
    %c809_i12 = hw.constant 809 : i12
    %c1_i4096 = hw.constant 1 : i4096
    %c123_i8 = hw.constant 123 : i8
    %c384_i12 = hw.constant 384 : i12
    %c836_i12 = hw.constant 836 : i12
    %c831_i12 = hw.constant 831 : i12
    %c800_i12 = hw.constant 800 : i12
    %c7_i7 = hw.constant 7 : i7
    %c6_i7 = hw.constant 6 : i7
    %c5_i7 = hw.constant 5 : i7
    %c3_i7 = hw.constant 3 : i7
    %c2_i7 = hw.constant 2 : i7
    %c1_i7 = hw.constant 1 : i7
    %c7_i64 = hw.constant 7 : i64
    %c115_i64 = hw.constant 115 : i64
    %c96_i64 = hw.constant 96 : i64
    %c127_i64 = hw.constant 127 : i64
    %c25_i64 = hw.constant 25 : i64
    %c1073786880_i32 = hw.constant 1073786880 : i32
    %c0_i13 = hw.constant 0 : i13
    %c0_i39 = hw.constant 0 : i39 {sv.namehint = "_retTarget_T_3"}
    %c0_i60 = hw.constant 0 : i60
    %c-1_i64 = hw.constant -1 : i64
    %c0_i54 = hw.constant 0 : i54
    %c-3_i3 = hw.constant -3 : i3
    %c-7_i4 = hw.constant -7 : i4
    %c-9223372036853460691_i64 = hw.constant -9223372036853460691 : i64
    %c42949681152_i64 = hw.constant 42949681152 : i64
    %c97079_i64 = hw.constant 97079 : i64
    %c275146604800_i64 = hw.constant 275146604800 : i64
    %c550293209600_i64 = hw.constant 550293209600 : i64
    %c825439814400_i64 = hw.constant 825439814400 : i64
    %c-1280_i12 = hw.constant -1280 : i12
    %c-1249_i12 = hw.constant -1249 : i12
    %c0_i10 = hw.constant 0 : i10
    %c0_i12 = hw.constant 0 : i12
    %c-1274_i12 = hw.constant -1274 : i12
    %c-238_i12 = hw.constant -238 : i12
    %c-1259_i12 = hw.constant -1259 : i12
    %c-1252_i12 = hw.constant -1252 : i12
    %c-1271_i12 = hw.constant -1271 : i12
    %c-1277_i12 = hw.constant -1277 : i12
    %c-1267_i12 = hw.constant -1267 : i12
    %c-1263_i12 = hw.constant -1263 : i12
    %c-239_i12 = hw.constant -239 : i12
    %c-1600_i12 = hw.constant -1600 : i12
    %c-1568_i12 = hw.constant -1568 : i12
    %c-1270_i12 = hw.constant -1270 : i12
    %c-1276_i12 = hw.constant -1276 : i12
    %c-1256_i12 = hw.constant -1256 : i12
    %c-1255_i12 = hw.constant -1255 : i12
    %c-1266_i12 = hw.constant -1266 : i12
    %c-1260_i12 = hw.constant -1260 : i12
    %c-1251_i12 = hw.constant -1251 : i12
    %c-1269_i12 = hw.constant -1269 : i12
    %c-1257_i12 = hw.constant -1257 : i12
    %c-1272_i12 = hw.constant -1272 : i12
    %c-235_i12 = hw.constant -235 : i12
    %c-1254_i12 = hw.constant -1254 : i12
    %c-1261_i12 = hw.constant -1261 : i12
    %c-1250_i12 = hw.constant -1250 : i12
    %c-1275_i12 = hw.constant -1275 : i12
    %c-1265_i12 = hw.constant -1265 : i12
    %c-1258_i12 = hw.constant -1258 : i12
    %c-1253_i12 = hw.constant -1253 : i12
    %c-1278_i12 = hw.constant -1278 : i12
    %c-1268_i12 = hw.constant -1268 : i12
    %c-1273_i12 = hw.constant -1273 : i12
    %c-237_i12 = hw.constant -237 : i12
    %c-236_i12 = hw.constant -236 : i12
    %c-1264_i12 = hw.constant -1264 : i12
    %c-1262_i12 = hw.constant -1262 : i12
    %c-540432780724273921_i64 = hw.constant -540432780724273921 : i64
    %c46079_i64 = hw.constant 46079 : i64
    %c2730_i64 = hw.constant 2730 : i64
    %c-5_i4 = hw.constant -5 : i4
    %c-4_i4 = hw.constant -4 : i4
    %c-3_i4 = hw.constant -3 : i4
    %c2305843009213693952_i64 = hw.constant 2305843009213693952 : i64
    %c-8_i4 = hw.constant -8 : i4
    %c136_i64 = hw.constant 136 : i64
    %c-2_i2 = hw.constant -2 : i2
    %c546_i64 = hw.constant 546 : i64
    %c-1_i4 = hw.constant -1 : i4
    %c-1_i3 = hw.constant -1 : i3
    %c-4_i3 = hw.constant -4 : i3
    %c1083972277437661184_i64 = hw.constant 1083972277437661184 : i64
    %c9158923110660638731_i64 = hw.constant 9158923110660638731 : i64
    %c0_i34 = hw.constant 0 : i34
    %c67108864_i34 = hw.constant 67108864 : i34
    %c134217728_i34 = hw.constant 134217728 : i34
    %c201342976_i34 = hw.constant 201342976 : i34
    %c201408512_i34 = hw.constant 201408512 : i34
    %c234913792_i34 = hw.constant 234913792 : i34
    %c234914816_i34 = hw.constant 234914816 : i34
    %c234915840_i34 = hw.constant 234915840 : i34
    %c239075328_i34 = hw.constant 239075328 : i34
    %c239077376_i34 = hw.constant 239077376 : i34
    %c243269632_i34 = hw.constant 243269632 : i34
    %c243270656_i34 = hw.constant 243270656 : i34
    %c251658240_i34 = hw.constant 251658240 : i34
    %c268435455_i34 = hw.constant 268435455 : i34
    %c8589934591_i34 = hw.constant 8589934591 : i34
    %c-9223372023968964318_i64 = hw.constant -9223372023968964318 : i64
    %c-8070468124417196033_i64 = hw.constant -8070468124417196033 : i64
    %c-2_i64 = hw.constant -2 : i64
    %c0_i5 = hw.constant 0 : i5
    %c8070468124417196032_i64 = hw.constant 8070468124417196032 : i64
    %c-46080_i64 = hw.constant -46080 : i64
    %c-47128_i32 = hw.constant -47128 : i32
    %c2_i64 = hw.constant 2 : i64
    %c-2731_i64 = hw.constant -2731 : i64
    %c-137_i64 = hw.constant -137 : i64
    %c540432780724273920_i64 = hw.constant 540432780724273920 : i64
    %c-547_i64 = hw.constant -547 : i64
    %c-3_i64 = hw.constant -3 : i64
    %c-1_i2 = hw.constant -1 : i2
    %c5_i4 = hw.constant 5 : i4
    %c7_i4 = hw.constant 7 : i4
    %c4_i4 = hw.constant 4 : i4
    %c6_i4 = hw.constant 6 : i4
    %c1_i4 = hw.constant 1 : i4
    %c3_i4 = hw.constant 3 : i4
    %c3_i3 = hw.constant 3 : i3
    %c1_i3 = hw.constant 1 : i3
    %c2_i3 = hw.constant 2 : i3
    %c1_i2 = hw.constant 1 : i2
    %c0_i8 = hw.constant 0 : i8
    %dcsr = seq.firreg %3096 clock %clock reset async %reset, %c1073786880_i32 {sv.namehint = "_dcsrNew_WIRE_3"} : i32
    %dpc = seq.firreg %3082 clock %clock {sv.namehint = "difftest_sink_2_dpc"} : i64
    %dscratch = seq.firreg %1619 clock %clock {sv.namehint = "difftest_sink_2_dscratch0"} : i64
    %dscratch1 = seq.firreg %1068 clock %clock {sv.namehint = "difftest_sink_2_dscratch1"} : i64
    %debugMode = seq.firreg %3152 clock %clock reset async %reset, %false {sv.namehint = "difftest_sink_2_debugMode"} : i1
    %debugIntrEnable = seq.firreg %3098 clock %clock reset async %reset, %true : i1
    %0 = comb.extract %dcsr from 2 {sv.namehint = "_dcsrData_WIRE_step"} : (i32) -> i1
    %1 = comb.extract %dcsr from 11 {sv.namehint = "_dcsrData_WIRE_stepie"} : (i32) -> i1
    %2 = comb.extract %dcsr from 12 {sv.namehint = "_dcsrData_WIRE_ebreaku"} : (i32) -> i1
    %3 = comb.extract %dcsr from 13 {sv.namehint = "_dcsrData_WIRE_ebreaks"} : (i32) -> i1
    %4 = comb.extract %dcsr from 15 {sv.namehint = "_dcsrData_WIRE_ebreakm"} : (i32) -> i1
    %5 = comb.xor bin %debugMode, %true {sv.namehint = "_T_1112"} : i1
    %6 = comb.and bin %0, %5 {sv.namehint = "_csrio_customCtrl_singlestep_T_1"} : i1
    %tdata1Phy_0 = seq.firreg %1597 clock %clock reset async %reset, %c2305843009213693952_i64 {sv.namehint = "_WIRE_8"} : i64
    %tdata1Phy_1 = seq.firreg %1599 clock %clock reset async %reset, %c2305843009213693952_i64 {sv.namehint = "_WIRE_14"} : i64
    %tdata1Phy_2 = seq.firreg %1601 clock %clock reset async %reset, %c2305843009213693952_i64 {sv.namehint = "_WIRE_20"} : i64
    %tdata1Phy_3 = seq.firreg %1603 clock %clock reset async %reset, %c2305843009213693952_i64 {sv.namehint = "_WIRE_26"} : i64
    %tdata1Phy_4 = seq.firreg %1605 clock %clock reset async %reset, %c2305843009213693952_i64 {sv.namehint = "_WIRE_32"} : i64
    %tdata1Phy_5 = seq.firreg %1607 clock %clock reset async %reset, %c2305843009213693952_i64 {sv.namehint = "_WIRE_38"} : i64
    %tdata1Phy_6 = seq.firreg %1609 clock %clock reset async %reset, %c2305843009213693952_i64 {sv.namehint = "_WIRE_44"} : i64
    %tdata1Phy_7 = seq.firreg %1611 clock %clock reset async %reset, %c2305843009213693952_i64 {sv.namehint = "_WIRE_50"} : i64
    %tdata1Phy_8 = seq.firreg %1613 clock %clock reset async %reset, %c2305843009213693952_i64 {sv.namehint = "_WIRE_56"} : i64
    %tdata1Phy_9 = seq.firreg %1615 clock %clock reset async %reset, %c2305843009213693952_i64 {sv.namehint = "_WIRE_62"} : i64
    %tdata2Phy_0 = seq.firreg %1303 clock %clock : i64
    %tdata2Phy_1 = seq.firreg %1306 clock %clock : i64
    %tdata2Phy_2 = seq.firreg %1309 clock %clock : i64
    %tdata2Phy_3 = seq.firreg %1312 clock %clock : i64
    %tdata2Phy_4 = seq.firreg %1315 clock %clock : i64
    %tdata2Phy_5 = seq.firreg %1318 clock %clock : i64
    %tdata2Phy_6 = seq.firreg %1321 clock %clock : i64
    %tdata2Phy_7 = seq.firreg %1324 clock %clock : i64
    %tdata2Phy_8 = seq.firreg %1327 clock %clock : i64
    %tdata2Phy_9 = seq.firreg %1330 clock %clock : i64
    %tselectPhy = seq.firreg %1981 clock %clock reset async %reset, %c0_i4 : i4
    %tControlPhy = seq.firreg %2145 clock %clock reset async %reset, %c0_i64 : i64
    %triggerAction = seq.firreg %1541 clock %clock reset async %reset, %false : i1
    %7 = comb.icmp bin eq %tselectPhy, %c1_i4 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_6"} : i4
    %8 = comb.icmp bin eq %tselectPhy, %c6_i4 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_16"} : i4
    %9 = comb.concat %false, %7 : i1, i1
    %10 = comb.mux bin %8, %c-2_i2, %9 {sv.namehint = "_csrio_customCtrl_frontend_trigger_t_bits_addr_T_5"} : i2
    %11 = comb.icmp bin eq %tselectPhy, %c-8_i4 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_20"} : i4
    %12 = comb.mux bin %11, %c-1_i2, %10 {sv.namehint = "_csrio_customCtrl_frontend_trigger_t_bits_addr_T_7"} : i2
    %13 = comb.icmp bin eq %tselectPhy, %c2_i4 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_9"} : i4
    %14 = comb.icmp bin eq %tselectPhy, %c3_i4 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_10"} : i4
    %15 = comb.icmp bin eq %tselectPhy, %c4_i4 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_12"} : i4
    %16 = comb.concat %false, %14 : i1, i1
    %17 = comb.mux bin %15, %c-2_i2, %16 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_bits_addr_T_5"} : i2
    %18 = comb.icmp bin eq %tselectPhy, %c5_i4 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_14"} : i4
    %19 = comb.mux bin %18, %c-1_i2, %17 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_bits_addr_T_7"} : i2
    %20 = comb.icmp bin eq %tselectPhy, %c7_i4 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_18"} : i4
    %21 = comb.concat %false, %19 : i1, i2
    %22 = comb.mux bin %20, %c-4_i3, %21 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_bits_addr_T_9"} : i3
    %23 = comb.icmp bin eq %tselectPhy, %c-7_i4 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_22"} : i4
    %24 = comb.mux bin %23, %c-3_i3, %22 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_bits_addr_T_11"} : i3
    %25 = hw.array_create %tdata1Phy_0, %tdata1Phy_0, %tdata1Phy_0, %tdata1Phy_0, %tdata1Phy_0, %tdata1Phy_0, %tdata1Phy_9, %tdata1Phy_8, %tdata1Phy_7, %tdata1Phy_6, %tdata1Phy_5, %tdata1Phy_4, %tdata1Phy_3, %tdata1Phy_2, %tdata1Phy_1, %tdata1Phy_0 : i64
    %26 = hw.array_get %25[%tselectPhy] {sv.namehint = "_tdata1Phy_tdata1_WIRE_1"} : !hw.array<16xi64>, i4
    %27 = comb.extract %26 from 11 {sv.namehint = "csrio_customCtrl_frontend_trigger_t_bits_tdata_res_chain"} : (i64) -> i1
    %28 = comb.extract %26 from 18 {sv.namehint = "csrio_customCtrl_frontend_trigger_t_bits_tdata_res_timing"} : (i64) -> i1
    %29 = comb.extract %26 from 19 {sv.namehint = "csrio_customCtrl_frontend_trigger_t_bits_tdata_res_select"} : (i64) -> i1
    %30 = comb.extract %26 from 7 {sv.namehint = "csrio_customCtrl_frontend_trigger_t_bits_tdata_res_matchType"} : (i64) -> i2
    %31 = hw.array_create %tdata2Phy_0, %tdata2Phy_0, %tdata2Phy_0, %tdata2Phy_0, %tdata2Phy_0, %tdata2Phy_0, %tdata2Phy_9, %tdata2Phy_8, %tdata2Phy_7, %tdata2Phy_6, %tdata2Phy_5, %tdata2Phy_4, %tdata2Phy_3, %tdata2Phy_2, %tdata2Phy_1, %tdata2Phy_0 : i64
    %32 = hw.array_get %31[%tselectPhy] {sv.namehint = "csrio_customCtrl_mem_trigger_t_bits_tdata_res_tdata2"} : !hw.array<16xi64>, i4
    %33 = comb.extract %26 from 11 {sv.namehint = "csrio_customCtrl_mem_trigger_t_bits_tdata_res_chain"} : (i64) -> i1
    %34 = comb.extract %26 from 19 {sv.namehint = "csrio_customCtrl_mem_trigger_t_bits_tdata_res_select"} : (i64) -> i1
    %35 = comb.extract %26 from 7 {sv.namehint = "csrio_customCtrl_mem_trigger_t_bits_tdata_res_matchType"} : (i64) -> i2
    %mtvec = seq.firreg %1876 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_mtvec"} : i64
    %mcounteren = seq.firreg %1417 clock %clock reset async %reset, %c0_i64 : i64
    %mcause = seq.firreg %3129 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_mcause"} : i64
    %mtval = seq.firreg %3147 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_mtval"} : i64
    %mepc = seq.firreg %3225 clock %clock {sv.namehint = "difftest_sink_1_mepc"} : i64
    %mie = seq.firreg %1907 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_mie"} : i64
    %mipReg = seq.firreg %2643 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_mip"} : i64
    %36 = comb.concat %csrio_externalInterrupt_meip, %false, %csrio_externalInterrupt_seip, %false, %csrio_externalInterrupt_mtip, %c0_i3, %csrio_externalInterrupt_msip, %c0_i3 : i1, i1, i1, i1, i1, i3, i1, i3
    %37 = comb.extract %mipReg from 0 : (i64) -> i12
    %38 = comb.or %36, %37 {sv.namehint = "_mip_WIRE"} : i12
    %mhartid = seq.firreg %41 clock %clock : i64
    %REG = seq.firreg %reset clock %clock : i1
    %39 = comb.xor bin %reset, %true {sv.namehint = "_T_5"} : i1
    %40 = comb.and bin %REG, %39 {sv.namehint = "_T_6"} : i1
    %REG_1 = seq.firreg %40 clock %clock : i1
    %41 = comb.mux bin %REG_1, %c0_i64, %mhartid : i64
    %mstatus = seq.firreg %3151 clock %clock reset async %reset, %c42949681152_i64 {sv.namehint = "difftest_sink_1_mstatus"} : i64
    %42 = comb.extract %mstatus from 1 {sv.namehint = "mstatusStruct_ie_s"} : (i64) -> i1
    %43 = comb.extract %mstatus from 3 {sv.namehint = "mstatusStruct_ie_m"} : (i64) -> i1
    %44 = comb.extract %mstatus from 11 {sv.namehint = "mstatusStruct_mpp"} : (i64) -> i2
    %45 = comb.extract %mstatus from 17 {sv.namehint = "mstatusStruct_mprv"} : (i64) -> i1
    %46 = comb.extract %mstatus from 18 {sv.namehint = "tlbBundle_priv_sum"} : (i64) -> i1
    %47 = comb.extract %mstatus from 19 {sv.namehint = "tlbBundle_priv_mxr"} : (i64) -> i1
    %48 = comb.extract %mstatus from 20 {sv.namehint = "mstatusStruct_tvm"} : (i64) -> i1
    %49 = comb.extract %mstatus from 21 {sv.namehint = "mstatusStruct_tw"} : (i64) -> i1
    %50 = comb.extract %mstatus from 22 {sv.namehint = "mstatusStruct_tsr"} : (i64) -> i1
    %medeleg = seq.firreg %1373 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_medeleg"} : i64
    %mideleg = seq.firreg %2088 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_mideleg"} : i64
    %mscratch = seq.firreg %2124 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_mscratch"} : i64
    %cfgMerged_0 = seq.firreg %2595 clock %clock reset async %reset, %c0_i64 {sv.namehint = "_cfgs_WIRE_0"} : i64
    %cfgMerged_1 = seq.firreg %1299 clock %clock reset async %reset, %c0_i64 {sv.namehint = "_cfgs_WIRE_1"} : i64
    %51 = comb.extract %cfgMerged_0 from 7 {sv.namehint = "cfgs_0_l"} : (i64) -> i1
    %52 = comb.extract %cfgMerged_0 from 11 {sv.namehint = "cfgs_1_a"} : (i64) -> i2
    %53 = comb.extract %cfgMerged_0 from 15 {sv.namehint = "cfgs_1_l"} : (i64) -> i1
    %54 = comb.extract %cfgMerged_0 from 19 {sv.namehint = "cfgs_2_a"} : (i64) -> i2
    %55 = comb.extract %cfgMerged_0 from 23 {sv.namehint = "cfgs_2_l"} : (i64) -> i1
    %56 = comb.extract %cfgMerged_0 from 27 {sv.namehint = "cfgs_3_a"} : (i64) -> i2
    %57 = comb.extract %cfgMerged_0 from 31 {sv.namehint = "cfgs_3_l"} : (i64) -> i1
    %58 = comb.extract %cfgMerged_0 from 35 {sv.namehint = "cfgs_4_a"} : (i64) -> i2
    %59 = comb.extract %cfgMerged_0 from 39 {sv.namehint = "cfgs_4_l"} : (i64) -> i1
    %60 = comb.extract %cfgMerged_0 from 43 {sv.namehint = "cfgs_5_a"} : (i64) -> i2
    %61 = comb.extract %cfgMerged_0 from 47 {sv.namehint = "cfgs_5_l"} : (i64) -> i1
    %62 = comb.extract %cfgMerged_0 from 51 {sv.namehint = "cfgs_6_a"} : (i64) -> i2
    %63 = comb.extract %cfgMerged_0 from 55 {sv.namehint = "cfgs_6_l"} : (i64) -> i1
    %64 = comb.extract %cfgMerged_0 from 59 {sv.namehint = "cfgs_7_a"} : (i64) -> i2
    %65 = comb.extract %cfgMerged_0 from 63 {sv.namehint = "cfgs_7_l"} : (i64) -> i1
    %66 = comb.extract %cfgMerged_1 from 3 {sv.namehint = "cfgs_8_a"} : (i64) -> i2
    %67 = comb.extract %cfgMerged_1 from 7 {sv.namehint = "cfgs_8_l"} : (i64) -> i1
    %68 = comb.extract %cfgMerged_1 from 11 {sv.namehint = "cfgs_9_a"} : (i64) -> i2
    %69 = comb.extract %cfgMerged_1 from 15 {sv.namehint = "cfgs_9_l"} : (i64) -> i1
    %70 = comb.extract %cfgMerged_1 from 19 {sv.namehint = "cfgs_10_a"} : (i64) -> i2
    %71 = comb.extract %cfgMerged_1 from 23 {sv.namehint = "cfgs_10_l"} : (i64) -> i1
    %72 = comb.extract %cfgMerged_1 from 27 {sv.namehint = "cfgs_11_a"} : (i64) -> i2
    %73 = comb.extract %cfgMerged_1 from 31 {sv.namehint = "cfgs_11_l"} : (i64) -> i1
    %74 = comb.extract %cfgMerged_1 from 35 {sv.namehint = "cfgs_12_a"} : (i64) -> i2
    %75 = comb.extract %cfgMerged_1 from 39 {sv.namehint = "cfgs_12_l"} : (i64) -> i1
    %76 = comb.extract %cfgMerged_1 from 43 {sv.namehint = "cfgs_13_a"} : (i64) -> i2
    %77 = comb.extract %cfgMerged_1 from 47 {sv.namehint = "cfgs_13_l"} : (i64) -> i1
    %78 = comb.extract %cfgMerged_1 from 51 {sv.namehint = "cfgs_14_a"} : (i64) -> i2
    %79 = comb.extract %cfgMerged_1 from 55 {sv.namehint = "cfgs_14_l"} : (i64) -> i1
    %80 = comb.extract %cfgMerged_1 from 59 {sv.namehint = "cfgs_15_a"} : (i64) -> i2
    %81 = comb.extract %cfgMerged_1 from 63 {sv.namehint = "cfgs_15_l"} : (i64) -> i1
    %addr_1_0 = seq.firreg %2034 clock %clock {sv.namehint = "pmp_0_addr"} : i34
    %addr_1_1 = seq.firreg %1096 clock %clock {sv.namehint = "pmp_1_addr"} : i34
    %addr_1_2 = seq.firreg %2111 clock %clock {sv.namehint = "pmp_2_addr"} : i34
    %addr_1_3 = seq.firreg %1942 clock %clock {sv.namehint = "pmp_3_addr"} : i34
    %addr_1_4 = seq.firreg %1516 clock %clock {sv.namehint = "pmp_4_addr"} : i34
    %addr_1_5 = seq.firreg %1361 clock %clock {sv.namehint = "pmp_5_addr"} : i34
    %addr_1_6 = seq.firreg %2367 clock %clock {sv.namehint = "pmp_6_addr"} : i34
    %addr_1_7 = seq.firreg %2068 clock %clock {sv.namehint = "pmp_7_addr"} : i34
    %addr_1_8 = seq.firreg %1462 clock %clock {sv.namehint = "pmp_8_addr"} : i34
    %addr_1_9 = seq.firreg %1871 clock %clock {sv.namehint = "pmp_9_addr"} : i34
    %addr_1_10 = seq.firreg %2055 clock %clock {sv.namehint = "pmp_10_addr"} : i34
    %addr_1_11 = seq.firreg %2392 clock %clock {sv.namehint = "pmp_11_addr"} : i34
    %addr_1_12 = seq.firreg %1415 clock %clock {sv.namehint = "pmp_12_addr"} : i34
    %addr_1_13 = seq.firreg %1450 clock %clock {sv.namehint = "pmp_13_addr"} : i34
    %addr_1_14 = seq.firreg %1919 clock %clock {sv.namehint = "pmp_14_addr"} : i34
    %addr_1_15 = seq.firreg %1988 clock %clock {sv.namehint = "pmp_15_addr"} : i34
    %cfgMerged_1_0 = seq.firreg %1853 clock %clock reset async %reset, %c1083972277437661184_i64 {sv.namehint = "_cfgs_WIRE_2_0"} : i64
    %cfgMerged_1_1 = seq.firreg %2358 clock %clock reset async %reset, %c9158923110660638731_i64 {sv.namehint = "_cfgs_WIRE_2_1"} : i64
    %82 = comb.extract %cfgMerged_1_0 from 7 {sv.namehint = "cfgs_1_0_l"} : (i64) -> i1
    %83 = comb.extract %cfgMerged_1_0 from 11 {sv.namehint = "cfgs_1_1_a"} : (i64) -> i2
    %84 = comb.extract %cfgMerged_1_0 from 15 {sv.namehint = "cfgs_1_1_l"} : (i64) -> i1
    %85 = comb.extract %cfgMerged_1_0 from 19 {sv.namehint = "cfgs_1_2_a"} : (i64) -> i2
    %86 = comb.extract %cfgMerged_1_0 from 23 {sv.namehint = "cfgs_1_2_l"} : (i64) -> i1
    %87 = comb.extract %cfgMerged_1_0 from 27 {sv.namehint = "cfgs_1_3_a"} : (i64) -> i2
    %88 = comb.extract %cfgMerged_1_0 from 31 {sv.namehint = "cfgs_1_3_l"} : (i64) -> i1
    %89 = comb.extract %cfgMerged_1_0 from 35 {sv.namehint = "cfgs_1_4_a"} : (i64) -> i2
    %90 = comb.extract %cfgMerged_1_0 from 39 {sv.namehint = "cfgs_1_4_l"} : (i64) -> i1
    %91 = comb.extract %cfgMerged_1_0 from 43 {sv.namehint = "cfgs_1_5_a"} : (i64) -> i2
    %92 = comb.extract %cfgMerged_1_0 from 47 {sv.namehint = "cfgs_1_5_l"} : (i64) -> i1
    %93 = comb.extract %cfgMerged_1_0 from 51 {sv.namehint = "cfgs_1_6_a"} : (i64) -> i2
    %94 = comb.extract %cfgMerged_1_0 from 55 {sv.namehint = "cfgs_1_6_l"} : (i64) -> i1
    %95 = comb.extract %cfgMerged_1_0 from 59 {sv.namehint = "cfgs_1_7_a"} : (i64) -> i2
    %96 = comb.extract %cfgMerged_1_0 from 63 {sv.namehint = "cfgs_1_7_l"} : (i64) -> i1
    %97 = comb.extract %cfgMerged_1_1 from 3 {sv.namehint = "cfgs_1_8_a"} : (i64) -> i2
    %98 = comb.extract %cfgMerged_1_1 from 7 {sv.namehint = "cfgs_1_8_l"} : (i64) -> i1
    %99 = comb.extract %cfgMerged_1_1 from 11 {sv.namehint = "cfgs_1_9_a"} : (i64) -> i2
    %100 = comb.extract %cfgMerged_1_1 from 15 {sv.namehint = "cfgs_1_9_l"} : (i64) -> i1
    %101 = comb.extract %cfgMerged_1_1 from 19 {sv.namehint = "cfgs_1_10_a"} : (i64) -> i2
    %102 = comb.extract %cfgMerged_1_1 from 23 {sv.namehint = "cfgs_1_10_l"} : (i64) -> i1
    %103 = comb.extract %cfgMerged_1_1 from 27 {sv.namehint = "cfgs_1_11_a"} : (i64) -> i2
    %104 = comb.extract %cfgMerged_1_1 from 31 {sv.namehint = "cfgs_1_11_l"} : (i64) -> i1
    %105 = comb.extract %cfgMerged_1_1 from 35 {sv.namehint = "cfgs_1_12_a"} : (i64) -> i2
    %106 = comb.extract %cfgMerged_1_1 from 39 {sv.namehint = "cfgs_1_12_l"} : (i64) -> i1
    %107 = comb.extract %cfgMerged_1_1 from 43 {sv.namehint = "cfgs_1_13_a"} : (i64) -> i2
    %108 = comb.extract %cfgMerged_1_1 from 47 {sv.namehint = "cfgs_1_13_l"} : (i64) -> i1
    %109 = comb.extract %cfgMerged_1_1 from 51 {sv.namehint = "cfgs_1_14_a"} : (i64) -> i2
    %110 = comb.extract %cfgMerged_1_1 from 55 {sv.namehint = "cfgs_1_14_l"} : (i64) -> i1
    %111 = comb.extract %cfgMerged_1_1 from 59 {sv.namehint = "cfgs_1_15_a"} : (i64) -> i2
    %112 = comb.extract %cfgMerged_1_1 from 63 {sv.namehint = "cfgs_1_15_l"} : (i64) -> i1
    %addr_2_0 = seq.firreg %1354 clock %clock reset async %reset, %c0_i34 {sv.namehint = "pma_0_addr"} : i34
    %addr_2_1 = seq.firreg %1974 clock %clock reset async %reset, %c0_i34 {sv.namehint = "pma_1_addr"} : i34
    %addr_2_2 = seq.firreg %2131 clock %clock reset async %reset, %c67108864_i34 {sv.namehint = "pma_2_addr"} : i34
    %addr_2_3 = seq.firreg %1064 clock %clock reset async %reset, %c134217728_i34 {sv.namehint = "pma_3_addr"} : i34
    %addr_2_4 = seq.firreg %1883 clock %clock reset async %reset, %c201342976_i34 {sv.namehint = "pma_4_addr"} : i34
    %addr_2_5 = seq.firreg %1930 clock %clock reset async %reset, %c201408512_i34 {sv.namehint = "pma_5_addr"} : i34
    %addr_2_6 = seq.firreg %2095 clock %clock reset async %reset, %c234913792_i34 {sv.namehint = "pma_6_addr"} : i34
    %addr_2_7 = seq.firreg %1084 clock %clock reset async %reset, %c234914816_i34 {sv.namehint = "pma_7_addr"} : i34
    %addr_2_8 = seq.firreg %1443 clock %clock reset async %reset, %c234915840_i34 {sv.namehint = "pma_8_addr"} : i34
    %addr_2_9 = seq.firreg %1890 clock %clock reset async %reset, %c239075328_i34 {sv.namehint = "pma_9_addr"} : i34
    %addr_2_10 = seq.firreg %1424 clock %clock reset async %reset, %c239077376_i34 {sv.namehint = "pma_10_addr"} : i34
    %addr_2_11 = seq.firreg %2140 clock %clock reset async %reset, %c243269632_i34 {sv.namehint = "pma_11_addr"} : i34
    %addr_2_12 = seq.firreg %2120 clock %clock reset async %reset, %c243270656_i34 {sv.namehint = "pma_12_addr"} : i34
    %addr_2_13 = seq.firreg %2025 clock %clock reset async %reset, %c251658240_i34 {sv.namehint = "pma_13_addr"} : i34
    %addr_2_14 = seq.firreg %1650 clock %clock reset async %reset, %c268435455_i34 {sv.namehint = "pma_14_addr"} : i34
    %addr_2_15 = seq.firreg %1387 clock %clock reset async %reset, %c8589934591_i34 {sv.namehint = "pma_15_addr"} : i34
    %stvec = seq.firreg %1380 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_stvec"} : i64
    %113 = comb.extract %mideleg from 1 : (i64) -> i9
    %114 = comb.and %113, %c-239_i9 : i9
    %115 = comb.concat %114, %false : i9, i1
    %satp = seq.firreg %1077 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_satp"} : i64
    %sepc = seq.firreg %3228 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_sepc"} : i64
    %scause = seq.firreg %3103 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_scause"} : i64
    %stval = seq.firreg %3125 clock %clock {sv.namehint = "difftest_sink_1_stval"} : i64
    %sscratch = seq.firreg %1341 clock %clock reset async %reset, %c0_i64 {sv.namehint = "difftest_sink_1_sscratch"} : i64
    %scounteren = seq.firreg %2371 clock %clock reset async %reset, %c0_i64 : i64
    %sbpctl = seq.firreg %2041 clock %clock reset async %reset, %c127_i64 : i64
    %116 = comb.extract %sbpctl from 0 {sv.namehint = "_csrio_customCtrl_bp_ctrl_ubtb_enable_T"} : (i64) -> i1
    %117 = comb.extract %sbpctl from 1 {sv.namehint = "_csrio_customCtrl_bp_ctrl_btb_enable_T"} : (i64) -> i1
    %118 = comb.extract %sbpctl from 3 {sv.namehint = "_csrio_customCtrl_bp_ctrl_tage_enable_T"} : (i64) -> i1
    %119 = comb.extract %sbpctl from 4 {sv.namehint = "_csrio_customCtrl_bp_ctrl_sc_enable_T"} : (i64) -> i1
    %120 = comb.extract %sbpctl from 5 {sv.namehint = "_csrio_customCtrl_bp_ctrl_ras_enable_T"} : (i64) -> i1
    %spfctl = seq.firreg %2385 clock %clock reset async %reset, %c97079_i64 : i64
    %121 = comb.extract %spfctl from 17 {sv.namehint = "_csrio_customCtrl_l2_pf_store_only_T"} : (i64) -> i1
    %sfetchctl = seq.firreg %1485 clock %clock reset async %reset, %c0_i64 : i64
    %122 = comb.extract %sfetchctl from 0 {sv.namehint = "_csrio_customCtrl_icache_parity_enable_T"} : (i64) -> i1
    %sdsid = seq.firreg %1436 clock %clock reset async %reset, %c0_i64 : i64
    %slvpredctl = seq.firreg %1983 clock %clock reset async %reset, %c96_i64 : i64
    %123 = comb.extract %slvpredctl from 4 {sv.namehint = "_csrio_customCtrl_lvpred_timeout_T"} : (i64) -> i5
    %smblockctl = seq.firreg %1339 clock %clock reset async %reset, %c115_i64 : i64
    %124 = comb.extract %smblockctl from 4 {sv.namehint = "_csrio_customCtrl_ldld_vio_check_enable_T"} : (i64) -> i1
    %125 = comb.extract %smblockctl from 6 {sv.namehint = "_csrio_customCtrl_cache_error_enable_T"} : (i64) -> i1
    %126 = comb.extract %smblockctl from 7 {sv.namehint = "_csrio_customCtrl_uncache_write_outstanding_enable_T"} : (i64) -> i1
    %srnctl = seq.firreg %2102 clock %clock reset async %reset, %c7_i64 : i64
    %127 = comb.extract %srnctl from 0 {sv.namehint = "_csrio_customCtrl_fusion_enable_T"} : (i64) -> i1
    %128 = comb.extract %srnctl from 1 {sv.namehint = "_csrio_customCtrl_svinval_enable_T"} : (i64) -> i1
    %129 = comb.extract %srnctl from 2 {sv.namehint = "_csrio_customCtrl_wfi_enable_T"} : (i64) -> i1
    %130 = comb.extract %satp from 44 {sv.namehint = "sa_asid"} : (i64) -> i16
    %131 = comb.extract %satp from 60 {sv.namehint = "sa_mode"} : (i64) -> i4
    %132 = comb.extract %satp from 0 {sv.namehint = "_tlbBundle_satp_ppn_T"} : (i64) -> i36
    %133 = comb.concat %c0_i8, %132 {sv.namehint = "tlbBundle_satp_ppn"} : i8, i36
    %tlbBundle_satp_changed_REG = seq.firreg %130 clock %clock : i16
    %134 = comb.icmp bin ne %130, %tlbBundle_satp_changed_REG {sv.namehint = "tlbBundle_satp_changed"} : i16
    %fcsr = seq.firreg %2648 clock %clock reset async %reset, %c0_i64 {sv.namehint = "_csrio_fpu_frm_WIRE_1"} : i64
    %priviledgeMode = seq.firreg %3143 clock %clock reset async %reset, %c-1_i2 {sv.namehint = "tlbBundle_priv_imode"} : i2
    %135 = comb.concat %c0_i2, %priviledgeMode : i2, i2
    %136 = comb.shl bin %c1_i4, %135 {sv.namehint = "priviledgeModeOH"} : i4
    %perfEventscounten_0 = seq.firreg %139 clock %clock reset async %reset, %false : i1
    %perfEventscounten_1 = seq.firreg %142 clock %clock reset async %reset, %false : i1
    %perfEventscounten_2 = seq.firreg %145 clock %clock reset async %reset, %false : i1
    %perfEventscounten_3 = seq.firreg %148 clock %clock reset async %reset, %false : i1
    %perfEventscounten_4 = seq.firreg %151 clock %clock reset async %reset, %false : i1
    %perfEventscounten_5 = seq.firreg %154 clock %clock reset async %reset, %false : i1
    %perfEventscounten_6 = seq.firreg %157 clock %clock reset async %reset, %false : i1
    %perfEventscounten_7 = seq.firreg %160 clock %clock reset async %reset, %false : i1
    %perfEventscounten_8 = seq.firreg %163 clock %clock reset async %reset, %false : i1
    %perfEventscounten_9 = seq.firreg %166 clock %clock reset async %reset, %false : i1
    %perfEventscounten_10 = seq.firreg %169 clock %clock reset async %reset, %false : i1
    %perfEventscounten_11 = seq.firreg %172 clock %clock reset async %reset, %false : i1
    %perfEventscounten_12 = seq.firreg %175 clock %clock reset async %reset, %false : i1
    %perfEventscounten_13 = seq.firreg %178 clock %clock reset async %reset, %false : i1
    %perfEventscounten_14 = seq.firreg %181 clock %clock reset async %reset, %false : i1
    %perfEventscounten_15 = seq.firreg %184 clock %clock reset async %reset, %false : i1
    %perfEventscounten_16 = seq.firreg %187 clock %clock reset async %reset, %false : i1
    %perfEventscounten_17 = seq.firreg %190 clock %clock reset async %reset, %false : i1
    %perfEventscounten_18 = seq.firreg %193 clock %clock reset async %reset, %false : i1
    %perfEventscounten_19 = seq.firreg %196 clock %clock reset async %reset, %false : i1
    %perfEventscounten_20 = seq.firreg %199 clock %clock reset async %reset, %false : i1
    %perfEventscounten_21 = seq.firreg %202 clock %clock reset async %reset, %false : i1
    %perfEventscounten_22 = seq.firreg %205 clock %clock reset async %reset, %false : i1
    %perfEventscounten_23 = seq.firreg %208 clock %clock reset async %reset, %false : i1
    %perfEventscounten_24 = seq.firreg %211 clock %clock reset async %reset, %false : i1
    %perfEventscounten_25 = seq.firreg %214 clock %clock reset async %reset, %false : i1
    %perfEventscounten_26 = seq.firreg %217 clock %clock reset async %reset, %false : i1
    %perfEventscounten_27 = seq.firreg %220 clock %clock reset async %reset, %false : i1
    %perfEventscounten_28 = seq.firreg %223 clock %clock reset async %reset, %false : i1
    %perfCnts_0 = seq.firreg %1345 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_1 = seq.firreg %1507 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_2 = seq.firreg %2057 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_3 = seq.firreg %1052 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_4 = seq.firreg %2113 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_5 = seq.firreg %1955 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_6 = seq.firreg %1343 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_7 = seq.firreg %1505 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_8 = seq.firreg %1923 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_9 = seq.firreg %2083 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_10 = seq.firreg %1382 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_11 = seq.firreg %1637 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_12 = seq.firreg %2061 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_13 = seq.firreg %2611 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_14 = seq.firreg %1408 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_15 = seq.firreg %2615 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_16 = seq.firreg %2018 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_17 = seq.firreg %1641 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_18 = seq.firreg %1066 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_19 = seq.firreg %2075 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_20 = seq.firreg %1951 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_21 = seq.firreg %1509 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_22 = seq.firreg %1617 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_23 = seq.firreg %1976 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_24 = seq.firreg %2077 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_25 = seq.firreg %1332 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_26 = seq.firreg %1643 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_27 = seq.firreg %2043 clock %clock reset async %reset, %c0_i64 : i64
    %perfCnts_28 = seq.firreg %2597 clock %clock reset async %reset, %c0_i64 : i64
    %perfEvents_0 = seq.firreg %2609 clock %clock reset async %reset, %c0_i64 : i64
    %perfEvents_1 = seq.firreg %1935 clock %clock reset async %reset, %c0_i64 : i64
    %perfEvents_2 = seq.firreg %1864 clock %clock reset async %reset, %c0_i64 : i64
    %perfEvents_3 = seq.firreg %1401 clock %clock reset async %reset, %c0_i64 : i64
    %perfEvents_4 = seq.firreg %2378 clock %clock reset async %reset, %c0_i64 : i64
    %perfEvents_5 = seq.firreg %2073 clock %clock reset async %reset, %c0_i64 : i64
    %perfEvents_6 = seq.firreg %1057 clock %clock reset async %reset, %c0_i64 : i64
    %perfEvents_7 = seq.firreg %1434 clock %clock reset async %reset, %c0_i64 : i64
    %perfEvents_8 = seq.firreg %1960 clock %clock reset async %reset, %c275146604800_i64 : i64
    %perfEvents_9 = seq.firreg %2039 clock %clock reset async %reset, %c275146604800_i64 : i64
    %perfEvents_10 = seq.firreg %2100 clock %clock reset async %reset, %c275146604800_i64 : i64
    %perfEvents_11 = seq.firreg %1089 clock %clock reset async %reset, %c275146604800_i64 : i64
    %perfEvents_12 = seq.firreg %1483 clock %clock reset async %reset, %c275146604800_i64 : i64
    %perfEvents_13 = seq.firreg %1965 clock %clock reset async %reset, %c275146604800_i64 : i64
    %perfEvents_14 = seq.firreg %1366 clock %clock reset async %reset, %c275146604800_i64 : i64
    %perfEvents_15 = seq.firreg %2155 clock %clock reset async %reset, %c275146604800_i64 : i64
    %perfEvents_16 = seq.firreg %1902 clock %clock reset async %reset, %c550293209600_i64 : i64
    %perfEvents_17 = seq.firreg %1476 clock %clock reset async %reset, %c550293209600_i64 : i64
    %perfEvents_18 = seq.firreg %1406 clock %clock reset async %reset, %c550293209600_i64 : i64
    %perfEvents_19 = seq.firreg %2602 clock %clock reset async %reset, %c550293209600_i64 : i64
    %perfEvents_20 = seq.firreg %2048 clock %clock reset async %reset, %c550293209600_i64 : i64
    %perfEvents_21 = seq.firreg %1895 clock %clock reset async %reset, %c550293209600_i64 : i64
    %perfEvents_22 = seq.firreg %1455 clock %clock reset async %reset, %c550293209600_i64 : i64
    %perfEvents_23 = seq.firreg %1912 clock %clock reset async %reset, %c550293209600_i64 : i64
    %perfEvents_24 = seq.firreg %2016 clock %clock reset async %reset, %c825439814400_i64 : i64
    %perfEvents_25 = seq.firreg %2383 clock %clock reset async %reset, %c825439814400_i64 : i64
    %perfEvents_26 = seq.firreg %1337 clock %clock reset async %reset, %c825439814400_i64 : i64
    %perfEvents_27 = seq.firreg %1503 clock %clock reset async %reset, %c825439814400_i64 : i64
    %perfEvents_28 = seq.firreg %1947 clock %clock reset async %reset, %c825439814400_i64 : i64
    %137 = comb.extract %perfEvents_0 from 60 {sv.namehint = "_perfEventscounten_0_T"} : (i64) -> i4
    %138 = comb.and bin %137, %136 {sv.namehint = "_perfEventscounten_0_T_1"} : i4
    %139 = comb.icmp bin ne %138, %c0_i4 {sv.namehint = "_perfEventscounten_0_T_2"} : i4
    %140 = comb.extract %perfEvents_1 from 60 {sv.namehint = "_perfEventscounten_1_T"} : (i64) -> i4
    %141 = comb.and bin %140, %136 {sv.namehint = "_perfEventscounten_1_T_1"} : i4
    %142 = comb.icmp bin ne %141, %c0_i4 {sv.namehint = "_perfEventscounten_1_T_2"} : i4
    %143 = comb.extract %perfEvents_2 from 60 {sv.namehint = "_perfEventscounten_2_T"} : (i64) -> i4
    %144 = comb.and bin %143, %136 {sv.namehint = "_perfEventscounten_2_T_1"} : i4
    %145 = comb.icmp bin ne %144, %c0_i4 {sv.namehint = "_perfEventscounten_2_T_2"} : i4
    %146 = comb.extract %perfEvents_3 from 60 {sv.namehint = "_perfEventscounten_3_T"} : (i64) -> i4
    %147 = comb.and bin %146, %136 {sv.namehint = "_perfEventscounten_3_T_1"} : i4
    %148 = comb.icmp bin ne %147, %c0_i4 {sv.namehint = "_perfEventscounten_3_T_2"} : i4
    %149 = comb.extract %perfEvents_4 from 60 {sv.namehint = "_perfEventscounten_4_T"} : (i64) -> i4
    %150 = comb.and bin %149, %136 {sv.namehint = "_perfEventscounten_4_T_1"} : i4
    %151 = comb.icmp bin ne %150, %c0_i4 {sv.namehint = "_perfEventscounten_4_T_2"} : i4
    %152 = comb.extract %perfEvents_5 from 60 {sv.namehint = "_perfEventscounten_5_T"} : (i64) -> i4
    %153 = comb.and bin %152, %136 {sv.namehint = "_perfEventscounten_5_T_1"} : i4
    %154 = comb.icmp bin ne %153, %c0_i4 {sv.namehint = "_perfEventscounten_5_T_2"} : i4
    %155 = comb.extract %perfEvents_6 from 60 {sv.namehint = "_perfEventscounten_6_T"} : (i64) -> i4
    %156 = comb.and bin %155, %136 {sv.namehint = "_perfEventscounten_6_T_1"} : i4
    %157 = comb.icmp bin ne %156, %c0_i4 {sv.namehint = "_perfEventscounten_6_T_2"} : i4
    %158 = comb.extract %perfEvents_7 from 60 {sv.namehint = "_perfEventscounten_7_T"} : (i64) -> i4
    %159 = comb.and bin %158, %136 {sv.namehint = "_perfEventscounten_7_T_1"} : i4
    %160 = comb.icmp bin ne %159, %c0_i4 {sv.namehint = "_perfEventscounten_7_T_2"} : i4
    %161 = comb.extract %perfEvents_8 from 60 {sv.namehint = "_perfEventscounten_8_T"} : (i64) -> i4
    %162 = comb.and bin %161, %136 {sv.namehint = "_perfEventscounten_8_T_1"} : i4
    %163 = comb.icmp bin ne %162, %c0_i4 {sv.namehint = "_perfEventscounten_8_T_2"} : i4
    %164 = comb.extract %perfEvents_9 from 60 {sv.namehint = "_perfEventscounten_9_T"} : (i64) -> i4
    %165 = comb.and bin %164, %136 {sv.namehint = "_perfEventscounten_9_T_1"} : i4
    %166 = comb.icmp bin ne %165, %c0_i4 {sv.namehint = "_perfEventscounten_9_T_2"} : i4
    %167 = comb.extract %perfEvents_10 from 60 {sv.namehint = "_perfEventscounten_10_T"} : (i64) -> i4
    %168 = comb.and bin %167, %136 {sv.namehint = "_perfEventscounten_10_T_1"} : i4
    %169 = comb.icmp bin ne %168, %c0_i4 {sv.namehint = "_perfEventscounten_10_T_2"} : i4
    %170 = comb.extract %perfEvents_11 from 60 {sv.namehint = "_perfEventscounten_11_T"} : (i64) -> i4
    %171 = comb.and bin %170, %136 {sv.namehint = "_perfEventscounten_11_T_1"} : i4
    %172 = comb.icmp bin ne %171, %c0_i4 {sv.namehint = "_perfEventscounten_11_T_2"} : i4
    %173 = comb.extract %perfEvents_12 from 60 {sv.namehint = "_perfEventscounten_12_T"} : (i64) -> i4
    %174 = comb.and bin %173, %136 {sv.namehint = "_perfEventscounten_12_T_1"} : i4
    %175 = comb.icmp bin ne %174, %c0_i4 {sv.namehint = "_perfEventscounten_12_T_2"} : i4
    %176 = comb.extract %perfEvents_13 from 60 {sv.namehint = "_perfEventscounten_13_T"} : (i64) -> i4
    %177 = comb.and bin %176, %136 {sv.namehint = "_perfEventscounten_13_T_1"} : i4
    %178 = comb.icmp bin ne %177, %c0_i4 {sv.namehint = "_perfEventscounten_13_T_2"} : i4
    %179 = comb.extract %perfEvents_14 from 60 {sv.namehint = "_perfEventscounten_14_T"} : (i64) -> i4
    %180 = comb.and bin %179, %136 {sv.namehint = "_perfEventscounten_14_T_1"} : i4
    %181 = comb.icmp bin ne %180, %c0_i4 {sv.namehint = "_perfEventscounten_14_T_2"} : i4
    %182 = comb.extract %perfEvents_15 from 60 {sv.namehint = "_perfEventscounten_15_T"} : (i64) -> i4
    %183 = comb.and bin %182, %136 {sv.namehint = "_perfEventscounten_15_T_1"} : i4
    %184 = comb.icmp bin ne %183, %c0_i4 {sv.namehint = "_perfEventscounten_15_T_2"} : i4
    %185 = comb.extract %perfEvents_16 from 60 {sv.namehint = "_perfEventscounten_16_T"} : (i64) -> i4
    %186 = comb.and bin %185, %136 {sv.namehint = "_perfEventscounten_16_T_1"} : i4
    %187 = comb.icmp bin ne %186, %c0_i4 {sv.namehint = "_perfEventscounten_16_T_2"} : i4
    %188 = comb.extract %perfEvents_17 from 60 {sv.namehint = "_perfEventscounten_17_T"} : (i64) -> i4
    %189 = comb.and bin %188, %136 {sv.namehint = "_perfEventscounten_17_T_1"} : i4
    %190 = comb.icmp bin ne %189, %c0_i4 {sv.namehint = "_perfEventscounten_17_T_2"} : i4
    %191 = comb.extract %perfEvents_18 from 60 {sv.namehint = "_perfEventscounten_18_T"} : (i64) -> i4
    %192 = comb.and bin %191, %136 {sv.namehint = "_perfEventscounten_18_T_1"} : i4
    %193 = comb.icmp bin ne %192, %c0_i4 {sv.namehint = "_perfEventscounten_18_T_2"} : i4
    %194 = comb.extract %perfEvents_19 from 60 {sv.namehint = "_perfEventscounten_19_T"} : (i64) -> i4
    %195 = comb.and bin %194, %136 {sv.namehint = "_perfEventscounten_19_T_1"} : i4
    %196 = comb.icmp bin ne %195, %c0_i4 {sv.namehint = "_perfEventscounten_19_T_2"} : i4
    %197 = comb.extract %perfEvents_20 from 60 {sv.namehint = "_perfEventscounten_20_T"} : (i64) -> i4
    %198 = comb.and bin %197, %136 {sv.namehint = "_perfEventscounten_20_T_1"} : i4
    %199 = comb.icmp bin ne %198, %c0_i4 {sv.namehint = "_perfEventscounten_20_T_2"} : i4
    %200 = comb.extract %perfEvents_21 from 60 {sv.namehint = "_perfEventscounten_21_T"} : (i64) -> i4
    %201 = comb.and bin %200, %136 {sv.namehint = "_perfEventscounten_21_T_1"} : i4
    %202 = comb.icmp bin ne %201, %c0_i4 {sv.namehint = "_perfEventscounten_21_T_2"} : i4
    %203 = comb.extract %perfEvents_22 from 60 {sv.namehint = "_perfEventscounten_22_T"} : (i64) -> i4
    %204 = comb.and bin %203, %136 {sv.namehint = "_perfEventscounten_22_T_1"} : i4
    %205 = comb.icmp bin ne %204, %c0_i4 {sv.namehint = "_perfEventscounten_22_T_2"} : i4
    %206 = comb.extract %perfEvents_23 from 60 {sv.namehint = "_perfEventscounten_23_T"} : (i64) -> i4
    %207 = comb.and bin %206, %136 {sv.namehint = "_perfEventscounten_23_T_1"} : i4
    %208 = comb.icmp bin ne %207, %c0_i4 {sv.namehint = "_perfEventscounten_23_T_2"} : i4
    %209 = comb.extract %perfEvents_24 from 60 {sv.namehint = "_perfEventscounten_24_T"} : (i64) -> i4
    %210 = comb.and bin %209, %136 {sv.namehint = "_perfEventscounten_24_T_1"} : i4
    %211 = comb.icmp bin ne %210, %c0_i4 {sv.namehint = "_perfEventscounten_24_T_2"} : i4
    %212 = comb.extract %perfEvents_25 from 60 {sv.namehint = "_perfEventscounten_25_T"} : (i64) -> i4
    %213 = comb.and bin %212, %136 {sv.namehint = "_perfEventscounten_25_T_1"} : i4
    %214 = comb.icmp bin ne %213, %c0_i4 {sv.namehint = "_perfEventscounten_25_T_2"} : i4
    %215 = comb.extract %perfEvents_26 from 60 {sv.namehint = "_perfEventscounten_26_T"} : (i64) -> i4
    %216 = comb.and bin %215, %136 {sv.namehint = "_perfEventscounten_26_T_1"} : i4
    %217 = comb.icmp bin ne %216, %c0_i4 {sv.namehint = "_perfEventscounten_26_T_2"} : i4
    %218 = comb.extract %perfEvents_27 from 60 {sv.namehint = "_perfEventscounten_27_T"} : (i64) -> i4
    %219 = comb.and bin %218, %136 {sv.namehint = "_perfEventscounten_27_T_1"} : i4
    %220 = comb.icmp bin ne %219, %c0_i4 {sv.namehint = "_perfEventscounten_27_T_2"} : i4
    %221 = comb.extract %perfEvents_28 from 60 {sv.namehint = "_perfEventscounten_28_T"} : (i64) -> i4
    %222 = comb.and bin %221, %136 {sv.namehint = "_perfEventscounten_28_T_1"} : i4
    %223 = comb.icmp bin ne %222, %c0_i4 {sv.namehint = "_perfEventscounten_28_T_2"} : i4
    %hpm_hc.io_perf_0_value, %hpm_hc.io_perf_1_value, %hpm_hc.io_perf_2_value, %hpm_hc.io_perf_3_value, %hpm_hc.io_perf_4_value = hw.instance "hpm_hc" @HPerfMonitor_2(clock: %clock: i1, io_hpm_event_0: %perfEvents_24: i64, io_hpm_event_1: %perfEvents_25: i64, io_hpm_event_2: %perfEvents_26: i64, io_hpm_event_3: %perfEvents_27: i64, io_hpm_event_4: %perfEvents_28: i64, io_events_sets_0_value: %csrio_perf_perfEventsHc_0_value: i6, io_events_sets_1_value: %csrio_perf_perfEventsHc_1_value: i6, io_events_sets_2_value: %csrio_perf_perfEventsHc_2_value: i6, io_events_sets_3_value: %csrio_perf_perfEventsHc_3_value: i6, io_events_sets_4_value: %csrio_perf_perfEventsHc_4_value: i6, io_events_sets_5_value: %csrio_perf_perfEventsHc_5_value: i6, io_events_sets_6_value: %csrio_perf_perfEventsHc_6_value: i6, io_events_sets_7_value: %csrio_perf_perfEventsHc_7_value: i6, io_events_sets_8_value: %csrio_perf_perfEventsHc_8_value: i6, io_events_sets_9_value: %csrio_perf_perfEventsHc_9_value: i6, io_events_sets_10_value: %csrio_perf_perfEventsHc_10_value: i6, io_events_sets_11_value: %csrio_perf_perfEventsHc_11_value: i6, io_events_sets_12_value: %csrio_perf_perfEventsHc_12_value: i6, io_events_sets_13_value: %csrio_perf_perfEventsHc_13_value: i6, io_events_sets_14_value: %csrio_perf_perfEventsHc_14_value: i6, io_events_sets_15_value: %csrio_perf_perfEventsHc_15_value: i6, io_events_sets_16_value: %csrio_perf_perfEventsHc_16_value: i6, io_events_sets_17_value: %csrio_perf_perfEventsHc_17_value: i6, io_events_sets_18_value: %csrio_perf_perfEventsHc_18_value: i6, io_events_sets_19_value: %csrio_perf_perfEventsHc_19_value: i6, io_events_sets_20_value: %csrio_perf_perfEventsHc_20_value: i6, io_events_sets_21_value: %csrio_perf_perfEventsHc_21_value: i6, io_events_sets_22_value: %csrio_perf_perfEventsHc_22_value: i6, io_events_sets_23_value: %csrio_perf_perfEventsHc_23_value: i6, io_events_sets_24_value: %csrio_perf_perfEventsHc_24_value: i6, io_events_sets_25_value: %csrio_perf_perfEventsHc_25_value: i6, io_events_sets_26_value: %csrio_perf_perfEventsHc_26_value: i6, io_events_sets_27_value: %csrio_perf_perfEventsHc_27_value: i6, io_events_sets_28_value: %csrio_perf_perfEventsHc_28_value: i6, io_events_sets_29_value: %csrio_perf_perfEventsHc_29_value: i6, io_events_sets_30_value: %csrio_perf_perfEventsHc_30_value: i6, io_events_sets_31_value: %csrio_perf_perfEventsHc_31_value: i6, io_events_sets_32_value: %csrio_perf_perfEventsHc_32_value: i6, io_events_sets_33_value: %csrio_perf_perfEventsHc_33_value: i6, io_events_sets_34_value: %csrio_perf_perfEventsHc_34_value: i6, io_events_sets_35_value: %csrio_perf_perfEventsHc_35_value: i6, io_events_sets_36_value: %csrio_perf_perfEventsHc_36_value: i6, io_events_sets_37_value: %csrio_perf_perfEventsHc_37_value: i6, io_events_sets_38_value: %csrio_perf_perfEventsHc_38_value: i6, io_events_sets_39_value: %csrio_perf_perfEventsHc_39_value: i6, io_events_sets_40_value: %csrio_perf_perfEventsHc_40_value: i6, io_events_sets_41_value: %csrio_perf_perfEventsHc_41_value: i6, io_events_sets_42_value: %csrio_perf_perfEventsHc_42_value: i6, io_events_sets_43_value: %csrio_perf_perfEventsHc_43_value: i6, io_events_sets_44_value: %csrio_perf_perfEventsHc_44_value: i6, io_events_sets_45_value: %csrio_perf_perfEventsHc_45_value: i6, io_events_sets_46_value: %csrio_perf_perfEventsHc_46_value: i6, io_events_sets_47_value: %csrio_perf_perfEventsHc_47_value: i6, io_events_sets_48_value: %csrio_perf_perfEventsHc_48_value: i6, io_events_sets_49_value: %csrio_perf_perfEventsHc_49_value: i6) -> (io_perf_0_value: i6, io_perf_1_value: i6, io_perf_2_value: i6, io_perf_3_value: i6, io_perf_4_value: i6)
    %mcountinhibit = seq.firreg %2133 clock %clock reset async %reset, %c0_i64 : i64
    %mcycle = seq.firreg %2027 clock %clock reset async %reset, %c0_i64 : i64
    %224 = comb.add %mcycle, %c1_i64 {sv.namehint = "_mcycle_T_1"} : i64
    %minstret = seq.firreg %2081 clock %clock reset async %reset, %c0_i64 : i64
    %minstret_REG = seq.firreg %csrio_perf_retiredInstr clock %clock : i3
    %225 = comb.concat %c0_i61, %minstret_REG : i61, i3
    %226 = comb.add %minstret, %225 {sv.namehint = "_minstret_T_1"} : i64
    %227 = comb.extract %mcountinhibit from 3 {sv.namehint = "_perfCnts_0_T"} : (i64) -> i1
    %228 = comb.xor bin %perfEventscounten_0, %true {sv.namehint = "_perfCnts_0_T_1"} : i1
    %229 = comb.or bin %227, %228 {sv.namehint = "_perfCnts_0_T_2"} : i1
    %230 = comb.concat %c0_i58, %csrio_perf_perfEventsFrontend_0_value : i58, i6
    %231 = comb.add %perfCnts_0, %230 {sv.namehint = "_perfCnts_0_T_4"} : i64
    %232 = comb.mux bin %229, %perfCnts_0, %231 {sv.namehint = "_perfCnts_0_T_5"} : i64
    %233 = comb.extract %mcountinhibit from 4 {sv.namehint = "_perfCnts_1_T"} : (i64) -> i1
    %234 = comb.xor bin %perfEventscounten_1, %true {sv.namehint = "_perfCnts_1_T_1"} : i1
    %235 = comb.or bin %233, %234 {sv.namehint = "_perfCnts_1_T_2"} : i1
    %236 = comb.concat %c0_i58, %csrio_perf_perfEventsFrontend_1_value : i58, i6
    %237 = comb.add %perfCnts_1, %236 {sv.namehint = "_perfCnts_1_T_4"} : i64
    %238 = comb.mux bin %235, %perfCnts_1, %237 {sv.namehint = "_perfCnts_1_T_5"} : i64
    %239 = comb.extract %mcountinhibit from 5 {sv.namehint = "_perfCnts_2_T"} : (i64) -> i1
    %240 = comb.xor bin %perfEventscounten_2, %true {sv.namehint = "_perfCnts_2_T_1"} : i1
    %241 = comb.or bin %239, %240 {sv.namehint = "_perfCnts_2_T_2"} : i1
    %242 = comb.concat %c0_i58, %csrio_perf_perfEventsFrontend_2_value : i58, i6
    %243 = comb.add %perfCnts_2, %242 {sv.namehint = "_perfCnts_2_T_4"} : i64
    %244 = comb.mux bin %241, %perfCnts_2, %243 {sv.namehint = "_perfCnts_2_T_5"} : i64
    %245 = comb.extract %mcountinhibit from 6 {sv.namehint = "_perfCnts_3_T"} : (i64) -> i1
    %246 = comb.xor bin %perfEventscounten_3, %true {sv.namehint = "_perfCnts_3_T_1"} : i1
    %247 = comb.or bin %245, %246 {sv.namehint = "_perfCnts_3_T_2"} : i1
    %248 = comb.concat %c0_i58, %csrio_perf_perfEventsFrontend_3_value : i58, i6
    %249 = comb.add %perfCnts_3, %248 {sv.namehint = "_perfCnts_3_T_4"} : i64
    %250 = comb.mux bin %247, %perfCnts_3, %249 {sv.namehint = "_perfCnts_3_T_5"} : i64
    %251 = comb.extract %mcountinhibit from 7 {sv.namehint = "_perfCnts_4_T"} : (i64) -> i1
    %252 = comb.xor bin %perfEventscounten_4, %true {sv.namehint = "_perfCnts_4_T_1"} : i1
    %253 = comb.or bin %251, %252 {sv.namehint = "_perfCnts_4_T_2"} : i1
    %254 = comb.concat %c0_i58, %csrio_perf_perfEventsFrontend_4_value : i58, i6
    %255 = comb.add %perfCnts_4, %254 {sv.namehint = "_perfCnts_4_T_4"} : i64
    %256 = comb.mux bin %253, %perfCnts_4, %255 {sv.namehint = "_perfCnts_4_T_5"} : i64
    %257 = comb.extract %mcountinhibit from 8 {sv.namehint = "_perfCnts_5_T"} : (i64) -> i1
    %258 = comb.xor bin %perfEventscounten_5, %true {sv.namehint = "_perfCnts_5_T_1"} : i1
    %259 = comb.or bin %257, %258 {sv.namehint = "_perfCnts_5_T_2"} : i1
    %260 = comb.concat %c0_i58, %csrio_perf_perfEventsFrontend_5_value : i58, i6
    %261 = comb.add %perfCnts_5, %260 {sv.namehint = "_perfCnts_5_T_4"} : i64
    %262 = comb.mux bin %259, %perfCnts_5, %261 {sv.namehint = "_perfCnts_5_T_5"} : i64
    %263 = comb.extract %mcountinhibit from 9 {sv.namehint = "_perfCnts_6_T"} : (i64) -> i1
    %264 = comb.xor bin %perfEventscounten_6, %true {sv.namehint = "_perfCnts_6_T_1"} : i1
    %265 = comb.or bin %263, %264 {sv.namehint = "_perfCnts_6_T_2"} : i1
    %266 = comb.concat %c0_i58, %csrio_perf_perfEventsFrontend_6_value : i58, i6
    %267 = comb.add %perfCnts_6, %266 {sv.namehint = "_perfCnts_6_T_4"} : i64
    %268 = comb.mux bin %265, %perfCnts_6, %267 {sv.namehint = "_perfCnts_6_T_5"} : i64
    %269 = comb.extract %mcountinhibit from 10 {sv.namehint = "_perfCnts_7_T"} : (i64) -> i1
    %270 = comb.xor bin %perfEventscounten_7, %true {sv.namehint = "_perfCnts_7_T_1"} : i1
    %271 = comb.or bin %269, %270 {sv.namehint = "_perfCnts_7_T_2"} : i1
    %272 = comb.concat %c0_i58, %csrio_perf_perfEventsFrontend_7_value : i58, i6
    %273 = comb.add %perfCnts_7, %272 {sv.namehint = "_perfCnts_7_T_4"} : i64
    %274 = comb.mux bin %271, %perfCnts_7, %273 {sv.namehint = "_perfCnts_7_T_5"} : i64
    %275 = comb.extract %mcountinhibit from 11 {sv.namehint = "_perfCnts_8_T"} : (i64) -> i1
    %276 = comb.xor bin %perfEventscounten_8, %true {sv.namehint = "_perfCnts_8_T_1"} : i1
    %277 = comb.or bin %275, %276 {sv.namehint = "_perfCnts_8_T_2"} : i1
    %278 = comb.concat %c0_i58, %csrio_perf_perfEventsCtrl_0_value : i58, i6
    %279 = comb.add %perfCnts_8, %278 {sv.namehint = "_perfCnts_8_T_4"} : i64
    %280 = comb.mux bin %277, %perfCnts_8, %279 {sv.namehint = "_perfCnts_8_T_5"} : i64
    %281 = comb.extract %mcountinhibit from 12 {sv.namehint = "_perfCnts_9_T"} : (i64) -> i1
    %282 = comb.xor bin %perfEventscounten_9, %true {sv.namehint = "_perfCnts_9_T_1"} : i1
    %283 = comb.or bin %281, %282 {sv.namehint = "_perfCnts_9_T_2"} : i1
    %284 = comb.concat %c0_i58, %csrio_perf_perfEventsCtrl_1_value : i58, i6
    %285 = comb.add %perfCnts_9, %284 {sv.namehint = "_perfCnts_9_T_4"} : i64
    %286 = comb.mux bin %283, %perfCnts_9, %285 {sv.namehint = "_perfCnts_9_T_5"} : i64
    %287 = comb.extract %mcountinhibit from 13 {sv.namehint = "_perfCnts_10_T"} : (i64) -> i1
    %288 = comb.xor bin %perfEventscounten_10, %true {sv.namehint = "_perfCnts_10_T_1"} : i1
    %289 = comb.or bin %287, %288 {sv.namehint = "_perfCnts_10_T_2"} : i1
    %290 = comb.concat %c0_i58, %csrio_perf_perfEventsCtrl_2_value : i58, i6
    %291 = comb.add %perfCnts_10, %290 {sv.namehint = "_perfCnts_10_T_4"} : i64
    %292 = comb.mux bin %289, %perfCnts_10, %291 {sv.namehint = "_perfCnts_10_T_5"} : i64
    %293 = comb.extract %mcountinhibit from 14 {sv.namehint = "_perfCnts_11_T"} : (i64) -> i1
    %294 = comb.xor bin %perfEventscounten_11, %true {sv.namehint = "_perfCnts_11_T_1"} : i1
    %295 = comb.or bin %293, %294 {sv.namehint = "_perfCnts_11_T_2"} : i1
    %296 = comb.concat %c0_i58, %csrio_perf_perfEventsCtrl_3_value : i58, i6
    %297 = comb.add %perfCnts_11, %296 {sv.namehint = "_perfCnts_11_T_4"} : i64
    %298 = comb.mux bin %295, %perfCnts_11, %297 {sv.namehint = "_perfCnts_11_T_5"} : i64
    %299 = comb.extract %mcountinhibit from 15 {sv.namehint = "_perfCnts_12_T"} : (i64) -> i1
    %300 = comb.xor bin %perfEventscounten_12, %true {sv.namehint = "_perfCnts_12_T_1"} : i1
    %301 = comb.or bin %299, %300 {sv.namehint = "_perfCnts_12_T_2"} : i1
    %302 = comb.concat %c0_i58, %csrio_perf_perfEventsCtrl_4_value : i58, i6
    %303 = comb.add %perfCnts_12, %302 {sv.namehint = "_perfCnts_12_T_4"} : i64
    %304 = comb.mux bin %301, %perfCnts_12, %303 {sv.namehint = "_perfCnts_12_T_5"} : i64
    %305 = comb.extract %mcountinhibit from 16 {sv.namehint = "_perfCnts_13_T"} : (i64) -> i1
    %306 = comb.xor bin %perfEventscounten_13, %true {sv.namehint = "_perfCnts_13_T_1"} : i1
    %307 = comb.or bin %305, %306 {sv.namehint = "_perfCnts_13_T_2"} : i1
    %308 = comb.concat %c0_i58, %csrio_perf_perfEventsCtrl_5_value : i58, i6
    %309 = comb.add %perfCnts_13, %308 {sv.namehint = "_perfCnts_13_T_4"} : i64
    %310 = comb.mux bin %307, %perfCnts_13, %309 {sv.namehint = "_perfCnts_13_T_5"} : i64
    %311 = comb.extract %mcountinhibit from 17 {sv.namehint = "_perfCnts_14_T"} : (i64) -> i1
    %312 = comb.xor bin %perfEventscounten_14, %true {sv.namehint = "_perfCnts_14_T_1"} : i1
    %313 = comb.or bin %311, %312 {sv.namehint = "_perfCnts_14_T_2"} : i1
    %314 = comb.concat %c0_i58, %csrio_perf_perfEventsCtrl_6_value : i58, i6
    %315 = comb.add %perfCnts_14, %314 {sv.namehint = "_perfCnts_14_T_4"} : i64
    %316 = comb.mux bin %313, %perfCnts_14, %315 {sv.namehint = "_perfCnts_14_T_5"} : i64
    %317 = comb.extract %mcountinhibit from 18 {sv.namehint = "_perfCnts_15_T"} : (i64) -> i1
    %318 = comb.xor bin %perfEventscounten_15, %true {sv.namehint = "_perfCnts_15_T_1"} : i1
    %319 = comb.or bin %317, %318 {sv.namehint = "_perfCnts_15_T_2"} : i1
    %320 = comb.concat %c0_i58, %csrio_perf_perfEventsCtrl_7_value : i58, i6
    %321 = comb.add %perfCnts_15, %320 {sv.namehint = "_perfCnts_15_T_4"} : i64
    %322 = comb.mux bin %319, %perfCnts_15, %321 {sv.namehint = "_perfCnts_15_T_5"} : i64
    %323 = comb.extract %mcountinhibit from 19 {sv.namehint = "_perfCnts_16_T"} : (i64) -> i1
    %324 = comb.xor bin %perfEventscounten_16, %true {sv.namehint = "_perfCnts_16_T_1"} : i1
    %325 = comb.or bin %323, %324 {sv.namehint = "_perfCnts_16_T_2"} : i1
    %326 = comb.concat %c0_i58, %csrio_perf_perfEventsLsu_0_value : i58, i6
    %327 = comb.add %perfCnts_16, %326 {sv.namehint = "_perfCnts_16_T_4"} : i64
    %328 = comb.mux bin %325, %perfCnts_16, %327 {sv.namehint = "_perfCnts_16_T_5"} : i64
    %329 = comb.extract %mcountinhibit from 20 {sv.namehint = "_perfCnts_17_T"} : (i64) -> i1
    %330 = comb.xor bin %perfEventscounten_17, %true {sv.namehint = "_perfCnts_17_T_1"} : i1
    %331 = comb.or bin %329, %330 {sv.namehint = "_perfCnts_17_T_2"} : i1
    %332 = comb.concat %c0_i58, %csrio_perf_perfEventsLsu_1_value : i58, i6
    %333 = comb.add %perfCnts_17, %332 {sv.namehint = "_perfCnts_17_T_4"} : i64
    %334 = comb.mux bin %331, %perfCnts_17, %333 {sv.namehint = "_perfCnts_17_T_5"} : i64
    %335 = comb.extract %mcountinhibit from 21 {sv.namehint = "_perfCnts_18_T"} : (i64) -> i1
    %336 = comb.xor bin %perfEventscounten_18, %true {sv.namehint = "_perfCnts_18_T_1"} : i1
    %337 = comb.or bin %335, %336 {sv.namehint = "_perfCnts_18_T_2"} : i1
    %338 = comb.concat %c0_i58, %csrio_perf_perfEventsLsu_2_value : i58, i6
    %339 = comb.add %perfCnts_18, %338 {sv.namehint = "_perfCnts_18_T_4"} : i64
    %340 = comb.mux bin %337, %perfCnts_18, %339 {sv.namehint = "_perfCnts_18_T_5"} : i64
    %341 = comb.extract %mcountinhibit from 22 {sv.namehint = "_perfCnts_19_T"} : (i64) -> i1
    %342 = comb.xor bin %perfEventscounten_19, %true {sv.namehint = "_perfCnts_19_T_1"} : i1
    %343 = comb.or bin %341, %342 {sv.namehint = "_perfCnts_19_T_2"} : i1
    %344 = comb.concat %c0_i58, %csrio_perf_perfEventsLsu_3_value : i58, i6
    %345 = comb.add %perfCnts_19, %344 {sv.namehint = "_perfCnts_19_T_4"} : i64
    %346 = comb.mux bin %343, %perfCnts_19, %345 {sv.namehint = "_perfCnts_19_T_5"} : i64
    %347 = comb.extract %mcountinhibit from 23 {sv.namehint = "_perfCnts_20_T"} : (i64) -> i1
    %348 = comb.xor bin %perfEventscounten_20, %true {sv.namehint = "_perfCnts_20_T_1"} : i1
    %349 = comb.or bin %347, %348 {sv.namehint = "_perfCnts_20_T_2"} : i1
    %350 = comb.concat %c0_i58, %csrio_perf_perfEventsLsu_4_value : i58, i6
    %351 = comb.add %perfCnts_20, %350 {sv.namehint = "_perfCnts_20_T_4"} : i64
    %352 = comb.mux bin %349, %perfCnts_20, %351 {sv.namehint = "_perfCnts_20_T_5"} : i64
    %353 = comb.extract %mcountinhibit from 24 {sv.namehint = "_perfCnts_21_T"} : (i64) -> i1
    %354 = comb.xor bin %perfEventscounten_21, %true {sv.namehint = "_perfCnts_21_T_1"} : i1
    %355 = comb.or bin %353, %354 {sv.namehint = "_perfCnts_21_T_2"} : i1
    %356 = comb.concat %c0_i58, %csrio_perf_perfEventsLsu_5_value : i58, i6
    %357 = comb.add %perfCnts_21, %356 {sv.namehint = "_perfCnts_21_T_4"} : i64
    %358 = comb.mux bin %355, %perfCnts_21, %357 {sv.namehint = "_perfCnts_21_T_5"} : i64
    %359 = comb.extract %mcountinhibit from 25 {sv.namehint = "_perfCnts_22_T"} : (i64) -> i1
    %360 = comb.xor bin %perfEventscounten_22, %true {sv.namehint = "_perfCnts_22_T_1"} : i1
    %361 = comb.or bin %359, %360 {sv.namehint = "_perfCnts_22_T_2"} : i1
    %362 = comb.concat %c0_i58, %csrio_perf_perfEventsLsu_6_value : i58, i6
    %363 = comb.add %perfCnts_22, %362 {sv.namehint = "_perfCnts_22_T_4"} : i64
    %364 = comb.mux bin %361, %perfCnts_22, %363 {sv.namehint = "_perfCnts_22_T_5"} : i64
    %365 = comb.extract %mcountinhibit from 26 {sv.namehint = "_perfCnts_23_T"} : (i64) -> i1
    %366 = comb.xor bin %perfEventscounten_23, %true {sv.namehint = "_perfCnts_23_T_1"} : i1
    %367 = comb.or bin %365, %366 {sv.namehint = "_perfCnts_23_T_2"} : i1
    %368 = comb.concat %c0_i58, %csrio_perf_perfEventsLsu_7_value : i58, i6
    %369 = comb.add %perfCnts_23, %368 {sv.namehint = "_perfCnts_23_T_4"} : i64
    %370 = comb.mux bin %367, %perfCnts_23, %369 {sv.namehint = "_perfCnts_23_T_5"} : i64
    %371 = comb.extract %mcountinhibit from 27 {sv.namehint = "_perfCnts_24_T"} : (i64) -> i1
    %372 = comb.xor bin %perfEventscounten_24, %true {sv.namehint = "_perfCnts_24_T_1"} : i1
    %373 = comb.or bin %371, %372 {sv.namehint = "_perfCnts_24_T_2"} : i1
    %374 = comb.concat %c0_i58, %hpm_hc.io_perf_0_value : i58, i6
    %375 = comb.add %perfCnts_24, %374 {sv.namehint = "_perfCnts_24_T_4"} : i64
    %376 = comb.mux bin %373, %perfCnts_24, %375 {sv.namehint = "_perfCnts_24_T_5"} : i64
    %377 = comb.extract %mcountinhibit from 28 {sv.namehint = "_perfCnts_25_T"} : (i64) -> i1
    %378 = comb.xor bin %perfEventscounten_25, %true {sv.namehint = "_perfCnts_25_T_1"} : i1
    %379 = comb.or bin %377, %378 {sv.namehint = "_perfCnts_25_T_2"} : i1
    %380 = comb.concat %c0_i58, %hpm_hc.io_perf_1_value : i58, i6
    %381 = comb.add %perfCnts_25, %380 {sv.namehint = "_perfCnts_25_T_4"} : i64
    %382 = comb.mux bin %379, %perfCnts_25, %381 {sv.namehint = "_perfCnts_25_T_5"} : i64
    %383 = comb.extract %mcountinhibit from 29 {sv.namehint = "_perfCnts_26_T"} : (i64) -> i1
    %384 = comb.xor bin %perfEventscounten_26, %true {sv.namehint = "_perfCnts_26_T_1"} : i1
    %385 = comb.or bin %383, %384 {sv.namehint = "_perfCnts_26_T_2"} : i1
    %386 = comb.concat %c0_i58, %hpm_hc.io_perf_2_value : i58, i6
    %387 = comb.add %perfCnts_26, %386 {sv.namehint = "_perfCnts_26_T_4"} : i64
    %388 = comb.mux bin %385, %perfCnts_26, %387 {sv.namehint = "_perfCnts_26_T_5"} : i64
    %389 = comb.extract %mcountinhibit from 30 {sv.namehint = "_perfCnts_27_T"} : (i64) -> i1
    %390 = comb.xor bin %perfEventscounten_27, %true {sv.namehint = "_perfCnts_27_T_1"} : i1
    %391 = comb.or bin %389, %390 {sv.namehint = "_perfCnts_27_T_2"} : i1
    %392 = comb.concat %c0_i58, %hpm_hc.io_perf_3_value : i58, i6
    %393 = comb.add %perfCnts_27, %392 {sv.namehint = "_perfCnts_27_T_4"} : i64
    %394 = comb.mux bin %391, %perfCnts_27, %393 {sv.namehint = "_perfCnts_27_T_5"} : i64
    %395 = comb.extract %mcountinhibit from 31 {sv.namehint = "_perfCnts_28_T"} : (i64) -> i1
    %396 = comb.xor bin %perfEventscounten_28, %true {sv.namehint = "_perfCnts_28_T_1"} : i1
    %397 = comb.or bin %395, %396 {sv.namehint = "_perfCnts_28_T_2"} : i1
    %398 = comb.concat %c0_i58, %hpm_hc.io_perf_4_value : i58, i6
    %399 = comb.add %perfCnts_28, %398 {sv.namehint = "_perfCnts_28_T_4"} : i64
    %400 = comb.mux bin %397, %perfCnts_28, %399 {sv.namehint = "_perfCnts_28_T_5"} : i64
    %REG_2 = seq.firreg %3160 clock %clock reset async %reset, %c0_i64 : i64
    %REG_3 = seq.firreg %3163 clock %clock reset async %reset, %c0_i64 : i64
    %REG_4 = seq.firreg %3166 clock %clock reset async %reset, %c0_i64 : i64
    %REG_5 = seq.firreg %3169 clock %clock reset async %reset, %c0_i64 : i64
    %REG_6 = seq.firreg %3172 clock %clock reset async %reset, %c0_i64 : i64
    %REG_7 = seq.firreg %3175 clock %clock reset async %reset, %c0_i64 : i64
    %REG_8 = seq.firreg %3178 clock %clock reset async %reset, %c0_i64 : i64
    %REG_9 = seq.firreg %3181 clock %clock reset async %reset, %c0_i64 : i64
    %REG_10 = seq.firreg %3184 clock %clock reset async %reset, %c0_i64 : i64
    %REG_11 = seq.firreg %3187 clock %clock reset async %reset, %c0_i64 : i64
    %REG_12 = seq.firreg %3190 clock %clock reset async %reset, %c0_i64 : i64
    %REG_13 = seq.firreg %3193 clock %clock reset async %reset, %c0_i64 : i64
    %REG_14 = seq.firreg %3196 clock %clock reset async %reset, %c0_i64 : i64
    %REG_15 = seq.firreg %3199 clock %clock reset async %reset, %c0_i64 : i64
    %REG_16 = seq.firreg %3202 clock %clock reset async %reset, %c0_i64 : i64
    %REG_17 = seq.firreg %3205 clock %clock reset async %reset, %c0_i64 : i64
    %REG_18 = seq.firreg %3208 clock %clock reset async %reset, %c0_i64 : i64
    %REG_19 = seq.firreg %3211 clock %clock reset async %reset, %c0_i64 : i64
    %REG_20 = seq.firreg %3214 clock %clock reset async %reset, %c0_i64 : i64
    %REG_21 = seq.firreg %3217 clock %clock reset async %reset, %c0_i64 : i64
    %REG_22 = seq.firreg %3220 clock %clock reset async %reset, %c0_i64 : i64
    %401 = comb.extract %io_in_bits_uop_ctrl_imm from 0 {sv.namehint = "addr_3"} : (i20) -> i12
    %402 = comb.extract %io_in_bits_uop_ctrl_imm from 12 {sv.namehint = "_csri_T"} : (i20) -> i5
    %403 = comb.concat %c0_i59, %402 {sv.namehint = "csri"} : i59, i5
    %404 = comb.or bin %1049, %io_in_bits_src_0 {sv.namehint = "_wdata_T"} : i64
    %405 = comb.xor bin %io_in_bits_src_0, %c-1_i64 {sv.namehint = "_wdataFix_T_1"} : i64
    %406 = comb.and bin %1049, %405 {sv.namehint = "_wdata_T_2"} : i64
    %407 = comb.or bin %1049, %403 {sv.namehint = "_wdata_T_3"} : i64
    %408 = comb.xor %402, %c-1_i5 : i5
    %409 = comb.concat %c-1_i59, %408 {sv.namehint = "_wdataFix_T_4"} : i59, i5
    %410 = comb.and bin %1049, %409 {sv.namehint = "_wdata_T_5"} : i64
    %411 = comb.icmp bin eq %io_in_bits_uop_ctrl_fuOpType, %c1_i7 {sv.namehint = "_wdataFix_T_6"} : i7
    %412 = comb.icmp bin eq %io_in_bits_uop_ctrl_fuOpType, %c2_i7 {sv.namehint = "_wdataFix_T_7"} : i7
    %413 = comb.icmp bin eq %io_in_bits_uop_ctrl_fuOpType, %c3_i7 {sv.namehint = "_wdataFix_T_8"} : i7
    %414 = comb.icmp bin eq %io_in_bits_uop_ctrl_fuOpType, %c5_i7 {sv.namehint = "_wdataFix_T_9"} : i7
    %415 = comb.icmp bin eq %io_in_bits_uop_ctrl_fuOpType, %c6_i7 {sv.namehint = "_wdataFix_T_10"} : i7
    %416 = comb.icmp bin eq %io_in_bits_uop_ctrl_fuOpType, %c7_i7 {sv.namehint = "_wdataFix_T_11"} : i7
    %417 = comb.mux bin %411, %io_in_bits_src_0, %c0_i64 {sv.namehint = "_wdata_T_12"} : i64
    %418 = comb.mux bin %412, %404, %c0_i64 {sv.namehint = "_wdata_T_13"} : i64
    %419 = comb.mux bin %413, %406, %c0_i64 {sv.namehint = "_wdata_T_14"} : i64
    %420 = comb.mux bin %414, %403, %c0_i64 {sv.namehint = "_wdata_T_15"} : i64
    %421 = comb.mux bin %415, %407, %c0_i64 {sv.namehint = "_wdata_T_16"} : i64
    %422 = comb.mux bin %416, %410, %c0_i64 {sv.namehint = "_wdata_T_17"} : i64
    %423 = comb.or bin %417, %418, %419, %420, %421, %422 {sv.namehint = "_satpLegalMode_WIRE_3"} : i64
    %424 = comb.icmp bin ugt %401, %c-1281_i12 {sv.namehint = "_addrInPerfCnt_T"} : i12
    %425 = comb.icmp bin ult %401, %c-1248_i12 {sv.namehint = "_addrInPerfCnt_T_1"} : i12
    %426 = comb.and bin %424, %425 {sv.namehint = "_addrInPerfCnt_T_2"} : i1
    %427 = comb.icmp bin ugt %401, %c799_i12 {sv.namehint = "_addrInPerfCnt_T_3"} : i12
    %428 = comb.icmp bin ult %401, %c832_i12 {sv.namehint = "_addrInPerfCnt_T_4"} : i12
    %429 = comb.and bin %427, %428 {sv.namehint = "_addrInPerfCnt_T_5"} : i1
    %430 = comb.icmp bin eq %401, %c836_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_108"} : i12
    %431 = comb.or bin %426, %429, %430 {sv.namehint = "addrInPerfCnt"} : i1
    %432 = comb.icmp bin ne %io_in_bits_uop_ctrl_fuOpType, %c0_i7 {sv.namehint = "_tdata1Phy_T_7"} : i7
    %433 = comb.and bin %431, %io_in_valid, %432 {sv.namehint = "_csrio_isPerfCnt_T_2"} : i1
    %434 = comb.extract %423 from 60 {sv.namehint = "_satpLegalMode_WIRE_mode"} : (i64) -> i4
    %435 = comb.icmp bin eq %434, %c0_i4 {sv.namehint = "_satpLegalMode_T_3"} : i4
    %436 = comb.extract %423 from 60 {sv.namehint = "_satpLegalMode_WIRE_2_mode"} : (i64) -> i4
    %437 = comb.icmp bin eq %436, %c-8_i4 {sv.namehint = "_satpLegalMode_T_7"} : i4
    %438 = comb.icmp bin eq %priviledgeMode, %c1_i2 {sv.namehint = "_intrVecEnable_11_T"} : i2
    %439 = comb.and bin %438, %48 {sv.namehint = "tvmNotPermit"} : i1
    %440 = comb.icmp bin eq %401, %c384_i12 {sv.namehint = "_resetSatp_T"} : i12
    %441 = comb.and bin %440, %439 {sv.namehint = "_accessPermitted_T_1"} : i1
    %442 = comb.xor bin %441, %true {sv.namehint = "accessPermitted"} : i1
    %443 = comb.icmp bin eq %priviledgeMode, %c0_i2 {sv.namehint = "_csrExceptionVec_8_T"} : i2
    %444 = comb.or bin %439, %443 {sv.namehint = "_csrio_disableSfence_T_1"} : i1
    %445 = comb.extract %io_in_bits_uop_ctrl_fuOpType from 0 {sv.namehint = "_isIllegalAddr_T"} : (i7) -> i2
    %446 = comb.icmp bin ne %445, %c0_i2 {sv.namehint = "_wen_T_1"} : i2
    %447 = comb.icmp bin ne %401, %c384_i12 {sv.namehint = "_wen_T_3"} : i12
    %448 = comb.or bin %447, %435, %437 {sv.namehint = "_wen_T_4"} : i1
    %449 = comb.and bin %io_in_valid, %446, %448 {sv.namehint = "wen"} : i1
    %450 = comb.extract %io_in_bits_uop_ctrl_imm from 4 {sv.namehint = "_triggerPermitted_isTriggerReg_T"} : (i20) -> i8
    %451 = comb.icmp bin ne %450, %c123_i8 : i8
    %452 = comb.or %451, %debugMode {sv.namehint = "dcsrPermitted"} : i1
    %453 = comb.extract %io_in_bits_uop_ctrl_imm from 8 {sv.namehint = "modePermitted_lowestAccessPrivilegeLevel"} : (i20) -> i2
    %454 = comb.icmp bin uge %priviledgeMode, %453 {sv.namehint = "_modePermitted_T_3"} : i2
    %455 = comb.and bin %454, %452 {sv.namehint = "modePermitted"} : i1
    %456 = comb.extract %io_in_bits_uop_ctrl_imm from 0 : (i20) -> i5
    %457 = comb.concat %c0_i4091, %456 : i4091, i5
    %458 = comb.shl bin %c1_i4096, %457 {sv.namehint = "perfcntPermitted_index"} : i4096
    %459 = comb.icmp bin eq %priviledgeMode, %c-1_i2 {sv.namehint = "_T_1110"} : i2
    %460 = comb.extract %458 from 0 : (i4096) -> i64
    %461 = comb.and bin %460, %mcounteren : i64
    %462 = comb.icmp bin ne %461, %c0_i64 {sv.namehint = "_perfcntPermitted_T_3"} : i64
    %463 = comb.and bin %461, %scounteren : i64
    %464 = comb.icmp bin ne %463, %c0_i64 {sv.namehint = "_perfcntPermitted_T_6"} : i64
    %465 = comb.mux bin %438, %462, %464 {sv.namehint = "_perfcntPermitted_T_7"} : i1
    %466 = comb.or %459, %465 {sv.namehint = "perfcntPermitted"} : i1
    %467 = comb.mux bin %431, %466, %455 {sv.namehint = "_permitted_T"} : i1
    %468 = comb.and bin %467, %442 {sv.namehint = "permitted"} : i1
    %469 = comb.and bin %449, %468 {sv.namehint = "_T_358"} : i1
    %470 = comb.extract %cfgMerged_1_0 from 28 {sv.namehint = "_rdata_T_3"} : (i64) -> i1
    %471 = comb.extract %addr_2_3 from 9 : (i34) -> i25
    %472 = comb.extract %addr_2_3 from 10 : (i34) -> i24
    %473 = comb.concat %471, %c-1_i9 : i25, i9
    %474 = comb.concat %472, %c0_i10 : i24, i10
    %475 = comb.mux bin %470, %473, %474 : i34
    %476 = comb.concat %c0_i30, %475 {sv.namehint = "_rdata_T_7"} : i30, i34
    %477 = comb.and bin %satp, %c-8070468124417196033_i64 {sv.namehint = "_rdata_T_14"} : i64
    %478 = comb.extract %cfgMerged_1_0 from 60 {sv.namehint = "_rdata_T_16"} : (i64) -> i1
    %479 = comb.extract %addr_2_7 from 9 : (i34) -> i25
    %480 = comb.extract %addr_2_7 from 10 : (i34) -> i24
    %481 = comb.concat %479, %c-1_i9 : i25, i9
    %482 = comb.concat %480, %c0_i10 : i24, i10
    %483 = comb.mux bin %478, %481, %482 : i34
    %484 = comb.concat %c0_i30, %483 {sv.namehint = "_rdata_T_20"} : i30, i34
    %485 = comb.extract %cfgMerged_0 from 12 {sv.namehint = "_rdata_T_23"} : (i64) -> i1
    %486 = comb.extract %addr_1_1 from 9 : (i34) -> i25
    %487 = comb.extract %addr_1_1 from 10 : (i34) -> i24
    %488 = comb.concat %486, %c-1_i9 : i25, i9
    %489 = comb.concat %487, %c0_i10 : i24, i10
    %490 = comb.mux bin %485, %488, %489 : i34
    %491 = comb.concat %c0_i30, %490 {sv.namehint = "_rdata_T_27"} : i30, i34
    %492 = comb.extract %cfgMerged_1_0 from 4 {sv.namehint = "_rdata_T_38"} : (i64) -> i1
    %493 = comb.extract %addr_2_0 from 9 : (i34) -> i25
    %494 = comb.extract %addr_2_0 from 10 : (i34) -> i24
    %495 = comb.concat %493, %c-1_i9 : i25, i9
    %496 = comb.concat %494, %c0_i10 : i24, i10
    %497 = comb.mux bin %492, %495, %496 : i34
    %498 = comb.concat %c0_i30, %497 {sv.namehint = "_rdata_T_42"} : i30, i34
    %499 = comb.extract %cfgMerged_0 from 44 {sv.namehint = "_rdata_T_44"} : (i64) -> i1
    %500 = comb.extract %addr_1_5 from 9 : (i34) -> i25
    %501 = comb.extract %addr_1_5 from 10 : (i34) -> i24
    %502 = comb.concat %500, %c-1_i9 : i25, i9
    %503 = comb.concat %501, %c0_i10 : i24, i10
    %504 = comb.mux bin %499, %502, %503 : i34
    %505 = comb.concat %c0_i30, %504 {sv.namehint = "_rdata_T_48"} : i30, i34
    %506 = comb.and bin %stvec, %c-3_i64 {sv.namehint = "_rdata_T_53"} : i64
    %507 = comb.extract %cfgMerged_1_1 from 60 {sv.namehint = "_rdata_T_56"} : (i64) -> i1
    %508 = comb.extract %addr_2_15 from 9 : (i34) -> i25
    %509 = comb.extract %addr_2_15 from 10 : (i34) -> i24
    %510 = comb.concat %508, %c-1_i9 : i25, i9
    %511 = comb.concat %509, %c0_i10 : i24, i10
    %512 = comb.mux bin %507, %510, %511 : i34
    %513 = comb.concat %c0_i30, %512 {sv.namehint = "_rdata_T_60"} : i30, i34
    %514 = comb.and bin %sepc, %c-2_i64 {sv.namehint = "_rdata_T_62"} : i64
    %515 = comb.extract %cfgMerged_1 from 36 {sv.namehint = "_rdata_T_68"} : (i64) -> i1
    %516 = comb.extract %addr_1_12 from 9 : (i34) -> i25
    %517 = comb.extract %addr_1_12 from 10 : (i34) -> i24
    %518 = comb.concat %516, %c-1_i9 : i25, i9
    %519 = comb.concat %517, %c0_i10 : i24, i10
    %520 = comb.mux bin %515, %518, %519 : i34
    %521 = comb.concat %c0_i30, %520 {sv.namehint = "_rdata_T_72"} : i30, i34
    %522 = comb.extract %cfgMerged_1_1 from 20 {sv.namehint = "_rdata_T_75"} : (i64) -> i1
    %523 = comb.extract %addr_2_10 from 9 : (i34) -> i25
    %524 = comb.extract %addr_2_10 from 10 : (i34) -> i24
    %525 = comb.concat %523, %c-1_i9 : i25, i9
    %526 = comb.concat %524, %c0_i10 : i24, i10
    %527 = comb.mux bin %522, %525, %526 : i34
    %528 = comb.concat %c0_i30, %527 {sv.namehint = "_rdata_T_79"} : i30, i34
    %529 = comb.extract %fcsr from 0 {sv.namehint = "_rdata_T_81"} : (i64) -> i5
    %530 = comb.extract %cfgMerged_1_1 from 4 {sv.namehint = "_rdata_T_86"} : (i64) -> i1
    %531 = comb.extract %addr_2_8 from 9 : (i34) -> i25
    %532 = comb.extract %addr_2_8 from 10 : (i34) -> i24
    %533 = comb.concat %531, %c-1_i9 : i25, i9
    %534 = comb.concat %532, %c0_i10 : i24, i10
    %535 = comb.mux bin %530, %533, %534 : i34
    %536 = comb.concat %c0_i30, %535 {sv.namehint = "_rdata_T_90"} : i30, i34
    %537 = comb.extract %cfgMerged_1 from 44 {sv.namehint = "_rdata_T_92"} : (i64) -> i1
    %538 = comb.extract %addr_1_13 from 9 : (i34) -> i25
    %539 = comb.extract %addr_1_13 from 10 : (i34) -> i24
    %540 = comb.concat %538, %c-1_i9 : i25, i9
    %541 = comb.concat %539, %c0_i10 : i24, i10
    %542 = comb.mux bin %537, %540, %541 : i34
    %543 = comb.concat %c0_i30, %542 {sv.namehint = "_rdata_T_96"} : i30, i34
    %544 = comb.extract %cfgMerged_1 from 4 {sv.namehint = "_rdata_T_99"} : (i64) -> i1
    %545 = comb.extract %addr_1_8 from 9 : (i34) -> i25
    %546 = comb.extract %addr_1_8 from 10 : (i34) -> i24
    %547 = comb.concat %545, %c-1_i9 : i25, i9
    %548 = comb.concat %546, %c0_i10 : i24, i10
    %549 = comb.mux bin %544, %547, %548 : i34
    %550 = comb.concat %c0_i30, %549 {sv.namehint = "_rdata_T_103"} : i30, i34
    %551 = comb.extract %mie from 0 : (i64) -> i10
    %552 = comb.and bin %551, %115 : i10
    %553 = comb.concat %c0_i54, %552 : i54, i10
    %554 = comb.concat %c0_i32, %dcsr {sv.namehint = "difftest_sink_2_dcsr"} : i32, i32
    %555 = comb.extract %38 from 0 : (i12) -> i10
    %556 = comb.and bin %555, %115 : i10
    %557 = comb.concat %c0_i54, %556 : i54, i10
    %558 = comb.extract %cfgMerged_0 from 36 {sv.namehint = "_rdata_T_116"} : (i64) -> i1
    %559 = comb.extract %addr_1_4 from 9 : (i34) -> i25
    %560 = comb.extract %addr_1_4 from 10 : (i34) -> i24
    %561 = comb.concat %559, %c-1_i9 : i25, i9
    %562 = comb.concat %560, %c0_i10 : i24, i10
    %563 = comb.mux bin %558, %561, %562 : i34
    %564 = comb.concat %c0_i30, %563 {sv.namehint = "_rdata_T_120"} : i30, i34
    %565 = comb.concat %triggerAction, %c0_i12 {sv.namehint = "_rdata_T_122"} : i1, i12
    %566 = comb.extract %26 from 13 : (i64) -> i51
    %567 = comb.extract %26 from 0 : (i64) -> i13
    %568 = comb.or bin %567, %565 : i13
    %569 = comb.concat %566, %568 {sv.namehint = "_rdata_T_123"} : i51, i13
    %570 = comb.and bin %mstatus, %c-9223372023968964318_i64 {sv.namehint = "difftest_sink_1_sstatus"} : i64
    %571 = comb.extract %cfgMerged_1_1 from 52 {sv.namehint = "_rdata_T_133"} : (i64) -> i1
    %572 = comb.extract %addr_2_14 from 9 : (i34) -> i25
    %573 = comb.extract %addr_2_14 from 10 : (i34) -> i24
    %574 = comb.concat %572, %c-1_i9 : i25, i9
    %575 = comb.concat %573, %c0_i10 : i24, i10
    %576 = comb.mux bin %571, %574, %575 : i34
    %577 = comb.concat %c0_i30, %576 {sv.namehint = "_rdata_T_137"} : i30, i34
    %578 = comb.extract %fcsr from 5 {sv.namehint = "_rdata_T_140"} : (i64) -> i3
    %579 = comb.extract %cfgMerged_1 from 12 {sv.namehint = "_rdata_T_143"} : (i64) -> i1
    %580 = comb.extract %addr_1_9 from 9 : (i34) -> i25
    %581 = comb.extract %addr_1_9 from 10 : (i34) -> i24
    %582 = comb.concat %580, %c-1_i9 : i25, i9
    %583 = comb.concat %581, %c0_i10 : i24, i10
    %584 = comb.mux bin %579, %582, %583 : i34
    %585 = comb.concat %c0_i30, %584 {sv.namehint = "_rdata_T_147"} : i30, i34
    %586 = comb.and bin %mtvec, %c-3_i64 {sv.namehint = "_rdata_T_148"} : i64
    %587 = comb.extract %cfgMerged_1_0 from 36 {sv.namehint = "_rdata_T_150"} : (i64) -> i1
    %588 = comb.extract %addr_2_4 from 9 : (i34) -> i25
    %589 = comb.extract %addr_2_4 from 10 : (i34) -> i24
    %590 = comb.concat %588, %c-1_i9 : i25, i9
    %591 = comb.concat %589, %c0_i10 : i24, i10
    %592 = comb.mux bin %587, %590, %591 : i34
    %593 = comb.concat %c0_i30, %592 {sv.namehint = "_rdata_T_154"} : i30, i34
    %594 = comb.extract %cfgMerged_1_1 from 12 {sv.namehint = "_rdata_T_156"} : (i64) -> i1
    %595 = comb.extract %addr_2_9 from 9 : (i34) -> i25
    %596 = comb.extract %addr_2_9 from 10 : (i34) -> i24
    %597 = comb.concat %595, %c-1_i9 : i25, i9
    %598 = comb.concat %596, %c0_i10 : i24, i10
    %599 = comb.mux bin %594, %597, %598 : i34
    %600 = comb.concat %c0_i30, %599 {sv.namehint = "_rdata_T_160"} : i30, i34
    %601 = comb.extract %cfgMerged_1 from 52 {sv.namehint = "_rdata_T_167"} : (i64) -> i1
    %602 = comb.extract %addr_1_14 from 9 : (i34) -> i25
    %603 = comb.extract %addr_1_14 from 10 : (i34) -> i24
    %604 = comb.concat %602, %c-1_i9 : i25, i9
    %605 = comb.concat %603, %c0_i10 : i24, i10
    %606 = comb.mux bin %601, %604, %605 : i34
    %607 = comb.concat %c0_i30, %606 {sv.namehint = "_rdata_T_171"} : i30, i34
    %608 = comb.extract %cfgMerged_1_0 from 44 {sv.namehint = "_rdata_T_175"} : (i64) -> i1
    %609 = comb.extract %addr_2_5 from 9 : (i34) -> i25
    %610 = comb.extract %addr_2_5 from 10 : (i34) -> i24
    %611 = comb.concat %609, %c-1_i9 : i25, i9
    %612 = comb.concat %610, %c0_i10 : i24, i10
    %613 = comb.mux bin %608, %611, %612 : i34
    %614 = comb.concat %c0_i30, %613 {sv.namehint = "_rdata_T_179"} : i30, i34
    %615 = comb.extract %cfgMerged_0 from 28 {sv.namehint = "_rdata_T_182"} : (i64) -> i1
    %616 = comb.extract %addr_1_3 from 9 : (i34) -> i25
    %617 = comb.extract %addr_1_3 from 10 : (i34) -> i24
    %618 = comb.concat %616, %c-1_i9 : i25, i9
    %619 = comb.concat %617, %c0_i10 : i24, i10
    %620 = comb.mux bin %615, %618, %619 : i34
    %621 = comb.concat %c0_i30, %620 {sv.namehint = "_rdata_T_186"} : i30, i34
    %622 = comb.extract %cfgMerged_1_0 from 12 {sv.namehint = "_rdata_T_198"} : (i64) -> i1
    %623 = comb.extract %addr_2_1 from 9 : (i34) -> i25
    %624 = comb.extract %addr_2_1 from 10 : (i34) -> i24
    %625 = comb.concat %623, %c-1_i9 : i25, i9
    %626 = comb.concat %624, %c0_i10 : i24, i10
    %627 = comb.mux bin %622, %625, %626 : i34
    %628 = comb.concat %c0_i30, %627 {sv.namehint = "_rdata_T_202"} : i30, i34
    %629 = comb.concat %c0_i60, %tselectPhy : i60, i4
    %630 = comb.extract %cfgMerged_1 from 60 {sv.namehint = "_rdata_T_207"} : (i64) -> i1
    %631 = comb.extract %addr_1_15 from 9 : (i34) -> i25
    %632 = comb.extract %addr_1_15 from 10 : (i34) -> i24
    %633 = comb.concat %631, %c-1_i9 : i25, i9
    %634 = comb.concat %632, %c0_i10 : i24, i10
    %635 = comb.mux bin %630, %633, %634 : i34
    %636 = comb.concat %c0_i30, %635 {sv.namehint = "_rdata_T_211"} : i30, i34
    %637 = comb.extract %cfgMerged_1_1 from 44 {sv.namehint = "_rdata_T_219"} : (i64) -> i1
    %638 = comb.extract %addr_2_13 from 9 : (i34) -> i25
    %639 = comb.extract %addr_2_13 from 10 : (i34) -> i24
    %640 = comb.concat %638, %c-1_i9 : i25, i9
    %641 = comb.concat %639, %c0_i10 : i24, i10
    %642 = comb.mux bin %637, %640, %641 : i34
    %643 = comb.concat %c0_i30, %642 {sv.namehint = "_rdata_T_223"} : i30, i34
    %644 = comb.extract %cfgMerged_0 from 4 {sv.namehint = "_rdata_T_226"} : (i64) -> i1
    %645 = comb.extract %addr_1_0 from 9 : (i34) -> i25
    %646 = comb.extract %addr_1_0 from 10 : (i34) -> i24
    %647 = comb.concat %645, %c-1_i9 : i25, i9
    %648 = comb.concat %646, %c0_i10 : i24, i10
    %649 = comb.mux bin %644, %647, %648 : i34
    %650 = comb.concat %c0_i30, %649 {sv.namehint = "_rdata_T_230"} : i30, i34
    %651 = comb.concat %c0_i52, %38 : i52, i12
    %652 = comb.extract %cfgMerged_1 from 20 {sv.namehint = "_rdata_T_237"} : (i64) -> i1
    %653 = comb.extract %addr_1_10 from 9 : (i34) -> i25
    %654 = comb.extract %addr_1_10 from 10 : (i34) -> i24
    %655 = comb.concat %653, %c-1_i9 : i25, i9
    %656 = comb.concat %654, %c0_i10 : i24, i10
    %657 = comb.mux bin %652, %655, %656 : i34
    %658 = comb.concat %c0_i30, %657 {sv.namehint = "_rdata_T_241"} : i30, i34
    %659 = comb.extract %cfgMerged_0 from 60 {sv.namehint = "_rdata_T_246"} : (i64) -> i1
    %660 = comb.extract %addr_1_7 from 9 : (i34) -> i25
    %661 = comb.extract %addr_1_7 from 10 : (i34) -> i24
    %662 = comb.concat %660, %c-1_i9 : i25, i9
    %663 = comb.concat %661, %c0_i10 : i24, i10
    %664 = comb.mux bin %659, %662, %663 : i34
    %665 = comb.concat %c0_i30, %664 {sv.namehint = "_rdata_T_250"} : i30, i34
    %666 = comb.extract %cfgMerged_1_0 from 52 {sv.namehint = "_rdata_T_259"} : (i64) -> i1
    %667 = comb.extract %addr_2_6 from 9 : (i34) -> i25
    %668 = comb.extract %addr_2_6 from 10 : (i34) -> i24
    %669 = comb.concat %667, %c-1_i9 : i25, i9
    %670 = comb.concat %668, %c0_i10 : i24, i10
    %671 = comb.mux bin %666, %669, %670 : i34
    %672 = comb.concat %c0_i30, %671 {sv.namehint = "_rdata_T_263"} : i30, i34
    %673 = comb.extract %cfgMerged_0 from 20 {sv.namehint = "_rdata_T_268"} : (i64) -> i1
    %674 = comb.extract %addr_1_2 from 9 : (i34) -> i25
    %675 = comb.extract %addr_1_2 from 10 : (i34) -> i24
    %676 = comb.concat %674, %c-1_i9 : i25, i9
    %677 = comb.concat %675, %c0_i10 : i24, i10
    %678 = comb.mux bin %673, %676, %677 : i34
    %679 = comb.concat %c0_i30, %678 {sv.namehint = "_rdata_T_272"} : i30, i34
    %680 = comb.extract %cfgMerged_1_1 from 36 {sv.namehint = "_rdata_T_275"} : (i64) -> i1
    %681 = comb.extract %addr_2_12 from 9 : (i34) -> i25
    %682 = comb.extract %addr_2_12 from 10 : (i34) -> i24
    %683 = comb.concat %681, %c-1_i9 : i25, i9
    %684 = comb.concat %682, %c0_i10 : i24, i10
    %685 = comb.mux bin %680, %683, %684 : i34
    %686 = comb.concat %c0_i30, %685 {sv.namehint = "_rdata_T_279"} : i30, i34
    %687 = comb.extract %cfgMerged_1_0 from 20 {sv.namehint = "_rdata_T_284"} : (i64) -> i1
    %688 = comb.extract %addr_2_2 from 9 : (i34) -> i25
    %689 = comb.extract %addr_2_2 from 10 : (i34) -> i24
    %690 = comb.concat %688, %c-1_i9 : i25, i9
    %691 = comb.concat %689, %c0_i10 : i24, i10
    %692 = comb.mux bin %687, %690, %691 : i34
    %693 = comb.concat %c0_i30, %692 {sv.namehint = "_rdata_T_288"} : i30, i34
    %694 = comb.extract %cfgMerged_1_1 from 28 {sv.namehint = "_rdata_T_291"} : (i64) -> i1
    %695 = comb.extract %addr_2_11 from 9 : (i34) -> i25
    %696 = comb.extract %addr_2_11 from 10 : (i34) -> i24
    %697 = comb.concat %695, %c-1_i9 : i25, i9
    %698 = comb.concat %696, %c0_i10 : i24, i10
    %699 = comb.mux bin %694, %697, %698 : i34
    %700 = comb.concat %c0_i30, %699 {sv.namehint = "_rdata_T_295"} : i30, i34
    %701 = comb.and bin %mepc, %c-2_i64 {sv.namehint = "_rdata_T_298"} : i64
    %702 = comb.extract %cfgMerged_0 from 52 {sv.namehint = "_rdata_T_303"} : (i64) -> i1
    %703 = comb.extract %addr_1_6 from 9 : (i34) -> i25
    %704 = comb.extract %addr_1_6 from 10 : (i34) -> i24
    %705 = comb.concat %703, %c-1_i9 : i25, i9
    %706 = comb.concat %704, %c0_i10 : i24, i10
    %707 = comb.mux bin %702, %705, %706 : i34
    %708 = comb.concat %c0_i30, %707 {sv.namehint = "_rdata_T_307"} : i30, i34
    %709 = comb.extract %cfgMerged_1 from 28 {sv.namehint = "_rdata_T_315"} : (i64) -> i1
    %710 = comb.extract %addr_1_11 from 9 : (i34) -> i25
    %711 = comb.extract %addr_1_11 from 10 : (i34) -> i24
    %712 = comb.concat %710, %c-1_i9 : i25, i9
    %713 = comb.concat %711, %c0_i10 : i24, i10
    %714 = comb.mux bin %709, %712, %713 : i34
    %715 = comb.concat %c0_i30, %714 {sv.namehint = "_rdata_T_319"} : i30, i34
    %716 = comb.icmp bin eq %401, %c-1274_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_266"} : i12
    %717 = comb.icmp bin eq %401, %c809_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_54"} : i12
    %718 = comb.icmp bin eq %401, %c1995_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_226"} : i12
    %719 = comb.icmp bin eq %401, %c1956_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_204"} : i12
    %720 = comb.icmp bin eq %401, %c-238_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_320"} : i12
    %721 = comb.icmp bin eq %401, %c-1259_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_296"} : i12
    %722 = comb.icmp bin eq %401, %c1971_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_214"} : i12
    %723 = comb.icmp bin eq %401, %c1486_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_174"} : i12
    %724 = comb.icmp bin eq %401, %c1497_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_196"} : i12
    %725 = comb.icmp bin eq %401, %c1999_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_234"} : i12
    %726 = comb.icmp bin eq %401, %c814_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_64"} : i12
    %727 = comb.icmp bin eq %401, %c945_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_116"} : i12
    %728 = comb.icmp bin eq %401, %c930_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_112"} : i12
    %729 = comb.icmp bin eq %401, %c1954_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_202"} : i12
    %730 = comb.icmp bin eq %401, %c-1252_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_310"} : i12
    %731 = comb.icmp bin eq %401, %c829_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_94"} : i12
    %732 = comb.icmp bin eq %401, %c1475_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_152"} : i12
    %733 = comb.icmp bin eq %401, %c320_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_14"} : i12
    %734 = comb.icmp bin eq %401, %c-1271_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_272"} : i12
    %735 = comb.icmp bin eq %401, %c-1277_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_260"} : i12
    %736 = comb.icmp bin eq %401, %c1482_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_166"} : i12
    %737 = comb.icmp bin eq %401, %c1992_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_220"} : i12
    %738 = comb.icmp bin eq %401, %c949_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_124"} : i12
    %739 = comb.icmp bin eq %401, %c817_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_70"} : i12
    %740 = comb.icmp bin eq %401, %c1479_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_160"} : i12
    %741 = comb.icmp bin eq %401, %c770_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_30"} : i12
    %742 = comb.icmp bin eq %401, %c1494_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_190"} : i12
    %743 = comb.icmp bin eq %401, %c261_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_10"} : i12
    %744 = comb.icmp bin eq %401, %c-1267_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_280"} : i12
    %745 = comb.icmp bin eq %401, %c2007_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_250"} : i12
    %746 = comb.icmp bin eq %401, %c1489_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_180"} : i12
    %747 = comb.icmp bin eq %401, %c321_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_16"} : i12
    %748 = comb.icmp bin eq %401, %c834_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_104"} : i12
    %749 = comb.icmp bin eq %401, %c806_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_48"} : i12
    %750 = comb.icmp bin eq %401, %c821_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_78"} : i12
    %751 = comb.icmp bin eq %401, %c-1263_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_288"} : i12
    %752 = comb.icmp bin eq %401, %c956_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_138"} : i12
    %753 = comb.icmp bin eq %401, %c774_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_38"} : i12
    %754 = comb.icmp bin eq %401, %c2002_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_240"} : i12
    %755 = comb.icmp bin eq %401, %c1_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T"} : i12
    %756 = comb.icmp bin eq %401, %c-239_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_318"} : i12
    %757 = comb.icmp bin eq %401, %c810_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_56"} : i12
    %758 = comb.icmp bin eq %401, %c-1600_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_252"} : i12
    %759 = comb.icmp bin eq %401, %c2000_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_236"} : i12
    %760 = comb.icmp bin eq %401, %c957_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_140"} : i12
    %761 = comb.icmp bin eq %401, %c825_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_86"} : i12
    %762 = comb.icmp bin eq %401, %c952_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_130"} : i12
    %763 = comb.icmp bin eq %401, %c260_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_8"} : i12
    %764 = comb.icmp bin eq %401, %c820_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_76"} : i12
    %765 = comb.icmp bin eq %401, %c1487_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_176"} : i12
    %766 = comb.icmp bin eq %401, %c815_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_66"} : i12
    %767 = comb.icmp bin eq %401, %c-1568_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_254"} : i12
    %768 = comb.icmp bin eq %401, %c1968_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_208"} : i12
    %769 = comb.icmp bin eq %401, %c830_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_96"} : i12
    %770 = comb.icmp bin eq %401, %c324_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_22"} : i12
    %771 = comb.icmp bin eq %401, %c-1270_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_274"} : i12
    %772 = comb.icmp bin eq %401, %c-1276_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_262"} : i12
    %773 = comb.icmp bin eq %401, %c-1256_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_302"} : i12
    %774 = comb.icmp bin eq %401, %c948_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_122"} : i12
    %775 = comb.icmp bin eq %401, %c1953_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_200"} : i12
    %776 = comb.icmp bin eq %401, %c-1255_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_304"} : i12
    %777 = comb.icmp bin eq %401, %c1970_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_212"} : i12
    %778 = comb.icmp bin eq %401, %c256_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_6"} : i12
    %779 = comb.icmp bin eq %401, %c1493_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_188"} : i12
    %780 = comb.icmp bin eq %401, %c-1266_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_282"} : i12
    %781 = comb.icmp bin eq %401, %c1478_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_158"} : i12
    %782 = comb.icmp bin eq %401, %c-1260_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_294"} : i12
    %783 = comb.icmp bin eq %401, %c-1251_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_312"} : i12
    %784 = comb.icmp bin eq %401, %c2006_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_248"} : i12
    %785 = comb.icmp bin eq %401, %c1984_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_216"} : i12
    %786 = comb.icmp bin eq %401, %c2_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_2"} : i12
    %787 = comb.icmp bin eq %401, %c805_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_46"} : i12
    %788 = comb.icmp bin eq %401, %c953_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_132"} : i12
    %789 = comb.icmp bin eq %401, %c773_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_36"} : i12
    %790 = comb.icmp bin eq %401, %c1996_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_228"} : i12
    %791 = comb.icmp bin eq %401, %c2001_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_238"} : i12
    %792 = comb.icmp bin eq %401, %c824_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_84"} : i12
    %793 = comb.icmp bin eq %401, %c1483_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_168"} : i12
    %794 = comb.icmp bin eq %401, %c819_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_74"} : i12
    %795 = comb.icmp bin eq %401, %c772_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_34"} : i12
    %796 = comb.icmp bin eq %401, %c826_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_88"} : i12
    %797 = comb.icmp bin eq %401, %c958_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_142"} : i12
    %798 = comb.icmp bin eq %401, %c1488_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_178"} : i12
    %799 = comb.icmp bin eq %401, %c-1269_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_276"} : i12
    %800 = comb.icmp bin eq %401, %c1997_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_230"} : i12
    %801 = comb.icmp bin eq %401, %c804_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_44"} : i12
    %802 = comb.icmp bin eq %401, %c947_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_120"} : i12
    %803 = comb.icmp bin eq %401, %c831_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_98"} : i12
    %804 = comb.icmp bin eq %401, %c1492_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_186"} : i12
    %805 = comb.icmp bin eq %401, %c-1257_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_300"} : i12
    %806 = comb.icmp bin eq %401, %c1969_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_210"} : i12
    %807 = comb.icmp bin eq %401, %c-1272_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_270"} : i12
    %808 = comb.icmp bin eq %401, %c811_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_58"} : i12
    %809 = comb.icmp bin eq %401, %c816_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_68"} : i12
    %810 = comb.icmp bin eq %401, %c769_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_28"} : i12
    %811 = comb.icmp bin eq %401, %c-235_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_326"} : i12
    %812 = comb.icmp bin eq %401, %c323_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_20"} : i12
    %813 = comb.icmp bin eq %401, %c1993_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_222"} : i12
    %814 = comb.icmp bin eq %401, %c-1254_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_306"} : i12
    %815 = comb.icmp bin eq %401, %c1952_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_198"} : i12
    %816 = comb.icmp bin eq %401, %c1474_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_150"} : i12
    %817 = comb.icmp bin eq %401, %c959_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_144"} : i12
    %818 = comb.icmp bin eq %401, %c1477_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_156"} : i12
    %819 = comb.icmp bin eq %401, %c3_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_4"} : i12
    %820 = comb.icmp bin eq %401, %c1496_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_194"} : i12
    %821 = comb.icmp bin eq %401, %c768_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_26"} : i12
    %822 = comb.icmp bin eq %401, %c827_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_90"} : i12
    %823 = comb.icmp bin eq %401, %c-1261_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_292"} : i12
    %824 = comb.icmp bin eq %401, %c2005_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_246"} : i12
    %825 = comb.icmp bin eq %401, %c-1280_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_256"} : i12
    %826 = comb.icmp bin eq %401, %c944_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_114"} : i12
    %827 = comb.icmp bin eq %401, %c812_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_60"} : i12
    %828 = comb.icmp bin eq %401, %c1472_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_146"} : i12
    %829 = comb.icmp bin eq %401, %c-1250_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_314"} : i12
    %830 = comb.icmp bin eq %401, %c823_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_82"} : i12
    %831 = comb.icmp bin eq %401, %c954_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_134"} : i12
    %832 = comb.icmp bin eq %401, %c-1275_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_264"} : i12
    %833 = comb.icmp bin eq %401, %c1484_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_170"} : i12
    %834 = comb.icmp bin eq %401, %c-1265_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_284"} : i12
    %835 = comb.icmp bin eq %401, %c951_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_128"} : i12
    %836 = comb.icmp bin eq %401, %c808_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_52"} : i12
    %837 = comb.icmp bin eq %401, %c-1258_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_298"} : i12
    %838 = comb.icmp bin eq %401, %c-1253_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_308"} : i12
    %839 = comb.icmp bin eq %401, %c1485_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_172"} : i12
    %840 = comb.icmp bin eq %401, %c-1278_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_258"} : i12
    %841 = comb.icmp bin eq %401, %c-1268_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_278"} : i12
    %842 = comb.icmp bin eq %401, %c771_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_32"} : i12
    %843 = comb.icmp bin eq %401, %c1998_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_232"} : i12
    %844 = comb.icmp bin eq %401, %c813_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_62"} : i12
    %845 = comb.icmp bin eq %401, %c1476_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_154"} : i12
    %846 = comb.icmp bin eq %401, %c1481_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_164"} : i12
    %847 = comb.icmp bin eq %401, %c946_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_118"} : i12
    %848 = comb.icmp bin eq %401, %c-1273_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_268"} : i12
    %849 = comb.icmp bin eq %401, %c2004_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_244"} : i12
    %850 = comb.icmp bin eq %401, %c-237_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_322"} : i12
    %851 = comb.icmp bin eq %401, %c1491_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_184"} : i12
    %852 = comb.icmp bin eq %401, %c832_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_100"} : i12
    %853 = comb.icmp bin eq %401, %c1994_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_224"} : i12
    %854 = comb.icmp bin eq %401, %c800_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_40"} : i12
    %855 = comb.icmp bin eq %401, %c2003_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_242"} : i12
    %856 = comb.icmp bin eq %401, %c1957_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_206"} : i12
    %857 = comb.icmp bin eq %401, %c-236_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_324"} : i12
    %858 = comb.icmp bin eq %401, %c833_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_102"} : i12
    %859 = comb.icmp bin eq %401, %c818_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_72"} : i12
    %860 = comb.icmp bin eq %401, %c1986_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_218"} : i12
    %861 = comb.icmp bin eq %401, %c1480_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_162"} : i12
    %862 = comb.icmp bin eq %401, %c950_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_126"} : i12
    %863 = comb.icmp bin eq %401, %c835_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_106"} : i12
    %864 = comb.icmp bin eq %401, %c262_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_12"} : i12
    %865 = comb.icmp bin eq %401, %c1495_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_192"} : i12
    %866 = comb.icmp bin eq %401, %c807_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_50"} : i12
    %867 = comb.icmp bin eq %401, %c828_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_92"} : i12
    %868 = comb.icmp bin eq %401, %c1473_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_148"} : i12
    %869 = comb.icmp bin eq %401, %c955_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_136"} : i12
    %870 = comb.icmp bin eq %401, %c928_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_110"} : i12
    %871 = comb.icmp bin eq %401, %c-1249_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_316"} : i12
    %872 = comb.icmp bin eq %401, %c822_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_80"} : i12
    %873 = comb.icmp bin eq %401, %c322_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_18"} : i12
    %874 = comb.icmp bin eq %401, %c803_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_42"} : i12
    %875 = comb.icmp bin eq %401, %c-1264_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_286"} : i12
    %876 = comb.icmp bin eq %401, %c1490_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_182"} : i12
    %877 = comb.icmp bin eq %401, %c-1262_i12 {sv.namehint = "_isIllegalAddr_illegalAddr_T_290"} : i12
    %878 = comb.mux bin %716, %perfCnts_3, %c0_i64 {sv.namehint = "_rdata_T_492"} : i64
    %879 = comb.mux bin %717, %perfEvents_6, %c0_i64 {sv.namehint = "_rdata_T_493"} : i64
    %880 = comb.mux bin %718, %476, %c0_i64 {sv.namehint = "_rdata_T_494"} : i64
    %881 = comb.concat %c0_i62, %719, %false {sv.namehint = "_rdata_T_495"} : i62, i1, i1
    %882 = comb.mux bin %720, %c25_i64, %c0_i64 {sv.namehint = "_rdata_T_496"} : i64
    %883 = comb.mux bin %721, %perfCnts_18, %c0_i64 {sv.namehint = "_rdata_T_497"} : i64
    %884 = comb.mux bin %722, %dscratch1, %c0_i64 {sv.namehint = "_rdata_T_498"} : i64
    %885 = comb.mux bin %723, %REG_22, %c0_i64 {sv.namehint = "_rdata_T_499"} : i64
    %886 = comb.mux bin %724, %REG_6, %c0_i64 {sv.namehint = "_rdata_T_500"} : i64
    %887 = comb.mux bin %440, %477, %c0_i64 {sv.namehint = "_rdata_T_501"} : i64
    %888 = comb.mux bin %725, %484, %c0_i64 {sv.namehint = "_rdata_T_502"} : i64
    %889 = comb.mux bin %726, %perfEvents_11, %c0_i64 {sv.namehint = "_rdata_T_503"} : i64
    %890 = comb.mux bin %727, %491, %c0_i64 {sv.namehint = "_rdata_T_504"} : i64
    %891 = comb.mux bin %728, %cfgMerged_1, %c0_i64 {sv.namehint = "_rdata_T_505"} : i64
    %892 = comb.mux bin %729, %32, %c0_i64 {sv.namehint = "_rdata_T_506"} : i64
    %893 = comb.mux bin %730, %perfCnts_25, %c0_i64 {sv.namehint = "_rdata_T_507"} : i64
    %894 = comb.mux bin %731, %perfEvents_26, %c0_i64 {sv.namehint = "_rdata_T_508"} : i64
    %895 = comb.mux bin %732, %smblockctl, %c0_i64 {sv.namehint = "_rdata_T_509"} : i64
    %896 = comb.mux bin %733, %sscratch, %c0_i64 {sv.namehint = "_rdata_T_510"} : i64
    %897 = comb.mux bin %734, %perfCnts_6, %c0_i64 {sv.namehint = "_rdata_T_511"} : i64
    %898 = comb.mux bin %735, %perfCnts_0, %c0_i64 {sv.namehint = "_rdata_T_512"} : i64
    %899 = comb.mux bin %736, %REG_13, %c0_i64 {sv.namehint = "_rdata_T_513"} : i64
    %900 = comb.mux bin %737, %498, %c0_i64 {sv.namehint = "_rdata_T_514"} : i64
    %901 = comb.mux bin %738, %505, %c0_i64 {sv.namehint = "_rdata_T_515"} : i64
    %902 = comb.mux bin %739, %perfEvents_14, %c0_i64 {sv.namehint = "_rdata_T_516"} : i64
    %903 = comb.mux bin %740, %REG_19, %c0_i64 {sv.namehint = "_rdata_T_517"} : i64
    %904 = comb.mux bin %741, %medeleg, %c0_i64 {sv.namehint = "_rdata_T_518"} : i64
    %905 = comb.mux bin %742, %REG_8, %c0_i64 {sv.namehint = "_rdata_T_519"} : i64
    %906 = comb.mux bin %743, %506, %c0_i64 {sv.namehint = "_rdata_T_520"} : i64
    %907 = comb.mux bin %744, %perfCnts_10, %c0_i64 {sv.namehint = "_rdata_T_521"} : i64
    %908 = comb.mux bin %745, %513, %c0_i64 {sv.namehint = "_rdata_T_522"} : i64
    %909 = comb.mux bin %746, %REG_21, %c0_i64 {sv.namehint = "_rdata_T_523"} : i64
    %910 = comb.mux bin %747, %514, %c0_i64 {sv.namehint = "_rdata_T_524"} : i64
    %911 = comb.mux bin %748, %mcause, %c0_i64 {sv.namehint = "_rdata_T_525"} : i64
    %912 = comb.mux bin %749, %perfEvents_3, %c0_i64 {sv.namehint = "_rdata_T_526"} : i64
    %913 = comb.mux bin %750, %perfEvents_18, %c0_i64 {sv.namehint = "_rdata_T_527"} : i64
    %914 = comb.mux bin %751, %perfCnts_14, %c0_i64 {sv.namehint = "_rdata_T_528"} : i64
    %915 = comb.mux bin %752, %521, %c0_i64 {sv.namehint = "_rdata_T_529"} : i64
    %916 = comb.mux bin %753, %mcounteren, %c0_i64 {sv.namehint = "_rdata_T_530"} : i64
    %917 = comb.mux bin %754, %528, %c0_i64 {sv.namehint = "_rdata_T_531"} : i64
    %918 = comb.mux bin %755, %529, %c0_i5 {sv.namehint = "_rdata_T_532"} : i5
    %919 = comb.mux bin %757, %perfEvents_7, %c0_i64 {sv.namehint = "_rdata_T_534"} : i64
    %920 = comb.mux bin %758, %sdsid, %c0_i64 {sv.namehint = "_rdata_T_535"} : i64
    %921 = comb.mux bin %759, %536, %c0_i64 {sv.namehint = "_rdata_T_536"} : i64
    %922 = comb.mux bin %760, %543, %c0_i64 {sv.namehint = "_rdata_T_537"} : i64
    %923 = comb.mux bin %761, %perfEvents_22, %c0_i64 {sv.namehint = "_rdata_T_538"} : i64
    %924 = comb.mux bin %762, %550, %c0_i64 {sv.namehint = "_rdata_T_539"} : i64
    %925 = comb.mux bin %763, %553, %c0_i64 {sv.namehint = "_rdata_T_540"} : i64
    %926 = comb.mux bin %764, %perfEvents_17, %c0_i64 {sv.namehint = "_rdata_T_541"} : i64
    %927 = comb.mux bin %765, %REG_15, %c0_i64 {sv.namehint = "_rdata_T_542"} : i64
    %928 = comb.mux bin %766, %perfEvents_12, %c0_i64 {sv.namehint = "_rdata_T_543"} : i64
    %929 = comb.mux bin %767, %sfetchctl, %c0_i64 {sv.namehint = "_rdata_T_544"} : i64
    %930 = comb.mux bin %768, %554, %c0_i64 {sv.namehint = "_rdata_T_545"} : i64
    %931 = comb.mux bin %769, %perfEvents_27, %c0_i64 {sv.namehint = "_rdata_T_546"} : i64
    %932 = comb.mux bin %770, %557, %c0_i64 {sv.namehint = "_rdata_T_547"} : i64
    %933 = comb.mux bin %771, %perfCnts_7, %c0_i64 {sv.namehint = "_rdata_T_548"} : i64
    %934 = comb.mux bin %772, %perfCnts_1, %c0_i64 {sv.namehint = "_rdata_T_549"} : i64
    %935 = comb.mux bin %773, %perfCnts_21, %c0_i64 {sv.namehint = "_rdata_T_550"} : i64
    %936 = comb.mux bin %774, %564, %c0_i64 {sv.namehint = "_rdata_T_551"} : i64
    %937 = comb.mux bin %775, %569, %c0_i64 {sv.namehint = "_rdata_T_552"} : i64
    %938 = comb.mux bin %776, %perfCnts_22, %c0_i64 {sv.namehint = "_rdata_T_553"} : i64
    %939 = comb.mux bin %777, %dscratch, %c0_i64 {sv.namehint = "_rdata_T_554"} : i64
    %940 = comb.mux bin %778, %570, %c0_i64 {sv.namehint = "_rdata_T_555"} : i64
    %941 = comb.mux bin %779, %REG_18, %c0_i64 {sv.namehint = "_rdata_T_556"} : i64
    %942 = comb.mux bin %780, %perfCnts_11, %c0_i64 {sv.namehint = "_rdata_T_557"} : i64
    %943 = comb.mux bin %781, %REG_3, %c0_i64 {sv.namehint = "_rdata_T_558"} : i64
    %944 = comb.mux bin %782, %perfCnts_17, %c0_i64 {sv.namehint = "_rdata_T_559"} : i64
    %945 = comb.mux bin %783, %perfCnts_26, %c0_i64 {sv.namehint = "_rdata_T_560"} : i64
    %946 = comb.mux bin %784, %577, %c0_i64 {sv.namehint = "_rdata_T_561"} : i64
    %947 = comb.mux bin %785, %cfgMerged_1_0, %c0_i64 {sv.namehint = "_rdata_T_562"} : i64
    %948 = comb.mux bin %786, %578, %c0_i3 {sv.namehint = "_rdata_T_563"} : i3
    %949 = comb.mux bin %787, %perfEvents_2, %c0_i64 {sv.namehint = "_rdata_T_564"} : i64
    %950 = comb.mux bin %788, %585, %c0_i64 {sv.namehint = "_rdata_T_565"} : i64
    %951 = comb.mux bin %789, %586, %c0_i64 {sv.namehint = "_rdata_T_566"} : i64
    %952 = comb.mux bin %790, %593, %c0_i64 {sv.namehint = "_rdata_T_567"} : i64
    %953 = comb.mux bin %791, %600, %c0_i64 {sv.namehint = "_rdata_T_568"} : i64
    %954 = comb.mux bin %792, %perfEvents_21, %c0_i64 {sv.namehint = "_rdata_T_569"} : i64
    %955 = comb.mux bin %793, %REG_11, %c0_i64 {sv.namehint = "_rdata_T_570"} : i64
    %956 = comb.mux bin %794, %perfEvents_16, %c0_i64 {sv.namehint = "_rdata_T_571"} : i64
    %957 = comb.mux bin %795, %mie, %c0_i64 {sv.namehint = "_rdata_T_572"} : i64
    %958 = comb.mux bin %796, %perfEvents_23, %c0_i64 {sv.namehint = "_rdata_T_573"} : i64
    %959 = comb.mux bin %797, %607, %c0_i64 {sv.namehint = "_rdata_T_574"} : i64
    %960 = comb.mux bin %798, %REG_16, %c0_i64 {sv.namehint = "_rdata_T_575"} : i64
    %961 = comb.mux bin %799, %perfCnts_8, %c0_i64 {sv.namehint = "_rdata_T_576"} : i64
    %962 = comb.mux bin %800, %614, %c0_i64 {sv.namehint = "_rdata_T_577"} : i64
    %963 = comb.mux bin %801, %perfEvents_1, %c0_i64 {sv.namehint = "_rdata_T_578"} : i64
    %964 = comb.mux bin %802, %621, %c0_i64 {sv.namehint = "_rdata_T_579"} : i64
    %965 = comb.mux bin %803, %perfEvents_28, %c0_i64 {sv.namehint = "_rdata_T_580"} : i64
    %966 = comb.mux bin %804, %REG_20, %c0_i64 {sv.namehint = "_rdata_T_581"} : i64
    %967 = comb.mux bin %805, %perfCnts_20, %c0_i64 {sv.namehint = "_rdata_T_582"} : i64
    %968 = comb.mux bin %806, %dpc, %c0_i64 {sv.namehint = "_rdata_T_583"} : i64
    %969 = comb.mux bin %807, %perfCnts_5, %c0_i64 {sv.namehint = "_rdata_T_584"} : i64
    %970 = comb.mux bin %808, %perfEvents_8, %c0_i64 {sv.namehint = "_rdata_T_585"} : i64
    %971 = comb.mux bin %809, %perfEvents_13, %c0_i64 {sv.namehint = "_rdata_T_586"} : i64
    %972 = comb.mux bin %810, %c-9223372036853460691_i64, %c0_i64 {sv.namehint = "_rdata_T_587"} : i64
    %973 = comb.mux bin %812, %stval, %c0_i64 {sv.namehint = "_rdata_T_589"} : i64
    %974 = comb.mux bin %813, %628, %c0_i64 {sv.namehint = "_rdata_T_590"} : i64
    %975 = comb.mux bin %814, %perfCnts_23, %c0_i64 {sv.namehint = "_rdata_T_591"} : i64
    %976 = comb.mux bin %815, %629, %c0_i64 {sv.namehint = "_rdata_T_592"} : i64
    %977 = comb.mux bin %816, %slvpredctl, %c0_i64 {sv.namehint = "_rdata_T_593"} : i64
    %978 = comb.mux bin %817, %636, %c0_i64 {sv.namehint = "_rdata_T_594"} : i64
    %979 = comb.mux bin %818, %REG_2, %c0_i64 {sv.namehint = "_rdata_T_595"} : i64
    %980 = comb.mux bin %819, %fcsr, %c0_i64 {sv.namehint = "_rdata_T_596"} : i64
    %981 = comb.mux bin %820, %REG_9, %c0_i64 {sv.namehint = "_rdata_T_597"} : i64
    %982 = comb.mux bin %821, %mstatus, %c0_i64 {sv.namehint = "_rdata_T_598"} : i64
    %983 = comb.mux bin %822, %perfEvents_24, %c0_i64 {sv.namehint = "_rdata_T_599"} : i64
    %984 = comb.mux bin %823, %perfCnts_16, %c0_i64 {sv.namehint = "_rdata_T_600"} : i64
    %985 = comb.mux bin %824, %643, %c0_i64 {sv.namehint = "_rdata_T_601"} : i64
    %986 = comb.mux bin %825, %mcycle, %c0_i64 {sv.namehint = "_rdata_T_602"} : i64
    %987 = comb.mux bin %826, %650, %c0_i64 {sv.namehint = "_rdata_T_603"} : i64
    %988 = comb.mux bin %827, %perfEvents_9, %c0_i64 {sv.namehint = "_rdata_T_604"} : i64
    %989 = comb.mux bin %828, %sbpctl, %c0_i64 {sv.namehint = "_rdata_T_605"} : i64
    %990 = comb.mux bin %829, %perfCnts_27, %c0_i64 {sv.namehint = "_rdata_T_606"} : i64
    %991 = comb.mux bin %830, %perfEvents_20, %c0_i64 {sv.namehint = "_rdata_T_607"} : i64
    %992 = comb.mux bin %430, %651, %c0_i64 {sv.namehint = "_rdata_T_608"} : i64
    %993 = comb.mux bin %831, %658, %c0_i64 {sv.namehint = "_rdata_T_609"} : i64
    %994 = comb.mux bin %832, %perfCnts_2, %c0_i64 {sv.namehint = "_rdata_T_610"} : i64
    %995 = comb.mux bin %833, %REG_5, %c0_i64 {sv.namehint = "_rdata_T_611"} : i64
    %996 = comb.mux bin %834, %perfCnts_12, %c0_i64 {sv.namehint = "_rdata_T_612"} : i64
    %997 = comb.mux bin %835, %665, %c0_i64 {sv.namehint = "_rdata_T_613"} : i64
    %998 = comb.mux bin %836, %perfEvents_5, %c0_i64 {sv.namehint = "_rdata_T_614"} : i64
    %999 = comb.mux bin %837, %perfCnts_19, %c0_i64 {sv.namehint = "_rdata_T_615"} : i64
    %1000 = comb.mux bin %838, %perfCnts_24, %c0_i64 {sv.namehint = "_rdata_T_616"} : i64
    %1001 = comb.mux bin %839, %REG_10, %c0_i64 {sv.namehint = "_rdata_T_617"} : i64
    %1002 = comb.mux bin %840, %minstret, %c0_i64 {sv.namehint = "_rdata_T_618"} : i64
    %1003 = comb.mux bin %841, %perfCnts_9, %c0_i64 {sv.namehint = "_rdata_T_619"} : i64
    %1004 = comb.mux bin %842, %mideleg, %c0_i64 {sv.namehint = "_rdata_T_620"} : i64
    %1005 = comb.mux bin %843, %672, %c0_i64 {sv.namehint = "_rdata_T_621"} : i64
    %1006 = comb.mux bin %844, %perfEvents_10, %c0_i64 {sv.namehint = "_rdata_T_622"} : i64
    %1007 = comb.mux bin %845, %srnctl, %c0_i64 {sv.namehint = "_rdata_T_623"} : i64
    %1008 = comb.mux bin %846, %REG_17, %c0_i64 {sv.namehint = "_rdata_T_624"} : i64
    %1009 = comb.mux bin %847, %679, %c0_i64 {sv.namehint = "_rdata_T_625"} : i64
    %1010 = comb.mux bin %848, %perfCnts_4, %c0_i64 {sv.namehint = "_rdata_T_626"} : i64
    %1011 = comb.mux bin %849, %686, %c0_i64 {sv.namehint = "_rdata_T_627"} : i64
    %1012 = comb.mux bin %851, %REG_12, %c0_i64 {sv.namehint = "_rdata_T_629"} : i64
    %1013 = comb.mux bin %852, %mscratch, %c0_i64 {sv.namehint = "_rdata_T_630"} : i64
    %1014 = comb.mux bin %853, %693, %c0_i64 {sv.namehint = "_rdata_T_631"} : i64
    %1015 = comb.mux bin %854, %mcountinhibit, %c0_i64 {sv.namehint = "_rdata_T_632"} : i64
    %1016 = comb.mux bin %855, %700, %c0_i64 {sv.namehint = "_rdata_T_633"} : i64
    %1017 = comb.mux bin %856, %tControlPhy, %c0_i64 {sv.namehint = "_rdata_T_634"} : i64
    %1018 = comb.mux bin %857, %mhartid, %c0_i64 {sv.namehint = "_rdata_T_635"} : i64
    %1019 = comb.mux bin %858, %701, %c0_i64 {sv.namehint = "_rdata_T_636"} : i64
    %1020 = comb.mux bin %859, %perfEvents_15, %c0_i64 {sv.namehint = "_rdata_T_637"} : i64
    %1021 = comb.mux bin %860, %cfgMerged_1_1, %c0_i64 {sv.namehint = "_rdata_T_638"} : i64
    %1022 = comb.mux bin %861, %REG_4, %c0_i64 {sv.namehint = "_rdata_T_639"} : i64
    %1023 = comb.mux bin %862, %708, %c0_i64 {sv.namehint = "_rdata_T_640"} : i64
    %1024 = comb.mux bin %863, %mtval, %c0_i64 {sv.namehint = "_rdata_T_641"} : i64
    %1025 = comb.mux bin %864, %scounteren, %c0_i64 {sv.namehint = "_rdata_T_642"} : i64
    %1026 = comb.mux bin %865, %REG_7, %c0_i64 {sv.namehint = "_rdata_T_643"} : i64
    %1027 = comb.mux bin %866, %perfEvents_4, %c0_i64 {sv.namehint = "_rdata_T_644"} : i64
    %1028 = comb.mux bin %867, %perfEvents_25, %c0_i64 {sv.namehint = "_rdata_T_645"} : i64
    %1029 = comb.mux bin %868, %spfctl, %c0_i64 {sv.namehint = "_rdata_T_646"} : i64
    %1030 = comb.mux bin %869, %715, %c0_i64 {sv.namehint = "_rdata_T_647"} : i64
    %1031 = comb.mux bin %870, %cfgMerged_0, %c0_i64 {sv.namehint = "_rdata_T_648"} : i64
    %1032 = comb.mux bin %871, %perfCnts_28, %c0_i64 {sv.namehint = "_rdata_T_649"} : i64
    %1033 = comb.mux bin %872, %perfEvents_19, %c0_i64 {sv.namehint = "_rdata_T_650"} : i64
    %1034 = comb.mux bin %873, %scause, %c0_i64 {sv.namehint = "_rdata_T_651"} : i64
    %1035 = comb.mux bin %874, %perfEvents_0, %c0_i64 {sv.namehint = "_rdata_T_652"} : i64
    %1036 = comb.mux bin %875, %perfCnts_13, %c0_i64 {sv.namehint = "_rdata_T_653"} : i64
    %1037 = comb.mux bin %876, %REG_14, %c0_i64 {sv.namehint = "_rdata_T_654"} : i64
    %1038 = comb.mux bin %877, %perfCnts_15, %c0_i64 {sv.namehint = "_rdata_T_655"} : i64
    %1039 = comb.or bin %878, %879, %880, %881, %882, %883, %884, %885, %886, %887, %888, %889, %890, %891, %892, %893, %894, %895, %896, %897, %898, %899, %900, %901, %902, %903, %904, %905, %906, %907, %908, %909, %910, %911, %912, %913, %914, %915, %916, %917 {sv.namehint = "_rdata_T_694"} : i64
    %1040 = comb.extract %1039 from 5 : (i64) -> i59
    %1041 = comb.extract %1039 from 0 : (i64) -> i5
    %1042 = comb.or bin %1041, %918 : i5
    %1043 = comb.concat %1040, %1042 {sv.namehint = "_rdata_T_695"} : i59, i5
    %1044 = comb.or bin %1043, %919, %920, %921, %922, %923, %924, %925, %926, %927, %928, %929, %930, %931, %932, %933, %934, %935, %936, %937, %938, %939, %940, %941, %942, %943, %944, %945, %946, %947 {sv.namehint = "_rdata_T_725"} : i64
    %1045 = comb.extract %1044 from 3 : (i64) -> i61
    %1046 = comb.extract %1044 from 0 : (i64) -> i3
    %1047 = comb.or bin %1046, %948 : i3
    %1048 = comb.concat %1045, %1047 {sv.namehint = "_rdata_T_726"} : i61, i3
    %1049 = comb.or bin %1048, %949, %950, %951, %952, %953, %954, %955, %956, %957, %958, %959, %960, %961, %962, %963, %964, %965, %966, %967, %968, %969, %970, %971, %972, %973, %974, %975, %976, %977, %978, %979, %980, %981, %982, %983, %984, %985, %986, %987, %988, %989, %990, %991, %992, %993, %994, %995, %996, %997, %998, %999, %1000, %1001, %1002, %1003, %1004, %1005, %1006, %1007, %1008, %1009, %1010, %1011, %1012, %1013, %1014, %1015, %1016, %1017, %1018, %1019, %1020, %1021, %1022, %1023, %1024, %1025, %1026, %1027, %1028, %1029, %1030, %1031, %1032, %1033, %1034, %1035, %1036, %1037, %1038 {sv.namehint = "_rdata_WIRE"} : i64
    %wdata_reg = seq.firreg %1050 clock %clock {sv.namehint = "_fcsr_WIRE_3"} : i64
    %1050 = comb.mux bin %469, %423, %wdata_reg : i64
    %1051 = comb.and bin %469, %716 {sv.namehint = "_wen_reg_T_1"} : i1
    %wen_reg = seq.firreg %1051 clock %clock : i1
    %1052 = comb.mux bin %wen_reg, %wdata_reg, %250 : i64
    %1053 = comb.and bin %469, %717 {sv.namehint = "_wen_reg_T_3"} : i1
    %wen_reg_1 = seq.firreg %1053 clock %clock : i1
    %1054 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_6_T"} : i64
    %1055 = comb.and bin %perfEvents_6, %c540432780724273920_i64 {sv.namehint = "_perfEvents_6_T_2"} : i64
    %1056 = comb.or bin %1054, %1055 {sv.namehint = "_perfEvents_6_T_3"} : i64
    %1057 = comb.mux bin %wen_reg_1, %1056, %perfEvents_6 : i64
    %1058 = comb.and bin %469, %718 {sv.namehint = "_wen_reg_T_5"} : i1
    %wen_reg_2 = seq.firreg %1058 clock %clock : i1
    %1059 = comb.icmp bin eq %89, %c1_i2 {sv.namehint = "_addr_3_T_4"} : i2
    %1060 = comb.and bin %90, %1059 {sv.namehint = "_addr_3_T_5"} : i1
    %1061 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1062 = comb.xor %wen_reg_2, %true : i1
    %1063 = comb.or %1062, %88, %1060 : i1
    %1064 = comb.mux bin %1063, %addr_2_3, %1061 : i34
    %1065 = comb.and bin %469, %721 {sv.namehint = "_wen_reg_T_7"} : i1
    %wen_reg_3 = seq.firreg %1065 clock %clock : i1
    %1066 = comb.mux bin %wen_reg_3, %wdata_reg, %340 : i64
    %1067 = comb.and bin %469, %722 {sv.namehint = "_wen_reg_T_9"} : i1
    %wen_reg_4 = seq.firreg %1067 clock %clock : i1
    %1068 = comb.mux bin %wen_reg_4, %wdata_reg, %dscratch1 : i64
    %1069 = comb.and bin %469, %723 {sv.namehint = "_wen_reg_T_11"} : i1
    %wen_reg_5 = seq.firreg %1069 clock %clock : i1
    %1070 = comb.mux bin %wen_reg_5, %wdata_reg, %REG_22 : i64
    %1071 = comb.and bin %469, %724 {sv.namehint = "_wen_reg_T_13"} : i1
    %wen_reg_6 = seq.firreg %1071 clock %clock : i1
    %1072 = comb.mux bin %wen_reg_6, %wdata_reg, %REG_6 : i64
    %1073 = comb.and bin %469, %440 {sv.namehint = "_wen_reg_T_15"} : i1
    %wen_reg_7 = seq.firreg %1073 clock %clock : i1
    %1074 = comb.and bin %wdata_reg, %c-8070468124417196033_i64 {sv.namehint = "_satp_T"} : i64
    %1075 = comb.and bin %satp, %c8070468124417196032_i64 {sv.namehint = "_satp_T_2"} : i64
    %1076 = comb.or bin %1074, %1075 {sv.namehint = "_satp_T_3"} : i64
    %1077 = comb.mux bin %wen_reg_7, %1076, %satp : i64
    %1078 = comb.and bin %469, %725 {sv.namehint = "_wen_reg_T_17"} : i1
    %wen_reg_8 = seq.firreg %1078 clock %clock : i1
    %1079 = comb.icmp bin eq %97, %c1_i2 {sv.namehint = "_addr_7_T_4"} : i2
    %1080 = comb.and bin %98, %1079 {sv.namehint = "_addr_7_T_5"} : i1
    %1081 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1082 = comb.xor %wen_reg_8, %true : i1
    %1083 = comb.or %1082, %96, %1080 : i1
    %1084 = comb.mux bin %1083, %addr_2_7, %1081 : i34
    %1085 = comb.and bin %469, %726 {sv.namehint = "_wen_reg_T_19"} : i1
    %wen_reg_9 = seq.firreg %1085 clock %clock : i1
    %1086 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_11_T"} : i64
    %1087 = comb.and bin %perfEvents_11, %c540432780724273920_i64 {sv.namehint = "_perfEvents_11_T_2"} : i64
    %1088 = comb.or bin %1086, %1087 {sv.namehint = "_perfEvents_11_T_3"} : i64
    %1089 = comb.mux bin %wen_reg_9, %1088, %perfEvents_11 : i64
    %1090 = comb.and bin %469, %727 {sv.namehint = "_wen_reg_T_21"} : i1
    %wen_reg_10 = seq.firreg %1090 clock %clock : i1
    %1091 = comb.icmp bin eq %54, %c1_i2 {sv.namehint = "_addr_1_T_4"} : i2
    %1092 = comb.and bin %55, %1091 {sv.namehint = "_addr_1_T_5"} : i1
    %1093 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1094 = comb.xor %wen_reg_10, %true : i1
    %1095 = comb.or %1094, %53, %1092 : i1
    %1096 = comb.mux bin %1095, %addr_1_1, %1093 : i34
    %1097 = comb.and bin %469, %728 {sv.namehint = "_wen_reg_T_23"} : i1
    %wen_reg_11 = seq.firreg %1097 clock %clock : i1
    %1098 = comb.extract %wdata_reg from 0 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_r"} : (i64) -> i1
    %1099 = comb.extract %wdata_reg from 1 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_w"} : (i64) -> i1
    %1100 = comb.extract %wdata_reg from 2 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_x"} : (i64) -> i1
    %1101 = comb.extract %wdata_reg from 3 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_a"} : (i64) -> i2
    %1102 = comb.extract %wdata_reg from 5 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_atomic"} : (i64) -> i1
    %1103 = comb.extract %wdata_reg from 6 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_c"} : (i64) -> i1
    %1104 = comb.extract %wdata_reg from 7 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_l"} : (i64) -> i1
    %1105 = comb.extract %cfgMerged_1 from 0 {sv.namehint = "cfgMerged_1_cfg_old_tmp_r"} : (i64) -> i1
    %1106 = comb.extract %cfgMerged_1 from 1 {sv.namehint = "cfgMerged_1_cfg_old_tmp_w"} : (i64) -> i1
    %1107 = comb.extract %cfgMerged_1 from 2 {sv.namehint = "cfgMerged_1_cfg_old_tmp_x"} : (i64) -> i1
    %1108 = comb.extract %cfgMerged_1 from 3 {sv.namehint = "cfgMerged_1_cfg_old_tmp_a"} : (i64) -> i2
    %1109 = comb.extract %cfgMerged_1 from 5 {sv.namehint = "cfgMerged_1_cfg_old_tmp_atomic"} : (i64) -> i1
    %1110 = comb.extract %cfgMerged_1 from 6 {sv.namehint = "cfgMerged_1_cfg_old_tmp_c"} : (i64) -> i1
    %1111 = comb.extract %cfgMerged_1 from 7 {sv.namehint = "cfgMerged_1_cfg_old_tmp_l"} : (i64) -> i1
    %1112 = comb.mux bin %1111, %1111, %1104 {sv.namehint = "cfgMerged_1_cfgVec_0_l"} : i1
    %1113 = comb.mux bin %1111, %1110, %1103 {sv.namehint = "cfgMerged_1_cfgVec_0_c"} : i1
    %1114 = comb.mux bin %1111, %1109, %1102 {sv.namehint = "cfgMerged_1_cfgVec_0_atomic"} : i1
    %1115 = comb.mux bin %1111, %1107, %1100 {sv.namehint = "cfgMerged_1_cfgVec_0_x"} : i1
    %1116 = comb.mux bin %1111, %1105, %1098 {sv.namehint = "cfgMerged_1_cfgVec_0_r"} : i1
    %1117 = comb.and bin %1099, %1098 {sv.namehint = "_cfgMerged_1_cfgVec_0_w_T"} : i1
    %1118 = comb.mux bin %1111, %1106, %1117 {sv.namehint = "cfgMerged_1_cfgVec_0_w"} : i1
    %1119 = comb.extract %wdata_reg from 4 {sv.namehint = "_cfgMerged_1_cfgVec_0_a_T"} : (i64) -> i1
    %1120 = comb.icmp bin ne %1101, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_0_a_T_1"} : i2
    %1121 = comb.concat %1119, %1120 {sv.namehint = "_cfgMerged_1_cfgVec_0_a_T_2"} : i1, i1
    %1122 = comb.mux bin %1111, %1108, %1121 {sv.namehint = "cfgMerged_1_cfgVec_0_a"} : i2
    %1123 = comb.extract %wdata_reg from 8 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_1_r"} : (i64) -> i1
    %1124 = comb.extract %wdata_reg from 9 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_1_w"} : (i64) -> i1
    %1125 = comb.extract %wdata_reg from 10 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_1_x"} : (i64) -> i1
    %1126 = comb.extract %wdata_reg from 11 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_1_a"} : (i64) -> i2
    %1127 = comb.extract %wdata_reg from 13 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_1_atomic"} : (i64) -> i1
    %1128 = comb.extract %wdata_reg from 14 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_1_c"} : (i64) -> i1
    %1129 = comb.extract %wdata_reg from 15 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_1_l"} : (i64) -> i1
    %1130 = comb.extract %cfgMerged_1 from 8 {sv.namehint = "cfgMerged_1_cfg_old_tmp_1_r"} : (i64) -> i1
    %1131 = comb.extract %cfgMerged_1 from 9 {sv.namehint = "cfgMerged_1_cfg_old_tmp_1_w"} : (i64) -> i1
    %1132 = comb.extract %cfgMerged_1 from 10 {sv.namehint = "cfgMerged_1_cfg_old_tmp_1_x"} : (i64) -> i1
    %1133 = comb.extract %cfgMerged_1 from 11 {sv.namehint = "cfgMerged_1_cfg_old_tmp_1_a"} : (i64) -> i2
    %1134 = comb.extract %cfgMerged_1 from 13 {sv.namehint = "cfgMerged_1_cfg_old_tmp_1_atomic"} : (i64) -> i1
    %1135 = comb.extract %cfgMerged_1 from 14 {sv.namehint = "cfgMerged_1_cfg_old_tmp_1_c"} : (i64) -> i1
    %1136 = comb.extract %cfgMerged_1 from 15 {sv.namehint = "cfgMerged_1_cfg_old_tmp_1_l"} : (i64) -> i1
    %1137 = comb.mux bin %1136, %1136, %1129 {sv.namehint = "cfgMerged_1_cfgVec_1_l"} : i1
    %1138 = comb.mux bin %1136, %1135, %1128 {sv.namehint = "cfgMerged_1_cfgVec_1_c"} : i1
    %1139 = comb.mux bin %1136, %1134, %1127 {sv.namehint = "cfgMerged_1_cfgVec_1_atomic"} : i1
    %1140 = comb.mux bin %1136, %1132, %1125 {sv.namehint = "cfgMerged_1_cfgVec_1_x"} : i1
    %1141 = comb.mux bin %1136, %1130, %1123 {sv.namehint = "cfgMerged_1_cfgVec_1_r"} : i1
    %1142 = comb.and bin %1124, %1123 {sv.namehint = "_cfgMerged_1_cfgVec_1_w_T"} : i1
    %1143 = comb.mux bin %1136, %1131, %1142 {sv.namehint = "cfgMerged_1_cfgVec_1_w"} : i1
    %1144 = comb.extract %wdata_reg from 12 {sv.namehint = "_cfgMerged_1_cfgVec_1_a_T"} : (i64) -> i1
    %1145 = comb.icmp bin ne %1126, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_1_a_T_1"} : i2
    %1146 = comb.concat %1144, %1145 {sv.namehint = "_cfgMerged_1_cfgVec_1_a_T_2"} : i1, i1
    %1147 = comb.mux bin %1136, %1133, %1146 {sv.namehint = "cfgMerged_1_cfgVec_1_a"} : i2
    %1148 = comb.extract %wdata_reg from 16 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_2_r"} : (i64) -> i1
    %1149 = comb.extract %wdata_reg from 17 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_2_w"} : (i64) -> i1
    %1150 = comb.extract %wdata_reg from 18 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_2_x"} : (i64) -> i1
    %1151 = comb.extract %wdata_reg from 19 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_2_a"} : (i64) -> i2
    %1152 = comb.extract %wdata_reg from 21 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_2_atomic"} : (i64) -> i1
    %1153 = comb.extract %wdata_reg from 22 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_2_c"} : (i64) -> i1
    %1154 = comb.extract %wdata_reg from 23 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_2_l"} : (i64) -> i1
    %1155 = comb.extract %cfgMerged_1 from 16 {sv.namehint = "cfgMerged_1_cfg_old_tmp_2_r"} : (i64) -> i1
    %1156 = comb.extract %cfgMerged_1 from 17 {sv.namehint = "cfgMerged_1_cfg_old_tmp_2_w"} : (i64) -> i1
    %1157 = comb.extract %cfgMerged_1 from 18 {sv.namehint = "cfgMerged_1_cfg_old_tmp_2_x"} : (i64) -> i1
    %1158 = comb.extract %cfgMerged_1 from 19 {sv.namehint = "cfgMerged_1_cfg_old_tmp_2_a"} : (i64) -> i2
    %1159 = comb.extract %cfgMerged_1 from 21 {sv.namehint = "cfgMerged_1_cfg_old_tmp_2_atomic"} : (i64) -> i1
    %1160 = comb.extract %cfgMerged_1 from 22 {sv.namehint = "cfgMerged_1_cfg_old_tmp_2_c"} : (i64) -> i1
    %1161 = comb.extract %cfgMerged_1 from 23 {sv.namehint = "cfgMerged_1_cfg_old_tmp_2_l"} : (i64) -> i1
    %1162 = comb.mux bin %1161, %1161, %1154 {sv.namehint = "cfgMerged_1_cfgVec_2_l"} : i1
    %1163 = comb.mux bin %1161, %1160, %1153 {sv.namehint = "cfgMerged_1_cfgVec_2_c"} : i1
    %1164 = comb.mux bin %1161, %1159, %1152 {sv.namehint = "cfgMerged_1_cfgVec_2_atomic"} : i1
    %1165 = comb.mux bin %1161, %1157, %1150 {sv.namehint = "cfgMerged_1_cfgVec_2_x"} : i1
    %1166 = comb.mux bin %1161, %1155, %1148 {sv.namehint = "cfgMerged_1_cfgVec_2_r"} : i1
    %1167 = comb.and bin %1149, %1148 {sv.namehint = "_cfgMerged_1_cfgVec_2_w_T"} : i1
    %1168 = comb.mux bin %1161, %1156, %1167 {sv.namehint = "cfgMerged_1_cfgVec_2_w"} : i1
    %1169 = comb.extract %wdata_reg from 20 {sv.namehint = "_cfgMerged_1_cfgVec_2_a_T"} : (i64) -> i1
    %1170 = comb.icmp bin ne %1151, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_2_a_T_1"} : i2
    %1171 = comb.concat %1169, %1170 {sv.namehint = "_cfgMerged_1_cfgVec_2_a_T_2"} : i1, i1
    %1172 = comb.mux bin %1161, %1158, %1171 {sv.namehint = "cfgMerged_1_cfgVec_2_a"} : i2
    %1173 = comb.extract %wdata_reg from 24 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_3_r"} : (i64) -> i1
    %1174 = comb.extract %wdata_reg from 25 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_3_w"} : (i64) -> i1
    %1175 = comb.extract %wdata_reg from 26 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_3_x"} : (i64) -> i1
    %1176 = comb.extract %wdata_reg from 27 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_3_a"} : (i64) -> i2
    %1177 = comb.extract %wdata_reg from 29 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_3_atomic"} : (i64) -> i1
    %1178 = comb.extract %wdata_reg from 30 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_3_c"} : (i64) -> i1
    %1179 = comb.extract %wdata_reg from 31 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_3_l"} : (i64) -> i1
    %1180 = comb.extract %cfgMerged_1 from 24 {sv.namehint = "cfgMerged_1_cfg_old_tmp_3_r"} : (i64) -> i1
    %1181 = comb.extract %cfgMerged_1 from 25 {sv.namehint = "cfgMerged_1_cfg_old_tmp_3_w"} : (i64) -> i1
    %1182 = comb.extract %cfgMerged_1 from 26 {sv.namehint = "cfgMerged_1_cfg_old_tmp_3_x"} : (i64) -> i1
    %1183 = comb.extract %cfgMerged_1 from 27 {sv.namehint = "cfgMerged_1_cfg_old_tmp_3_a"} : (i64) -> i2
    %1184 = comb.extract %cfgMerged_1 from 29 {sv.namehint = "cfgMerged_1_cfg_old_tmp_3_atomic"} : (i64) -> i1
    %1185 = comb.extract %cfgMerged_1 from 30 {sv.namehint = "cfgMerged_1_cfg_old_tmp_3_c"} : (i64) -> i1
    %1186 = comb.extract %cfgMerged_1 from 31 {sv.namehint = "cfgMerged_1_cfg_old_tmp_3_l"} : (i64) -> i1
    %1187 = comb.mux bin %1186, %1186, %1179 {sv.namehint = "cfgMerged_1_cfgVec_3_l"} : i1
    %1188 = comb.mux bin %1186, %1185, %1178 {sv.namehint = "cfgMerged_1_cfgVec_3_c"} : i1
    %1189 = comb.mux bin %1186, %1184, %1177 {sv.namehint = "cfgMerged_1_cfgVec_3_atomic"} : i1
    %1190 = comb.mux bin %1186, %1182, %1175 {sv.namehint = "cfgMerged_1_cfgVec_3_x"} : i1
    %1191 = comb.mux bin %1186, %1180, %1173 {sv.namehint = "cfgMerged_1_cfgVec_3_r"} : i1
    %1192 = comb.and bin %1174, %1173 {sv.namehint = "_cfgMerged_1_cfgVec_3_w_T"} : i1
    %1193 = comb.mux bin %1186, %1181, %1192 {sv.namehint = "cfgMerged_1_cfgVec_3_w"} : i1
    %1194 = comb.extract %wdata_reg from 28 {sv.namehint = "_cfgMerged_1_cfgVec_3_a_T"} : (i64) -> i1
    %1195 = comb.icmp bin ne %1176, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_3_a_T_1"} : i2
    %1196 = comb.concat %1194, %1195 {sv.namehint = "_cfgMerged_1_cfgVec_3_a_T_2"} : i1, i1
    %1197 = comb.mux bin %1186, %1183, %1196 {sv.namehint = "cfgMerged_1_cfgVec_3_a"} : i2
    %1198 = comb.extract %wdata_reg from 32 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_4_r"} : (i64) -> i1
    %1199 = comb.extract %wdata_reg from 33 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_4_w"} : (i64) -> i1
    %1200 = comb.extract %wdata_reg from 34 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_4_x"} : (i64) -> i1
    %1201 = comb.extract %wdata_reg from 35 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_4_a"} : (i64) -> i2
    %1202 = comb.extract %wdata_reg from 37 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_4_atomic"} : (i64) -> i1
    %1203 = comb.extract %wdata_reg from 38 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_4_c"} : (i64) -> i1
    %1204 = comb.extract %wdata_reg from 39 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_4_l"} : (i64) -> i1
    %1205 = comb.extract %cfgMerged_1 from 32 {sv.namehint = "cfgMerged_1_cfg_old_tmp_4_r"} : (i64) -> i1
    %1206 = comb.extract %cfgMerged_1 from 33 {sv.namehint = "cfgMerged_1_cfg_old_tmp_4_w"} : (i64) -> i1
    %1207 = comb.extract %cfgMerged_1 from 34 {sv.namehint = "cfgMerged_1_cfg_old_tmp_4_x"} : (i64) -> i1
    %1208 = comb.extract %cfgMerged_1 from 35 {sv.namehint = "cfgMerged_1_cfg_old_tmp_4_a"} : (i64) -> i2
    %1209 = comb.extract %cfgMerged_1 from 37 {sv.namehint = "cfgMerged_1_cfg_old_tmp_4_atomic"} : (i64) -> i1
    %1210 = comb.extract %cfgMerged_1 from 38 {sv.namehint = "cfgMerged_1_cfg_old_tmp_4_c"} : (i64) -> i1
    %1211 = comb.extract %cfgMerged_1 from 39 {sv.namehint = "cfgMerged_1_cfg_old_tmp_4_l"} : (i64) -> i1
    %1212 = comb.mux bin %1211, %1211, %1204 {sv.namehint = "cfgMerged_1_cfgVec_4_l"} : i1
    %1213 = comb.mux bin %1211, %1210, %1203 {sv.namehint = "cfgMerged_1_cfgVec_4_c"} : i1
    %1214 = comb.mux bin %1211, %1209, %1202 {sv.namehint = "cfgMerged_1_cfgVec_4_atomic"} : i1
    %1215 = comb.mux bin %1211, %1207, %1200 {sv.namehint = "cfgMerged_1_cfgVec_4_x"} : i1
    %1216 = comb.mux bin %1211, %1205, %1198 {sv.namehint = "cfgMerged_1_cfgVec_4_r"} : i1
    %1217 = comb.and bin %1199, %1198 {sv.namehint = "_cfgMerged_1_cfgVec_4_w_T"} : i1
    %1218 = comb.mux bin %1211, %1206, %1217 {sv.namehint = "cfgMerged_1_cfgVec_4_w"} : i1
    %1219 = comb.extract %wdata_reg from 36 {sv.namehint = "_cfgMerged_1_cfgVec_4_a_T"} : (i64) -> i1
    %1220 = comb.icmp bin ne %1201, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_4_a_T_1"} : i2
    %1221 = comb.concat %1219, %1220 {sv.namehint = "_cfgMerged_1_cfgVec_4_a_T_2"} : i1, i1
    %1222 = comb.mux bin %1211, %1208, %1221 {sv.namehint = "cfgMerged_1_cfgVec_4_a"} : i2
    %1223 = comb.extract %wdata_reg from 40 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_5_r"} : (i64) -> i1
    %1224 = comb.extract %wdata_reg from 41 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_5_w"} : (i64) -> i1
    %1225 = comb.extract %wdata_reg from 42 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_5_x"} : (i64) -> i1
    %1226 = comb.extract %wdata_reg from 43 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_5_a"} : (i64) -> i2
    %1227 = comb.extract %wdata_reg from 45 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_5_atomic"} : (i64) -> i1
    %1228 = comb.extract %wdata_reg from 46 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_5_c"} : (i64) -> i1
    %1229 = comb.extract %wdata_reg from 47 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_5_l"} : (i64) -> i1
    %1230 = comb.extract %cfgMerged_1 from 40 {sv.namehint = "cfgMerged_1_cfg_old_tmp_5_r"} : (i64) -> i1
    %1231 = comb.extract %cfgMerged_1 from 41 {sv.namehint = "cfgMerged_1_cfg_old_tmp_5_w"} : (i64) -> i1
    %1232 = comb.extract %cfgMerged_1 from 42 {sv.namehint = "cfgMerged_1_cfg_old_tmp_5_x"} : (i64) -> i1
    %1233 = comb.extract %cfgMerged_1 from 43 {sv.namehint = "cfgMerged_1_cfg_old_tmp_5_a"} : (i64) -> i2
    %1234 = comb.extract %cfgMerged_1 from 45 {sv.namehint = "cfgMerged_1_cfg_old_tmp_5_atomic"} : (i64) -> i1
    %1235 = comb.extract %cfgMerged_1 from 46 {sv.namehint = "cfgMerged_1_cfg_old_tmp_5_c"} : (i64) -> i1
    %1236 = comb.extract %cfgMerged_1 from 47 {sv.namehint = "cfgMerged_1_cfg_old_tmp_5_l"} : (i64) -> i1
    %1237 = comb.mux bin %1236, %1236, %1229 {sv.namehint = "cfgMerged_1_cfgVec_5_l"} : i1
    %1238 = comb.mux bin %1236, %1235, %1228 {sv.namehint = "cfgMerged_1_cfgVec_5_c"} : i1
    %1239 = comb.mux bin %1236, %1234, %1227 {sv.namehint = "cfgMerged_1_cfgVec_5_atomic"} : i1
    %1240 = comb.mux bin %1236, %1232, %1225 {sv.namehint = "cfgMerged_1_cfgVec_5_x"} : i1
    %1241 = comb.mux bin %1236, %1230, %1223 {sv.namehint = "cfgMerged_1_cfgVec_5_r"} : i1
    %1242 = comb.and bin %1224, %1223 {sv.namehint = "_cfgMerged_1_cfgVec_5_w_T"} : i1
    %1243 = comb.mux bin %1236, %1231, %1242 {sv.namehint = "cfgMerged_1_cfgVec_5_w"} : i1
    %1244 = comb.extract %wdata_reg from 44 {sv.namehint = "_cfgMerged_1_cfgVec_5_a_T"} : (i64) -> i1
    %1245 = comb.icmp bin ne %1226, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_5_a_T_1"} : i2
    %1246 = comb.concat %1244, %1245 {sv.namehint = "_cfgMerged_1_cfgVec_5_a_T_2"} : i1, i1
    %1247 = comb.mux bin %1236, %1233, %1246 {sv.namehint = "cfgMerged_1_cfgVec_5_a"} : i2
    %1248 = comb.extract %wdata_reg from 48 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_6_r"} : (i64) -> i1
    %1249 = comb.extract %wdata_reg from 49 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_6_w"} : (i64) -> i1
    %1250 = comb.extract %wdata_reg from 50 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_6_x"} : (i64) -> i1
    %1251 = comb.extract %wdata_reg from 51 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_6_a"} : (i64) -> i2
    %1252 = comb.extract %wdata_reg from 53 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_6_atomic"} : (i64) -> i1
    %1253 = comb.extract %wdata_reg from 54 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_6_c"} : (i64) -> i1
    %1254 = comb.extract %wdata_reg from 55 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_6_l"} : (i64) -> i1
    %1255 = comb.extract %cfgMerged_1 from 48 {sv.namehint = "cfgMerged_1_cfg_old_tmp_6_r"} : (i64) -> i1
    %1256 = comb.extract %cfgMerged_1 from 49 {sv.namehint = "cfgMerged_1_cfg_old_tmp_6_w"} : (i64) -> i1
    %1257 = comb.extract %cfgMerged_1 from 50 {sv.namehint = "cfgMerged_1_cfg_old_tmp_6_x"} : (i64) -> i1
    %1258 = comb.extract %cfgMerged_1 from 51 {sv.namehint = "cfgMerged_1_cfg_old_tmp_6_a"} : (i64) -> i2
    %1259 = comb.extract %cfgMerged_1 from 53 {sv.namehint = "cfgMerged_1_cfg_old_tmp_6_atomic"} : (i64) -> i1
    %1260 = comb.extract %cfgMerged_1 from 54 {sv.namehint = "cfgMerged_1_cfg_old_tmp_6_c"} : (i64) -> i1
    %1261 = comb.extract %cfgMerged_1 from 55 {sv.namehint = "cfgMerged_1_cfg_old_tmp_6_l"} : (i64) -> i1
    %1262 = comb.mux bin %1261, %1261, %1254 {sv.namehint = "cfgMerged_1_cfgVec_6_l"} : i1
    %1263 = comb.mux bin %1261, %1260, %1253 {sv.namehint = "cfgMerged_1_cfgVec_6_c"} : i1
    %1264 = comb.mux bin %1261, %1259, %1252 {sv.namehint = "cfgMerged_1_cfgVec_6_atomic"} : i1
    %1265 = comb.mux bin %1261, %1257, %1250 {sv.namehint = "cfgMerged_1_cfgVec_6_x"} : i1
    %1266 = comb.mux bin %1261, %1255, %1248 {sv.namehint = "cfgMerged_1_cfgVec_6_r"} : i1
    %1267 = comb.and bin %1249, %1248 {sv.namehint = "_cfgMerged_1_cfgVec_6_w_T"} : i1
    %1268 = comb.mux bin %1261, %1256, %1267 {sv.namehint = "cfgMerged_1_cfgVec_6_w"} : i1
    %1269 = comb.extract %wdata_reg from 52 {sv.namehint = "_cfgMerged_1_cfgVec_6_a_T"} : (i64) -> i1
    %1270 = comb.icmp bin ne %1251, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_6_a_T_1"} : i2
    %1271 = comb.concat %1269, %1270 {sv.namehint = "_cfgMerged_1_cfgVec_6_a_T_2"} : i1, i1
    %1272 = comb.mux bin %1261, %1258, %1271 {sv.namehint = "cfgMerged_1_cfgVec_6_a"} : i2
    %1273 = comb.extract %wdata_reg from 56 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_7_r"} : (i64) -> i1
    %1274 = comb.extract %wdata_reg from 57 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_7_w"} : (i64) -> i1
    %1275 = comb.extract %wdata_reg from 58 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_7_x"} : (i64) -> i1
    %1276 = comb.extract %wdata_reg from 59 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_7_a"} : (i64) -> i2
    %1277 = comb.extract %wdata_reg from 61 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_7_atomic"} : (i64) -> i1
    %1278 = comb.extract %wdata_reg from 62 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_7_c"} : (i64) -> i1
    %1279 = comb.extract %wdata_reg from 63 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_7_l"} : (i64) -> i1
    %1280 = comb.extract %cfgMerged_1 from 56 {sv.namehint = "cfgMerged_1_cfg_old_tmp_7_r"} : (i64) -> i1
    %1281 = comb.extract %cfgMerged_1 from 57 {sv.namehint = "cfgMerged_1_cfg_old_tmp_7_w"} : (i64) -> i1
    %1282 = comb.extract %cfgMerged_1 from 58 {sv.namehint = "cfgMerged_1_cfg_old_tmp_7_x"} : (i64) -> i1
    %1283 = comb.extract %cfgMerged_1 from 59 {sv.namehint = "cfgMerged_1_cfg_old_tmp_7_a"} : (i64) -> i2
    %1284 = comb.extract %cfgMerged_1 from 61 {sv.namehint = "cfgMerged_1_cfg_old_tmp_7_atomic"} : (i64) -> i1
    %1285 = comb.extract %cfgMerged_1 from 62 {sv.namehint = "cfgMerged_1_cfg_old_tmp_7_c"} : (i64) -> i1
    %1286 = comb.extract %cfgMerged_1 from 63 {sv.namehint = "cfgMerged_1_cfg_old_tmp_7_l"} : (i64) -> i1
    %1287 = comb.mux bin %1286, %1286, %1279 {sv.namehint = "cfgMerged_1_cfgVec_7_l"} : i1
    %1288 = comb.mux bin %1286, %1285, %1278 {sv.namehint = "cfgMerged_1_cfgVec_7_c"} : i1
    %1289 = comb.mux bin %1286, %1284, %1277 {sv.namehint = "cfgMerged_1_cfgVec_7_atomic"} : i1
    %1290 = comb.mux bin %1286, %1282, %1275 {sv.namehint = "cfgMerged_1_cfgVec_7_x"} : i1
    %1291 = comb.mux bin %1286, %1280, %1273 {sv.namehint = "cfgMerged_1_cfgVec_7_r"} : i1
    %1292 = comb.and bin %1274, %1273 {sv.namehint = "_cfgMerged_1_cfgVec_7_w_T"} : i1
    %1293 = comb.mux bin %1286, %1281, %1292 {sv.namehint = "cfgMerged_1_cfgVec_7_w"} : i1
    %1294 = comb.extract %wdata_reg from 60 {sv.namehint = "_cfgMerged_1_cfgVec_7_a_T"} : (i64) -> i1
    %1295 = comb.icmp bin ne %1276, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_7_a_T_1"} : i2
    %1296 = comb.concat %1294, %1295 {sv.namehint = "_cfgMerged_1_cfgVec_7_a_T_2"} : i1, i1
    %1297 = comb.mux bin %1286, %1283, %1296 {sv.namehint = "cfgMerged_1_cfgVec_7_a"} : i2
    %1298 = comb.concat %1287, %1288, %1289, %1297, %1290, %1293, %1291, %1262, %1263, %1264, %1272, %1265, %1268, %1266, %1237, %1238, %1239, %1247, %1240, %1243, %1241, %1212, %1213, %1214, %1222, %1215, %1218, %1216, %1187, %1188, %1189, %1197, %1190, %1193, %1191, %1162, %1163, %1164, %1172, %1165, %1168, %1166, %1137, %1138, %1139, %1147, %1140, %1143, %1141, %1112, %1113, %1114, %1122, %1115, %1118, %1116 {sv.namehint = "_cfgMerged_1_T_20"} : i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1
    %1299 = comb.mux bin %wen_reg_11, %1298, %cfgMerged_1 : i64
    %1300 = comb.and bin %469, %729 {sv.namehint = "_wen_reg_T_25"} : i1
    %wen_reg_12 = seq.firreg %1300 clock %clock : i1
    %1301 = comb.icmp bin eq %tselectPhy, %c0_i4 : i4
    %1302 = comb.and bin %wen_reg_12, %1301 : i1
    %1303 = comb.mux bin %1302, %wdata_reg, %tdata2Phy_0 : i64
    %1304 = comb.icmp bin eq %tselectPhy, %c1_i4 : i4
    %1305 = comb.and bin %wen_reg_12, %1304 : i1
    %1306 = comb.mux bin %1305, %wdata_reg, %tdata2Phy_1 : i64
    %1307 = comb.icmp bin eq %tselectPhy, %c2_i4 : i4
    %1308 = comb.and bin %wen_reg_12, %1307 : i1
    %1309 = comb.mux bin %1308, %wdata_reg, %tdata2Phy_2 : i64
    %1310 = comb.icmp bin eq %tselectPhy, %c3_i4 : i4
    %1311 = comb.and bin %wen_reg_12, %1310 : i1
    %1312 = comb.mux bin %1311, %wdata_reg, %tdata2Phy_3 : i64
    %1313 = comb.icmp bin eq %tselectPhy, %c4_i4 : i4
    %1314 = comb.and bin %wen_reg_12, %1313 : i1
    %1315 = comb.mux bin %1314, %wdata_reg, %tdata2Phy_4 : i64
    %1316 = comb.icmp bin eq %tselectPhy, %c5_i4 : i4
    %1317 = comb.and bin %wen_reg_12, %1316 : i1
    %1318 = comb.mux bin %1317, %wdata_reg, %tdata2Phy_5 : i64
    %1319 = comb.icmp bin eq %tselectPhy, %c6_i4 : i4
    %1320 = comb.and bin %wen_reg_12, %1319 : i1
    %1321 = comb.mux bin %1320, %wdata_reg, %tdata2Phy_6 : i64
    %1322 = comb.icmp bin eq %tselectPhy, %c7_i4 : i4
    %1323 = comb.and bin %wen_reg_12, %1322 : i1
    %1324 = comb.mux bin %1323, %wdata_reg, %tdata2Phy_7 : i64
    %1325 = comb.icmp bin eq %tselectPhy, %c-8_i4 : i4
    %1326 = comb.and bin %wen_reg_12, %1325 : i1
    %1327 = comb.mux bin %1326, %wdata_reg, %tdata2Phy_8 : i64
    %1328 = comb.icmp bin eq %tselectPhy, %c-7_i4 : i4
    %1329 = comb.and bin %wen_reg_12, %1328 : i1
    %1330 = comb.mux bin %1329, %wdata_reg, %tdata2Phy_9 : i64
    %1331 = comb.and bin %469, %730 {sv.namehint = "_wen_reg_T_27"} : i1
    %wen_reg_13 = seq.firreg %1331 clock %clock : i1
    %1332 = comb.mux bin %wen_reg_13, %wdata_reg, %382 : i64
    %1333 = comb.and bin %469, %731 {sv.namehint = "_wen_reg_T_29"} : i1
    %wen_reg_14 = seq.firreg %1333 clock %clock : i1
    %1334 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_26_T"} : i64
    %1335 = comb.and bin %perfEvents_26, %c540432780724273920_i64 {sv.namehint = "_perfEvents_26_T_2"} : i64
    %1336 = comb.or bin %1334, %1335 {sv.namehint = "_perfEvents_26_T_3"} : i64
    %1337 = comb.mux bin %wen_reg_14, %1336, %perfEvents_26 : i64
    %1338 = comb.and bin %469, %732 {sv.namehint = "_wen_reg_T_31"} : i1
    %wen_reg_15 = seq.firreg %1338 clock %clock : i1
    %1339 = comb.mux bin %wen_reg_15, %wdata_reg, %smblockctl : i64
    %1340 = comb.and bin %469, %733 {sv.namehint = "_wen_reg_T_33"} : i1
    %wen_reg_16 = seq.firreg %1340 clock %clock : i1
    %1341 = comb.mux bin %wen_reg_16, %wdata_reg, %sscratch : i64
    %1342 = comb.and bin %469, %734 {sv.namehint = "_wen_reg_T_35"} : i1
    %wen_reg_17 = seq.firreg %1342 clock %clock : i1
    %1343 = comb.mux bin %wen_reg_17, %wdata_reg, %268 : i64
    %1344 = comb.and bin %469, %735 {sv.namehint = "_wen_reg_T_37"} : i1
    %wen_reg_18 = seq.firreg %1344 clock %clock : i1
    %1345 = comb.mux bin %wen_reg_18, %wdata_reg, %232 : i64
    %1346 = comb.and bin %469, %736 {sv.namehint = "_wen_reg_T_39"} : i1
    %wen_reg_19 = seq.firreg %1346 clock %clock : i1
    %1347 = comb.mux bin %wen_reg_19, %wdata_reg, %REG_13 : i64
    %1348 = comb.and bin %469, %737 {sv.namehint = "_wen_reg_T_41"} : i1
    %wen_reg_20 = seq.firreg %1348 clock %clock : i1
    %1349 = comb.icmp bin eq %83, %c1_i2 {sv.namehint = "_addr_0_T_4"} : i2
    %1350 = comb.and bin %84, %1349 {sv.namehint = "_addr_0_T_5"} : i1
    %1351 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1352 = comb.xor %wen_reg_20, %true : i1
    %1353 = comb.or %1352, %82, %1350 : i1
    %1354 = comb.mux bin %1353, %addr_2_0, %1351 : i34
    %1355 = comb.and bin %469, %738 {sv.namehint = "_wen_reg_T_43"} : i1
    %wen_reg_21 = seq.firreg %1355 clock %clock : i1
    %1356 = comb.icmp bin eq %62, %c1_i2 {sv.namehint = "_addr_5_T_4"} : i2
    %1357 = comb.and bin %63, %1356 {sv.namehint = "_addr_5_T_5"} : i1
    %1358 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1359 = comb.xor %wen_reg_21, %true : i1
    %1360 = comb.or %1359, %61, %1357 : i1
    %1361 = comb.mux bin %1360, %addr_1_5, %1358 : i34
    %1362 = comb.and bin %469, %739 {sv.namehint = "_wen_reg_T_45"} : i1
    %wen_reg_22 = seq.firreg %1362 clock %clock : i1
    %1363 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_14_T"} : i64
    %1364 = comb.and bin %perfEvents_14, %c540432780724273920_i64 {sv.namehint = "_perfEvents_14_T_2"} : i64
    %1365 = comb.or bin %1363, %1364 {sv.namehint = "_perfEvents_14_T_3"} : i64
    %1366 = comb.mux bin %wen_reg_22, %1365, %perfEvents_14 : i64
    %1367 = comb.and bin %469, %740 {sv.namehint = "_wen_reg_T_47"} : i1
    %wen_reg_23 = seq.firreg %1367 clock %clock : i1
    %1368 = comb.mux bin %wen_reg_23, %wdata_reg, %REG_19 : i64
    %1369 = comb.and bin %469, %741 {sv.namehint = "_wen_reg_T_49"} : i1
    %wen_reg_24 = seq.firreg %1369 clock %clock : i1
    %1370 = comb.and bin %wdata_reg, %c46079_i64 {sv.namehint = "_medeleg_T"} : i64
    %1371 = comb.and bin %medeleg, %c-46080_i64 {sv.namehint = "_medeleg_T_2"} : i64
    %1372 = comb.or bin %1370, %1371 {sv.namehint = "_medeleg_T_3"} : i64
    %1373 = comb.mux bin %wen_reg_24, %1372, %medeleg : i64
    %1374 = comb.and bin %469, %742 {sv.namehint = "_wen_reg_T_51"} : i1
    %wen_reg_25 = seq.firreg %1374 clock %clock : i1
    %1375 = comb.mux bin %wen_reg_25, %wdata_reg, %REG_8 : i64
    %1376 = comb.and bin %469, %743 {sv.namehint = "_wen_reg_T_53"} : i1
    %wen_reg_26 = seq.firreg %1376 clock %clock : i1
    %1377 = comb.and bin %wdata_reg, %c-3_i64 {sv.namehint = "_stvec_T"} : i64
    %1378 = comb.and bin %stvec, %c2_i64 {sv.namehint = "_stvec_T_2"} : i64
    %1379 = comb.or bin %1377, %1378 {sv.namehint = "_stvec_T_3"} : i64
    %1380 = comb.mux bin %wen_reg_26, %1379, %stvec : i64
    %1381 = comb.and bin %469, %744 {sv.namehint = "_wen_reg_T_55"} : i1
    %wen_reg_27 = seq.firreg %1381 clock %clock : i1
    %1382 = comb.mux bin %wen_reg_27, %wdata_reg, %292 : i64
    %1383 = comb.and bin %469, %745 {sv.namehint = "_wen_reg_T_57"} : i1
    %wen_reg_28 = seq.firreg %1383 clock %clock : i1
    %1384 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1385 = comb.xor %wen_reg_28, %true : i1
    %1386 = comb.or %1385, %112 : i1
    %1387 = comb.mux bin %1386, %addr_2_15, %1384 : i34
    %1388 = comb.and bin %469, %746 {sv.namehint = "_wen_reg_T_59"} : i1
    %wen_reg_29 = seq.firreg %1388 clock %clock : i1
    %1389 = comb.mux bin %wen_reg_29, %wdata_reg, %REG_21 : i64
    %1390 = comb.and bin %469, %747 {sv.namehint = "_wen_reg_T_61"} : i1
    %wen_reg_30 = seq.firreg %1390 clock %clock : i1
    %1391 = comb.and bin %wdata_reg, %c-2_i64 {sv.namehint = "_sepc_T"} : i64
    %1392 = comb.and bin %sepc, %c1_i64 {sv.namehint = "_sepc_T_2"} : i64
    %1393 = comb.or bin %1391, %1392 {sv.namehint = "_sepc_T_3"} : i64
    %1394 = comb.mux bin %wen_reg_30, %1393, %sepc : i64
    %1395 = comb.and bin %469, %748 {sv.namehint = "_wen_reg_T_63"} : i1
    %wen_reg_31 = seq.firreg %1395 clock %clock : i1
    %1396 = comb.mux bin %wen_reg_31, %wdata_reg, %mcause : i64
    %1397 = comb.and bin %469, %749 {sv.namehint = "_wen_reg_T_65"} : i1
    %wen_reg_32 = seq.firreg %1397 clock %clock : i1
    %1398 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_3_T"} : i64
    %1399 = comb.and bin %perfEvents_3, %c540432780724273920_i64 {sv.namehint = "_perfEvents_3_T_2"} : i64
    %1400 = comb.or bin %1398, %1399 {sv.namehint = "_perfEvents_3_T_3"} : i64
    %1401 = comb.mux bin %wen_reg_32, %1400, %perfEvents_3 : i64
    %1402 = comb.and bin %469, %750 {sv.namehint = "_wen_reg_T_67"} : i1
    %wen_reg_33 = seq.firreg %1402 clock %clock : i1
    %1403 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_18_T"} : i64
    %1404 = comb.and bin %perfEvents_18, %c540432780724273920_i64 {sv.namehint = "_perfEvents_18_T_2"} : i64
    %1405 = comb.or bin %1403, %1404 {sv.namehint = "_perfEvents_18_T_3"} : i64
    %1406 = comb.mux bin %wen_reg_33, %1405, %perfEvents_18 : i64
    %1407 = comb.and bin %469, %751 {sv.namehint = "_wen_reg_T_69"} : i1
    %wen_reg_34 = seq.firreg %1407 clock %clock : i1
    %1408 = comb.mux bin %wen_reg_34, %wdata_reg, %316 : i64
    %1409 = comb.and bin %469, %752 {sv.namehint = "_wen_reg_T_71"} : i1
    %wen_reg_35 = seq.firreg %1409 clock %clock : i1
    %1410 = comb.icmp bin eq %76, %c1_i2 {sv.namehint = "_addr_12_T_4"} : i2
    %1411 = comb.and bin %77, %1410 {sv.namehint = "_addr_12_T_5"} : i1
    %1412 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1413 = comb.xor %wen_reg_35, %true : i1
    %1414 = comb.or %1413, %75, %1411 : i1
    %1415 = comb.mux bin %1414, %addr_1_12, %1412 : i34
    %1416 = comb.and bin %469, %753 {sv.namehint = "_wen_reg_T_73"} : i1
    %wen_reg_36 = seq.firreg %1416 clock %clock : i1
    %1417 = comb.mux bin %wen_reg_36, %wdata_reg, %mcounteren : i64
    %1418 = comb.and bin %469, %754 {sv.namehint = "_wen_reg_T_75"} : i1
    %wen_reg_37 = seq.firreg %1418 clock %clock : i1
    %1419 = comb.icmp bin eq %103, %c1_i2 {sv.namehint = "_addr_10_T_4"} : i2
    %1420 = comb.and bin %104, %1419 {sv.namehint = "_addr_10_T_5"} : i1
    %1421 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1422 = comb.xor %wen_reg_37, %true : i1
    %1423 = comb.or %1422, %102, %1420 : i1
    %1424 = comb.mux bin %1423, %addr_2_10, %1421 : i34
    %1425 = comb.and bin %469, %755 {sv.namehint = "_wen_reg_T_77"} : i1
    %wen_reg_38 = seq.firreg %1425 clock %clock : i1
    %1426 = comb.extract %wdata_reg from 0 {sv.namehint = "fcsr_fcsrNew_fflags"} : (i64) -> i5
    %1427 = comb.extract %fcsr from 5 {sv.namehint = "fcsr_hi"} : (i64) -> i59
    %1428 = comb.concat %1427, %1426 {sv.namehint = "_fcsr_T_4"} : i59, i5
    %1429 = comb.mux bin %wen_reg_38, %1428, %fcsr : i64
    %1430 = comb.and bin %469, %757 {sv.namehint = "_wen_reg_T_79"} : i1
    %wen_reg_39 = seq.firreg %1430 clock %clock : i1
    %1431 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_7_T"} : i64
    %1432 = comb.and bin %perfEvents_7, %c540432780724273920_i64 {sv.namehint = "_perfEvents_7_T_2"} : i64
    %1433 = comb.or bin %1431, %1432 {sv.namehint = "_perfEvents_7_T_3"} : i64
    %1434 = comb.mux bin %wen_reg_39, %1433, %perfEvents_7 : i64
    %1435 = comb.and bin %469, %758 {sv.namehint = "_wen_reg_T_81"} : i1
    %wen_reg_40 = seq.firreg %1435 clock %clock : i1
    %1436 = comb.mux bin %wen_reg_40, %wdata_reg, %sdsid : i64
    %1437 = comb.and bin %469, %759 {sv.namehint = "_wen_reg_T_83"} : i1
    %wen_reg_41 = seq.firreg %1437 clock %clock : i1
    %1438 = comb.icmp bin eq %99, %c1_i2 {sv.namehint = "_addr_8_T_4"} : i2
    %1439 = comb.and bin %100, %1438 {sv.namehint = "_addr_8_T_5"} : i1
    %1440 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1441 = comb.xor %wen_reg_41, %true : i1
    %1442 = comb.or %1441, %98, %1439 : i1
    %1443 = comb.mux bin %1442, %addr_2_8, %1440 : i34
    %1444 = comb.and bin %469, %760 {sv.namehint = "_wen_reg_T_85"} : i1
    %wen_reg_42 = seq.firreg %1444 clock %clock : i1
    %1445 = comb.icmp bin eq %78, %c1_i2 {sv.namehint = "_addr_13_T_4"} : i2
    %1446 = comb.and bin %79, %1445 {sv.namehint = "_addr_13_T_5"} : i1
    %1447 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1448 = comb.xor %wen_reg_42, %true : i1
    %1449 = comb.or %1448, %77, %1446 : i1
    %1450 = comb.mux bin %1449, %addr_1_13, %1447 : i34
    %1451 = comb.and bin %469, %761 {sv.namehint = "_wen_reg_T_87"} : i1
    %wen_reg_43 = seq.firreg %1451 clock %clock : i1
    %1452 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_22_T"} : i64
    %1453 = comb.and bin %perfEvents_22, %c540432780724273920_i64 {sv.namehint = "_perfEvents_22_T_2"} : i64
    %1454 = comb.or bin %1452, %1453 {sv.namehint = "_perfEvents_22_T_3"} : i64
    %1455 = comb.mux bin %wen_reg_43, %1454, %perfEvents_22 : i64
    %1456 = comb.and bin %469, %762 {sv.namehint = "_wen_reg_T_89"} : i1
    %wen_reg_44 = seq.firreg %1456 clock %clock : i1
    %1457 = comb.icmp bin eq %68, %c1_i2 {sv.namehint = "_addr_8_T_13"} : i2
    %1458 = comb.and bin %69, %1457 {sv.namehint = "_addr_8_T_14"} : i1
    %1459 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1460 = comb.xor %wen_reg_44, %true : i1
    %1461 = comb.or %1460, %67, %1458 : i1
    %1462 = comb.mux bin %1461, %addr_1_8, %1459 : i34
    %1463 = comb.and bin %469, %763 {sv.namehint = "_wen_reg_T_91"} : i1
    %wen_reg_45 = seq.firreg %1463 clock %clock : i1
    %1464 = comb.extract %wdata_reg from 0 : (i64) -> i10
    %1465 = comb.and bin %1464, %115 : i10
    %1466 = comb.concat %c0_i54, %1465 : i54, i10
    %1467 = comb.xor %114, %c-1_i9 : i9
    %1468 = comb.concat %c-1_i54, %1467, %true {sv.namehint = "_mie_T_1"} : i54, i9, i1
    %1469 = comb.and bin %mie, %1468 {sv.namehint = "_mie_T_2"} : i64
    %1470 = comb.or bin %1466, %1469 {sv.namehint = "_mie_T_3"} : i64
    %1471 = comb.mux bin %wen_reg_45, %1470, %mie : i64
    %1472 = comb.and bin %469, %764 {sv.namehint = "_wen_reg_T_93"} : i1
    %wen_reg_46 = seq.firreg %1472 clock %clock : i1
    %1473 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_17_T"} : i64
    %1474 = comb.and bin %perfEvents_17, %c540432780724273920_i64 {sv.namehint = "_perfEvents_17_T_2"} : i64
    %1475 = comb.or bin %1473, %1474 {sv.namehint = "_perfEvents_17_T_3"} : i64
    %1476 = comb.mux bin %wen_reg_46, %1475, %perfEvents_17 : i64
    %1477 = comb.and bin %469, %765 {sv.namehint = "_wen_reg_T_95"} : i1
    %wen_reg_47 = seq.firreg %1477 clock %clock : i1
    %1478 = comb.mux bin %wen_reg_47, %wdata_reg, %REG_15 : i64
    %1479 = comb.and bin %469, %766 {sv.namehint = "_wen_reg_T_97"} : i1
    %wen_reg_48 = seq.firreg %1479 clock %clock : i1
    %1480 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_12_T"} : i64
    %1481 = comb.and bin %perfEvents_12, %c540432780724273920_i64 {sv.namehint = "_perfEvents_12_T_2"} : i64
    %1482 = comb.or bin %1480, %1481 {sv.namehint = "_perfEvents_12_T_3"} : i64
    %1483 = comb.mux bin %wen_reg_48, %1482, %perfEvents_12 : i64
    %1484 = comb.and bin %469, %767 {sv.namehint = "_wen_reg_T_99"} : i1
    %wen_reg_49 = seq.firreg %1484 clock %clock : i1
    %1485 = comb.mux bin %wen_reg_49, %wdata_reg, %sfetchctl : i64
    %1486 = comb.and bin %469, %768 {sv.namehint = "_wen_reg_T_101"} : i1
    %wen_reg_50 = seq.firreg %1486 clock %clock : i1
    %1487 = comb.extract %wdata_reg from 0 : (i64) -> i16
    %1488 = comb.and %1487, %c-18409_i16 : i16
    %1489 = comb.and bin %dcsr, %c-47128_i32 : i32
    %1490 = comb.concat %c0_i16, %1488 : i16, i16
    %1491 = comb.or bin %1490, %1489 {sv.namehint = "_dcsr_dcsrOld_WIRE_1"} : i32
    %1492 = comb.extract %1491 from 0 {sv.namehint = "_dcsr_dcsrNew_T"} : (i32) -> i1
    %1493 = comb.extract %1491 from 1 {sv.namehint = "_dcsr_dcsrNew_T_1"} : (i32) -> i1
    %1494 = comb.extract %1491 from 1 : (i32) -> i31
    %1495 = comb.extract %1491 from 0 : (i32) -> i1
    %1496 = comb.or bin %1495, %1492, %1493 : i1
    %1497 = comb.concat %1494, %1496 : i31, i1
    %1498 = comb.mux bin %wen_reg_50, %1497, %dcsr : i32
    %1499 = comb.and bin %469, %769 {sv.namehint = "_wen_reg_T_103"} : i1
    %wen_reg_51 = seq.firreg %1499 clock %clock : i1
    %1500 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_27_T"} : i64
    %1501 = comb.and bin %perfEvents_27, %c540432780724273920_i64 {sv.namehint = "_perfEvents_27_T_2"} : i64
    %1502 = comb.or bin %1500, %1501 {sv.namehint = "_perfEvents_27_T_3"} : i64
    %1503 = comb.mux bin %wen_reg_51, %1502, %perfEvents_27 : i64
    %1504 = comb.and bin %469, %771 {sv.namehint = "_wen_reg_T_105"} : i1
    %wen_reg_52 = seq.firreg %1504 clock %clock : i1
    %1505 = comb.mux bin %wen_reg_52, %wdata_reg, %274 : i64
    %1506 = comb.and bin %469, %772 {sv.namehint = "_wen_reg_T_107"} : i1
    %wen_reg_53 = seq.firreg %1506 clock %clock : i1
    %1507 = comb.mux bin %wen_reg_53, %wdata_reg, %238 : i64
    %1508 = comb.and bin %469, %773 {sv.namehint = "_wen_reg_T_109"} : i1
    %wen_reg_54 = seq.firreg %1508 clock %clock : i1
    %1509 = comb.mux bin %wen_reg_54, %wdata_reg, %358 : i64
    %1510 = comb.and bin %469, %774 {sv.namehint = "_wen_reg_T_111"} : i1
    %wen_reg_55 = seq.firreg %1510 clock %clock : i1
    %1511 = comb.icmp bin eq %60, %c1_i2 {sv.namehint = "_addr_4_T_4"} : i2
    %1512 = comb.and bin %61, %1511 {sv.namehint = "_addr_4_T_5"} : i1
    %1513 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1514 = comb.xor %wen_reg_55, %true : i1
    %1515 = comb.or %1514, %59, %1512 : i1
    %1516 = comb.mux bin %1515, %addr_1_4, %1513 : i34
    %1517 = comb.and bin %469, %775 {sv.namehint = "_wen_reg_T_113"} : i1
    %wen_reg_56 = seq.firreg %1517 clock %clock : i1
    %1518 = comb.extract %26 from 7 {sv.namehint = "tdata1Phy_tdata1_matchType"} : (i64) -> i4
    %1519 = comb.extract %26 from 12 {sv.namehint = "tdata1Phy_tdata1_action"} : (i64) -> i4
    %1520 = comb.extract %26 from 60 {sv.namehint = "tdata1Phy_tdata1_new_ttype"} : (i64) -> i4
    %1521 = comb.extract %wdata_reg from 7 {sv.namehint = "tdata1Phy_wdata_wire_matchType"} : (i64) -> i4
    %1522 = comb.extract %wdata_reg from 11 {sv.namehint = "tdata1Phy_wdata_wire_chain"} : (i64) -> i1
    %1523 = comb.extract %wdata_reg from 12 {sv.namehint = "tdata1Phy_wdata_wire_action"} : (i64) -> i4
    %1524 = comb.extract %wdata_reg from 19 {sv.namehint = "tdata1Phy_wdata_wire_select"} : (i64) -> i1
    %1525 = comb.extract %wdata_reg from 6 {sv.namehint = "tdata1Phy_tdata1_new_m"} : (i64) -> i1
    %1526 = comb.extract %wdata_reg from 7 {sv.namehint = "_tdata1Phy_tdata1_new_WIRE_matchType"} : (i64) -> i4
    %1527 = comb.extract %wdata_reg from 12 {sv.namehint = "_tdata1Phy_tdata1_new_WIRE_action"} : (i64) -> i4
    %1528 = comb.or %14, %13 {sv.namehint = "_tdata1Phy_tdata1_new_select_T_7"} : i1
    %1529 = comb.concat %false, %1528 : i1, i1
    %1530 = comb.or bin %18, %15 : i1
    %1531 = comb.mux bin %1530, %c-2_i2, %1529 {sv.namehint = "_tdata1Phy_tdata1_new_select_T_11"} : i2
    %1532 = comb.mux bin %8, %c0_i2, %1531 {sv.namehint = "_tdata1Phy_tdata1_new_select_T_13"} : i2
    %1533 = comb.mux bin %20, %c1_i2, %1532 {sv.namehint = "_tdata1Phy_tdata1_new_select_T_15"} : i2
    %1534 = comb.mux bin %11, %c0_i2, %1533 {sv.namehint = "_tdata1Phy_tdata1_new_select_T_17"} : i2
    %1535 = comb.mux bin %23, %c-2_i2, %1534 {sv.namehint = "_tdata1Phy_tdata1_new_select_T_19"} : i2
    %1536 = comb.icmp bin eq %1535, %c0_i2 {sv.namehint = "_tdata1Phy_tdata1_new_select_T_20"} : i2
    %1537 = comb.and bin %1536, %1524 {sv.namehint = "tdata1Phy_tdata1_new_select"} : i1
    %1538 = comb.icmp bin ult %1523, %c2_i4 {sv.namehint = "_tdata1Phy_T_9"} : i4
    %1539 = comb.extract %1542 from 0 {sv.namehint = "_tdata1Phy_triggerAction_T"} : (i4) -> i1
    %1540 = comb.and bin %wen_reg_56, %1538 : i1
    %1541 = comb.mux bin %1540, %1539, %triggerAction : i1
    %1542 = comb.mux bin %1538, %1527, %1519 {sv.namehint = "tdata1Phy_tdata1_new_action"} : i4
    %1543 = comb.extract %tselectPhy from 0 {sv.namehint = "_tdata1Phy_tdata1_new_chain_T"} : (i4) -> i1
    %1544 = comb.xor bin %1543, %true {sv.namehint = "_tdata1Phy_tdata1_new_chain_T_1"} : i1
    %1545 = comb.and bin %1544, %1522 {sv.namehint = "tdata1Phy_tdata1_new_chain"} : i1
    %1546 = comb.icmp bin ne %1521, %c0_i4 {sv.namehint = "_tdata1Phy_T_10"} : i4
    %1547 = comb.icmp bin ne %1521, %c2_i4 {sv.namehint = "_tdata1Phy_T_11"} : i4
    %1548 = comb.icmp bin ne %1521, %c3_i4 {sv.namehint = "_tdata1Phy_T_13"} : i4
    %1549 = comb.and bin %1546, %1547, %1548 {sv.namehint = "_tdata1Phy_T_14"} : i1
    %1550 = comb.mux bin %1549, %1518, %1526 {sv.namehint = "tdata1Phy_tdata1_new_matchType"} : i4
    %1551 = comb.or %14, %13 {sv.namehint = "_tdata1Phy_tdata1_new_sizehi_T_7"} : i1
    %1552 = comb.concat %false, %1551 : i1, i1
    %1553 = comb.mux bin %1530, %c-2_i2, %1552 {sv.namehint = "_tdata1Phy_tdata1_new_sizehi_T_11"} : i2
    %1554 = comb.mux bin %8, %c0_i2, %1553 {sv.namehint = "_tdata1Phy_tdata1_new_sizehi_T_13"} : i2
    %1555 = comb.mux bin %20, %c1_i2, %1554 {sv.namehint = "_tdata1Phy_tdata1_new_sizehi_T_15"} : i2
    %1556 = comb.mux bin %11, %c0_i2, %1555 {sv.namehint = "_tdata1Phy_tdata1_new_sizehi_T_17"} : i2
    %1557 = comb.mux bin %23, %c-2_i2, %1556 {sv.namehint = "_tdata1Phy_tdata1_new_sizehi_T_19"} : i2
    %1558 = comb.icmp bin eq %1557, %c0_i2 {sv.namehint = "_tdata1Phy_tdata1_new_sizehi_T_20"} : i2
    %1559 = comb.and bin %1524, %1558 {sv.namehint = "_tdata1Phy_tdata1_new_sizehi_T_21"} : i1
    %1560 = comb.xor bin %1559, %true {sv.namehint = "_tdata1Phy_tdata1_new_sizehi_T_22"} : i1
    %1561 = comb.or %14, %13 {sv.namehint = "_tdata1Phy_tdata1_new_sizelo_T_7"} : i1
    %1562 = comb.concat %false, %1561 : i1, i1
    %1563 = comb.mux bin %1530, %c-2_i2, %1562 {sv.namehint = "_tdata1Phy_tdata1_new_sizelo_T_11"} : i2
    %1564 = comb.mux bin %8, %c0_i2, %1563 {sv.namehint = "_tdata1Phy_tdata1_new_sizelo_T_13"} : i2
    %1565 = comb.mux bin %20, %c1_i2, %1564 {sv.namehint = "_tdata1Phy_tdata1_new_sizelo_T_15"} : i2
    %1566 = comb.mux bin %11, %c0_i2, %1565 {sv.namehint = "_tdata1Phy_tdata1_new_sizelo_T_17"} : i2
    %1567 = comb.mux bin %23, %c-2_i2, %1566 {sv.namehint = "_tdata1Phy_tdata1_new_sizelo_T_19"} : i2
    %1568 = comb.icmp bin eq %1567, %c0_i2 {sv.namehint = "_tdata1Phy_tdata1_new_sizelo_T_20"} : i2
    %1569 = comb.and bin %1524, %1568 {sv.namehint = "_tdata1Phy_tdata1_new_sizelo_T_21"} : i1
    %1570 = comb.or %14, %13 {sv.namehint = "_tdata1Phy_tdata1_new_execute_T_7"} : i1
    %1571 = comb.concat %false, %1570 : i1, i1
    %1572 = comb.mux bin %1530, %c-2_i2, %1571 {sv.namehint = "_tdata1Phy_tdata1_new_execute_T_11"} : i2
    %1573 = comb.mux bin %8, %c0_i2, %1572 {sv.namehint = "_tdata1Phy_tdata1_new_execute_T_13"} : i2
    %1574 = comb.mux bin %20, %c1_i2, %1573 {sv.namehint = "_tdata1Phy_tdata1_new_execute_T_15"} : i2
    %1575 = comb.mux bin %11, %c0_i2, %1574 {sv.namehint = "_tdata1Phy_tdata1_new_execute_T_17"} : i2
    %1576 = comb.mux bin %23, %c-2_i2, %1575 {sv.namehint = "_tdata1Phy_tdata1_new_execute_T_19"} : i2
    %1577 = comb.icmp bin eq %1576, %c0_i2 {sv.namehint = "tdata1Phy_tdata1_new_execute"} : i2
    %1578 = comb.or %14, %13 {sv.namehint = "_tdata1Phy_tdata1_new_store_T_7"} : i1
    %1579 = comb.concat %false, %1578 : i1, i1
    %1580 = comb.mux bin %1530, %c-2_i2, %1579 {sv.namehint = "_tdata1Phy_tdata1_new_store_T_11"} : i2
    %1581 = comb.mux bin %8, %c0_i2, %1580 {sv.namehint = "_tdata1Phy_tdata1_new_store_T_13"} : i2
    %1582 = comb.mux bin %20, %c1_i2, %1581 {sv.namehint = "_tdata1Phy_tdata1_new_store_T_15"} : i2
    %1583 = comb.mux bin %11, %c0_i2, %1582 {sv.namehint = "_tdata1Phy_tdata1_new_store_T_17"} : i2
    %1584 = comb.mux bin %23, %c-2_i2, %1583 {sv.namehint = "_tdata1Phy_tdata1_new_store_T_19"} : i2
    %1585 = comb.icmp bin eq %1584, %c1_i2 {sv.namehint = "tdata1Phy_tdata1_new_store"} : i2
    %1586 = comb.or %14, %13 {sv.namehint = "_tdata1Phy_tdata1_new_load_T_7"} : i1
    %1587 = comb.concat %false, %1586 : i1, i1
    %1588 = comb.mux bin %1530, %c-2_i2, %1587 {sv.namehint = "_tdata1Phy_tdata1_new_load_T_11"} : i2
    %1589 = comb.mux bin %8, %c0_i2, %1588 {sv.namehint = "_tdata1Phy_tdata1_new_load_T_13"} : i2
    %1590 = comb.mux bin %20, %c1_i2, %1589 {sv.namehint = "_tdata1Phy_tdata1_new_load_T_15"} : i2
    %1591 = comb.mux bin %11, %c0_i2, %1590 {sv.namehint = "_tdata1Phy_tdata1_new_load_T_17"} : i2
    %1592 = comb.mux bin %23, %c-2_i2, %1591 {sv.namehint = "_tdata1Phy_tdata1_new_load_T_19"} : i2
    %1593 = comb.icmp bin eq %1592, %c-2_i2 {sv.namehint = "tdata1Phy_tdata1_new_load"} : i2
    %1594 = comb.extract %wdata_reg from 3 : (i64) -> i2
    %1595 = comb.concat %1520, %c0_i38, %1560, %false, %1537, %false, %1569, %true, %1542, %1545, %1550, %1525, %false, %1594, %1577, %1585, %1593 {sv.namehint = "_tdata1Phy_T_15"} : i4, i38, i1, i1, i1, i1, i1, i1, i4, i1, i4, i1, i1, i2, i1, i1, i1
    %1596 = comb.and bin %wen_reg_56, %1301 : i1
    %1597 = comb.mux bin %1596, %1595, %tdata1Phy_0 : i64
    %1598 = comb.and bin %wen_reg_56, %1304 : i1
    %1599 = comb.mux bin %1598, %1595, %tdata1Phy_1 : i64
    %1600 = comb.and bin %wen_reg_56, %1307 : i1
    %1601 = comb.mux bin %1600, %1595, %tdata1Phy_2 : i64
    %1602 = comb.and bin %wen_reg_56, %1310 : i1
    %1603 = comb.mux bin %1602, %1595, %tdata1Phy_3 : i64
    %1604 = comb.and bin %wen_reg_56, %1313 : i1
    %1605 = comb.mux bin %1604, %1595, %tdata1Phy_4 : i64
    %1606 = comb.and bin %wen_reg_56, %1316 : i1
    %1607 = comb.mux bin %1606, %1595, %tdata1Phy_5 : i64
    %1608 = comb.and bin %wen_reg_56, %1319 : i1
    %1609 = comb.mux bin %1608, %1595, %tdata1Phy_6 : i64
    %1610 = comb.and bin %wen_reg_56, %1322 : i1
    %1611 = comb.mux bin %1610, %1595, %tdata1Phy_7 : i64
    %1612 = comb.and bin %wen_reg_56, %1325 : i1
    %1613 = comb.mux bin %1612, %1595, %tdata1Phy_8 : i64
    %1614 = comb.and bin %wen_reg_56, %1328 : i1
    %1615 = comb.mux bin %1614, %1595, %tdata1Phy_9 : i64
    %1616 = comb.and bin %469, %776 {sv.namehint = "_wen_reg_T_115"} : i1
    %wen_reg_57 = seq.firreg %1616 clock %clock : i1
    %1617 = comb.mux bin %wen_reg_57, %wdata_reg, %364 : i64
    %1618 = comb.and bin %469, %777 {sv.namehint = "_wen_reg_T_117"} : i1
    %wen_reg_58 = seq.firreg %1618 clock %clock : i1
    %1619 = comb.mux bin %wen_reg_58, %wdata_reg, %dscratch : i64
    %1620 = comb.and bin %469, %778 {sv.namehint = "_wen_reg_T_119"} : i1
    %wen_reg_59 = seq.firreg %1620 clock %clock : i1
    %1621 = comb.extract %wdata_reg from 1 : (i64) -> i19
    %1622 = comb.and %1621, %c-118639_i19 : i19
    %1623 = comb.extract %mstatus from 0 : (i64) -> i63
    %1624 = comb.and %1623, %c-811299_i63 : i63
    %1625 = comb.concat %c0_i43, %1622, %false : i43, i19, i1
    %1626 = comb.or %1625, %1624 {sv.namehint = "_mstatus_mstatusNew_T_3"} : i63
    %1627 = comb.extract %1626 from 13 {sv.namehint = "mstatus_mstatusOld_fs"} : (i63) -> i2
    %1628 = comb.extract %1626 from 15 {sv.namehint = "mstatus_mstatusOld_xs"} : (i63) -> i2
    %1629 = comb.icmp bin eq %1628, %c-1_i2 {sv.namehint = "_mstatus_mstatusNew_T"} : i2
    %1630 = comb.icmp bin eq %1627, %c-1_i2 {sv.namehint = "_mstatus_mstatusNew_T_1"} : i2
    %1631 = comb.or bin %1629, %1630 {sv.namehint = "_mstatus_mstatusNew_T_2"} : i1
    %1632 = comb.concat %1631, %1626 {sv.namehint = "mstatus_mstatusNew"} : i1, i63
    %1633 = comb.mux bin %wen_reg_59, %1632, %mstatus : i64
    %1634 = comb.and bin %469, %779 {sv.namehint = "_wen_reg_T_121"} : i1
    %wen_reg_60 = seq.firreg %1634 clock %clock : i1
    %1635 = comb.mux bin %wen_reg_60, %wdata_reg, %REG_18 : i64
    %1636 = comb.and bin %469, %780 {sv.namehint = "_wen_reg_T_123"} : i1
    %wen_reg_61 = seq.firreg %1636 clock %clock : i1
    %1637 = comb.mux bin %wen_reg_61, %wdata_reg, %298 : i64
    %1638 = comb.and bin %469, %781 {sv.namehint = "_wen_reg_T_125"} : i1
    %wen_reg_62 = seq.firreg %1638 clock %clock : i1
    %1639 = comb.mux bin %wen_reg_62, %wdata_reg, %REG_3 : i64
    %1640 = comb.and bin %469, %782 {sv.namehint = "_wen_reg_T_127"} : i1
    %wen_reg_63 = seq.firreg %1640 clock %clock : i1
    %1641 = comb.mux bin %wen_reg_63, %wdata_reg, %334 : i64
    %1642 = comb.and bin %469, %783 {sv.namehint = "_wen_reg_T_129"} : i1
    %wen_reg_64 = seq.firreg %1642 clock %clock : i1
    %1643 = comb.mux bin %wen_reg_64, %wdata_reg, %388 : i64
    %1644 = comb.and bin %469, %784 {sv.namehint = "_wen_reg_T_131"} : i1
    %wen_reg_65 = seq.firreg %1644 clock %clock : i1
    %1645 = comb.icmp bin eq %111, %c1_i2 {sv.namehint = "_addr_14_T_4"} : i2
    %1646 = comb.and bin %112, %1645 {sv.namehint = "_addr_14_T_5"} : i1
    %1647 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1648 = comb.xor %wen_reg_65, %true : i1
    %1649 = comb.or %1648, %110, %1646 : i1
    %1650 = comb.mux bin %1649, %addr_2_14, %1647 : i34
    %1651 = comb.and bin %469, %785 {sv.namehint = "_wen_reg_T_133"} : i1
    %wen_reg_66 = seq.firreg %1651 clock %clock : i1
    %1652 = comb.extract %wdata_reg from 0 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_r"} : (i64) -> i1
    %1653 = comb.extract %wdata_reg from 1 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_w"} : (i64) -> i1
    %1654 = comb.extract %wdata_reg from 2 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_x"} : (i64) -> i1
    %1655 = comb.extract %wdata_reg from 3 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_a"} : (i64) -> i2
    %1656 = comb.extract %wdata_reg from 5 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_atomic"} : (i64) -> i1
    %1657 = comb.extract %wdata_reg from 6 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_c"} : (i64) -> i1
    %1658 = comb.extract %wdata_reg from 7 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_l"} : (i64) -> i1
    %1659 = comb.extract %cfgMerged_1_0 from 0 {sv.namehint = "cfgMerged_0_cfg_old_tmp_r"} : (i64) -> i1
    %1660 = comb.extract %cfgMerged_1_0 from 1 {sv.namehint = "cfgMerged_0_cfg_old_tmp_w"} : (i64) -> i1
    %1661 = comb.extract %cfgMerged_1_0 from 2 {sv.namehint = "cfgMerged_0_cfg_old_tmp_x"} : (i64) -> i1
    %1662 = comb.extract %cfgMerged_1_0 from 3 {sv.namehint = "cfgMerged_0_cfg_old_tmp_a"} : (i64) -> i2
    %1663 = comb.extract %cfgMerged_1_0 from 5 {sv.namehint = "cfgMerged_0_cfg_old_tmp_atomic"} : (i64) -> i1
    %1664 = comb.extract %cfgMerged_1_0 from 6 {sv.namehint = "cfgMerged_0_cfg_old_tmp_c"} : (i64) -> i1
    %1665 = comb.extract %cfgMerged_1_0 from 7 {sv.namehint = "cfgMerged_0_cfg_old_tmp_l"} : (i64) -> i1
    %1666 = comb.mux bin %1665, %1665, %1658 {sv.namehint = "cfgMerged_0_cfgVec_0_l"} : i1
    %1667 = comb.mux bin %1665, %1664, %1657 {sv.namehint = "cfgMerged_0_cfgVec_0_c"} : i1
    %1668 = comb.mux bin %1665, %1663, %1656 {sv.namehint = "cfgMerged_0_cfgVec_0_atomic"} : i1
    %1669 = comb.mux bin %1665, %1661, %1654 {sv.namehint = "cfgMerged_0_cfgVec_0_x"} : i1
    %1670 = comb.mux bin %1665, %1659, %1652 {sv.namehint = "cfgMerged_0_cfgVec_0_r"} : i1
    %1671 = comb.and bin %1653, %1652 {sv.namehint = "_cfgMerged_0_cfgVec_0_w_T"} : i1
    %1672 = comb.mux bin %1665, %1660, %1671 {sv.namehint = "cfgMerged_0_cfgVec_0_w"} : i1
    %1673 = comb.extract %wdata_reg from 4 {sv.namehint = "_cfgMerged_0_cfgVec_0_a_T"} : (i64) -> i1
    %1674 = comb.icmp bin ne %1655, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_0_a_T_1"} : i2
    %1675 = comb.concat %1673, %1674 {sv.namehint = "_cfgMerged_0_cfgVec_0_a_T_2"} : i1, i1
    %1676 = comb.mux bin %1665, %1662, %1675 {sv.namehint = "cfgMerged_0_cfgVec_0_a"} : i2
    %1677 = comb.extract %wdata_reg from 8 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_1_r"} : (i64) -> i1
    %1678 = comb.extract %wdata_reg from 9 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_1_w"} : (i64) -> i1
    %1679 = comb.extract %wdata_reg from 10 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_1_x"} : (i64) -> i1
    %1680 = comb.extract %wdata_reg from 11 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_1_a"} : (i64) -> i2
    %1681 = comb.extract %wdata_reg from 13 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_1_atomic"} : (i64) -> i1
    %1682 = comb.extract %wdata_reg from 14 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_1_c"} : (i64) -> i1
    %1683 = comb.extract %wdata_reg from 15 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_1_l"} : (i64) -> i1
    %1684 = comb.extract %cfgMerged_1_0 from 8 {sv.namehint = "cfgMerged_0_cfg_old_tmp_1_r"} : (i64) -> i1
    %1685 = comb.extract %cfgMerged_1_0 from 9 {sv.namehint = "cfgMerged_0_cfg_old_tmp_1_w"} : (i64) -> i1
    %1686 = comb.extract %cfgMerged_1_0 from 10 {sv.namehint = "cfgMerged_0_cfg_old_tmp_1_x"} : (i64) -> i1
    %1687 = comb.extract %cfgMerged_1_0 from 11 {sv.namehint = "cfgMerged_0_cfg_old_tmp_1_a"} : (i64) -> i2
    %1688 = comb.extract %cfgMerged_1_0 from 13 {sv.namehint = "cfgMerged_0_cfg_old_tmp_1_atomic"} : (i64) -> i1
    %1689 = comb.extract %cfgMerged_1_0 from 14 {sv.namehint = "cfgMerged_0_cfg_old_tmp_1_c"} : (i64) -> i1
    %1690 = comb.extract %cfgMerged_1_0 from 15 {sv.namehint = "cfgMerged_0_cfg_old_tmp_1_l"} : (i64) -> i1
    %1691 = comb.mux bin %1690, %1690, %1683 {sv.namehint = "cfgMerged_0_cfgVec_1_l"} : i1
    %1692 = comb.mux bin %1690, %1689, %1682 {sv.namehint = "cfgMerged_0_cfgVec_1_c"} : i1
    %1693 = comb.mux bin %1690, %1688, %1681 {sv.namehint = "cfgMerged_0_cfgVec_1_atomic"} : i1
    %1694 = comb.mux bin %1690, %1686, %1679 {sv.namehint = "cfgMerged_0_cfgVec_1_x"} : i1
    %1695 = comb.mux bin %1690, %1684, %1677 {sv.namehint = "cfgMerged_0_cfgVec_1_r"} : i1
    %1696 = comb.and bin %1678, %1677 {sv.namehint = "_cfgMerged_0_cfgVec_1_w_T"} : i1
    %1697 = comb.mux bin %1690, %1685, %1696 {sv.namehint = "cfgMerged_0_cfgVec_1_w"} : i1
    %1698 = comb.extract %wdata_reg from 12 {sv.namehint = "_cfgMerged_0_cfgVec_1_a_T"} : (i64) -> i1
    %1699 = comb.icmp bin ne %1680, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_1_a_T_1"} : i2
    %1700 = comb.concat %1698, %1699 {sv.namehint = "_cfgMerged_0_cfgVec_1_a_T_2"} : i1, i1
    %1701 = comb.mux bin %1690, %1687, %1700 {sv.namehint = "cfgMerged_0_cfgVec_1_a"} : i2
    %1702 = comb.extract %wdata_reg from 16 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_2_r"} : (i64) -> i1
    %1703 = comb.extract %wdata_reg from 17 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_2_w"} : (i64) -> i1
    %1704 = comb.extract %wdata_reg from 18 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_2_x"} : (i64) -> i1
    %1705 = comb.extract %wdata_reg from 19 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_2_a"} : (i64) -> i2
    %1706 = comb.extract %wdata_reg from 21 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_2_atomic"} : (i64) -> i1
    %1707 = comb.extract %wdata_reg from 22 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_2_c"} : (i64) -> i1
    %1708 = comb.extract %wdata_reg from 23 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_2_l"} : (i64) -> i1
    %1709 = comb.extract %cfgMerged_1_0 from 16 {sv.namehint = "cfgMerged_0_cfg_old_tmp_2_r"} : (i64) -> i1
    %1710 = comb.extract %cfgMerged_1_0 from 17 {sv.namehint = "cfgMerged_0_cfg_old_tmp_2_w"} : (i64) -> i1
    %1711 = comb.extract %cfgMerged_1_0 from 18 {sv.namehint = "cfgMerged_0_cfg_old_tmp_2_x"} : (i64) -> i1
    %1712 = comb.extract %cfgMerged_1_0 from 19 {sv.namehint = "cfgMerged_0_cfg_old_tmp_2_a"} : (i64) -> i2
    %1713 = comb.extract %cfgMerged_1_0 from 21 {sv.namehint = "cfgMerged_0_cfg_old_tmp_2_atomic"} : (i64) -> i1
    %1714 = comb.extract %cfgMerged_1_0 from 22 {sv.namehint = "cfgMerged_0_cfg_old_tmp_2_c"} : (i64) -> i1
    %1715 = comb.extract %cfgMerged_1_0 from 23 {sv.namehint = "cfgMerged_0_cfg_old_tmp_2_l"} : (i64) -> i1
    %1716 = comb.mux bin %1715, %1715, %1708 {sv.namehint = "cfgMerged_0_cfgVec_2_l"} : i1
    %1717 = comb.mux bin %1715, %1714, %1707 {sv.namehint = "cfgMerged_0_cfgVec_2_c"} : i1
    %1718 = comb.mux bin %1715, %1713, %1706 {sv.namehint = "cfgMerged_0_cfgVec_2_atomic"} : i1
    %1719 = comb.mux bin %1715, %1711, %1704 {sv.namehint = "cfgMerged_0_cfgVec_2_x"} : i1
    %1720 = comb.mux bin %1715, %1709, %1702 {sv.namehint = "cfgMerged_0_cfgVec_2_r"} : i1
    %1721 = comb.and bin %1703, %1702 {sv.namehint = "_cfgMerged_0_cfgVec_2_w_T"} : i1
    %1722 = comb.mux bin %1715, %1710, %1721 {sv.namehint = "cfgMerged_0_cfgVec_2_w"} : i1
    %1723 = comb.extract %wdata_reg from 20 {sv.namehint = "_cfgMerged_0_cfgVec_2_a_T"} : (i64) -> i1
    %1724 = comb.icmp bin ne %1705, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_2_a_T_1"} : i2
    %1725 = comb.concat %1723, %1724 {sv.namehint = "_cfgMerged_0_cfgVec_2_a_T_2"} : i1, i1
    %1726 = comb.mux bin %1715, %1712, %1725 {sv.namehint = "cfgMerged_0_cfgVec_2_a"} : i2
    %1727 = comb.extract %wdata_reg from 24 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_3_r"} : (i64) -> i1
    %1728 = comb.extract %wdata_reg from 25 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_3_w"} : (i64) -> i1
    %1729 = comb.extract %wdata_reg from 26 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_3_x"} : (i64) -> i1
    %1730 = comb.extract %wdata_reg from 27 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_3_a"} : (i64) -> i2
    %1731 = comb.extract %wdata_reg from 29 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_3_atomic"} : (i64) -> i1
    %1732 = comb.extract %wdata_reg from 30 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_3_c"} : (i64) -> i1
    %1733 = comb.extract %wdata_reg from 31 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_3_l"} : (i64) -> i1
    %1734 = comb.extract %cfgMerged_1_0 from 24 {sv.namehint = "cfgMerged_0_cfg_old_tmp_3_r"} : (i64) -> i1
    %1735 = comb.extract %cfgMerged_1_0 from 25 {sv.namehint = "cfgMerged_0_cfg_old_tmp_3_w"} : (i64) -> i1
    %1736 = comb.extract %cfgMerged_1_0 from 26 {sv.namehint = "cfgMerged_0_cfg_old_tmp_3_x"} : (i64) -> i1
    %1737 = comb.extract %cfgMerged_1_0 from 27 {sv.namehint = "cfgMerged_0_cfg_old_tmp_3_a"} : (i64) -> i2
    %1738 = comb.extract %cfgMerged_1_0 from 29 {sv.namehint = "cfgMerged_0_cfg_old_tmp_3_atomic"} : (i64) -> i1
    %1739 = comb.extract %cfgMerged_1_0 from 30 {sv.namehint = "cfgMerged_0_cfg_old_tmp_3_c"} : (i64) -> i1
    %1740 = comb.extract %cfgMerged_1_0 from 31 {sv.namehint = "cfgMerged_0_cfg_old_tmp_3_l"} : (i64) -> i1
    %1741 = comb.mux bin %1740, %1740, %1733 {sv.namehint = "cfgMerged_0_cfgVec_3_l"} : i1
    %1742 = comb.mux bin %1740, %1739, %1732 {sv.namehint = "cfgMerged_0_cfgVec_3_c"} : i1
    %1743 = comb.mux bin %1740, %1738, %1731 {sv.namehint = "cfgMerged_0_cfgVec_3_atomic"} : i1
    %1744 = comb.mux bin %1740, %1736, %1729 {sv.namehint = "cfgMerged_0_cfgVec_3_x"} : i1
    %1745 = comb.mux bin %1740, %1734, %1727 {sv.namehint = "cfgMerged_0_cfgVec_3_r"} : i1
    %1746 = comb.and bin %1728, %1727 {sv.namehint = "_cfgMerged_0_cfgVec_3_w_T"} : i1
    %1747 = comb.mux bin %1740, %1735, %1746 {sv.namehint = "cfgMerged_0_cfgVec_3_w"} : i1
    %1748 = comb.extract %wdata_reg from 28 {sv.namehint = "_cfgMerged_0_cfgVec_3_a_T"} : (i64) -> i1
    %1749 = comb.icmp bin ne %1730, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_3_a_T_1"} : i2
    %1750 = comb.concat %1748, %1749 {sv.namehint = "_cfgMerged_0_cfgVec_3_a_T_2"} : i1, i1
    %1751 = comb.mux bin %1740, %1737, %1750 {sv.namehint = "cfgMerged_0_cfgVec_3_a"} : i2
    %1752 = comb.extract %wdata_reg from 32 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_4_r"} : (i64) -> i1
    %1753 = comb.extract %wdata_reg from 33 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_4_w"} : (i64) -> i1
    %1754 = comb.extract %wdata_reg from 34 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_4_x"} : (i64) -> i1
    %1755 = comb.extract %wdata_reg from 35 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_4_a"} : (i64) -> i2
    %1756 = comb.extract %wdata_reg from 37 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_4_atomic"} : (i64) -> i1
    %1757 = comb.extract %wdata_reg from 38 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_4_c"} : (i64) -> i1
    %1758 = comb.extract %wdata_reg from 39 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_4_l"} : (i64) -> i1
    %1759 = comb.extract %cfgMerged_1_0 from 32 {sv.namehint = "cfgMerged_0_cfg_old_tmp_4_r"} : (i64) -> i1
    %1760 = comb.extract %cfgMerged_1_0 from 33 {sv.namehint = "cfgMerged_0_cfg_old_tmp_4_w"} : (i64) -> i1
    %1761 = comb.extract %cfgMerged_1_0 from 34 {sv.namehint = "cfgMerged_0_cfg_old_tmp_4_x"} : (i64) -> i1
    %1762 = comb.extract %cfgMerged_1_0 from 35 {sv.namehint = "cfgMerged_0_cfg_old_tmp_4_a"} : (i64) -> i2
    %1763 = comb.extract %cfgMerged_1_0 from 37 {sv.namehint = "cfgMerged_0_cfg_old_tmp_4_atomic"} : (i64) -> i1
    %1764 = comb.extract %cfgMerged_1_0 from 38 {sv.namehint = "cfgMerged_0_cfg_old_tmp_4_c"} : (i64) -> i1
    %1765 = comb.extract %cfgMerged_1_0 from 39 {sv.namehint = "cfgMerged_0_cfg_old_tmp_4_l"} : (i64) -> i1
    %1766 = comb.mux bin %1765, %1765, %1758 {sv.namehint = "cfgMerged_0_cfgVec_4_l"} : i1
    %1767 = comb.mux bin %1765, %1764, %1757 {sv.namehint = "cfgMerged_0_cfgVec_4_c"} : i1
    %1768 = comb.mux bin %1765, %1763, %1756 {sv.namehint = "cfgMerged_0_cfgVec_4_atomic"} : i1
    %1769 = comb.mux bin %1765, %1761, %1754 {sv.namehint = "cfgMerged_0_cfgVec_4_x"} : i1
    %1770 = comb.mux bin %1765, %1759, %1752 {sv.namehint = "cfgMerged_0_cfgVec_4_r"} : i1
    %1771 = comb.and bin %1753, %1752 {sv.namehint = "_cfgMerged_0_cfgVec_4_w_T"} : i1
    %1772 = comb.mux bin %1765, %1760, %1771 {sv.namehint = "cfgMerged_0_cfgVec_4_w"} : i1
    %1773 = comb.extract %wdata_reg from 36 {sv.namehint = "_cfgMerged_0_cfgVec_4_a_T"} : (i64) -> i1
    %1774 = comb.icmp bin ne %1755, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_4_a_T_1"} : i2
    %1775 = comb.concat %1773, %1774 {sv.namehint = "_cfgMerged_0_cfgVec_4_a_T_2"} : i1, i1
    %1776 = comb.mux bin %1765, %1762, %1775 {sv.namehint = "cfgMerged_0_cfgVec_4_a"} : i2
    %1777 = comb.extract %wdata_reg from 40 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_5_r"} : (i64) -> i1
    %1778 = comb.extract %wdata_reg from 41 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_5_w"} : (i64) -> i1
    %1779 = comb.extract %wdata_reg from 42 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_5_x"} : (i64) -> i1
    %1780 = comb.extract %wdata_reg from 43 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_5_a"} : (i64) -> i2
    %1781 = comb.extract %wdata_reg from 45 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_5_atomic"} : (i64) -> i1
    %1782 = comb.extract %wdata_reg from 46 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_5_c"} : (i64) -> i1
    %1783 = comb.extract %wdata_reg from 47 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_5_l"} : (i64) -> i1
    %1784 = comb.extract %cfgMerged_1_0 from 40 {sv.namehint = "cfgMerged_0_cfg_old_tmp_5_r"} : (i64) -> i1
    %1785 = comb.extract %cfgMerged_1_0 from 41 {sv.namehint = "cfgMerged_0_cfg_old_tmp_5_w"} : (i64) -> i1
    %1786 = comb.extract %cfgMerged_1_0 from 42 {sv.namehint = "cfgMerged_0_cfg_old_tmp_5_x"} : (i64) -> i1
    %1787 = comb.extract %cfgMerged_1_0 from 43 {sv.namehint = "cfgMerged_0_cfg_old_tmp_5_a"} : (i64) -> i2
    %1788 = comb.extract %cfgMerged_1_0 from 45 {sv.namehint = "cfgMerged_0_cfg_old_tmp_5_atomic"} : (i64) -> i1
    %1789 = comb.extract %cfgMerged_1_0 from 46 {sv.namehint = "cfgMerged_0_cfg_old_tmp_5_c"} : (i64) -> i1
    %1790 = comb.extract %cfgMerged_1_0 from 47 {sv.namehint = "cfgMerged_0_cfg_old_tmp_5_l"} : (i64) -> i1
    %1791 = comb.mux bin %1790, %1790, %1783 {sv.namehint = "cfgMerged_0_cfgVec_5_l"} : i1
    %1792 = comb.mux bin %1790, %1789, %1782 {sv.namehint = "cfgMerged_0_cfgVec_5_c"} : i1
    %1793 = comb.mux bin %1790, %1788, %1781 {sv.namehint = "cfgMerged_0_cfgVec_5_atomic"} : i1
    %1794 = comb.mux bin %1790, %1786, %1779 {sv.namehint = "cfgMerged_0_cfgVec_5_x"} : i1
    %1795 = comb.mux bin %1790, %1784, %1777 {sv.namehint = "cfgMerged_0_cfgVec_5_r"} : i1
    %1796 = comb.and bin %1778, %1777 {sv.namehint = "_cfgMerged_0_cfgVec_5_w_T"} : i1
    %1797 = comb.mux bin %1790, %1785, %1796 {sv.namehint = "cfgMerged_0_cfgVec_5_w"} : i1
    %1798 = comb.extract %wdata_reg from 44 {sv.namehint = "_cfgMerged_0_cfgVec_5_a_T"} : (i64) -> i1
    %1799 = comb.icmp bin ne %1780, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_5_a_T_1"} : i2
    %1800 = comb.concat %1798, %1799 {sv.namehint = "_cfgMerged_0_cfgVec_5_a_T_2"} : i1, i1
    %1801 = comb.mux bin %1790, %1787, %1800 {sv.namehint = "cfgMerged_0_cfgVec_5_a"} : i2
    %1802 = comb.extract %wdata_reg from 48 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_6_r"} : (i64) -> i1
    %1803 = comb.extract %wdata_reg from 49 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_6_w"} : (i64) -> i1
    %1804 = comb.extract %wdata_reg from 50 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_6_x"} : (i64) -> i1
    %1805 = comb.extract %wdata_reg from 51 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_6_a"} : (i64) -> i2
    %1806 = comb.extract %wdata_reg from 53 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_6_atomic"} : (i64) -> i1
    %1807 = comb.extract %wdata_reg from 54 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_6_c"} : (i64) -> i1
    %1808 = comb.extract %wdata_reg from 55 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_6_l"} : (i64) -> i1
    %1809 = comb.extract %cfgMerged_1_0 from 48 {sv.namehint = "cfgMerged_0_cfg_old_tmp_6_r"} : (i64) -> i1
    %1810 = comb.extract %cfgMerged_1_0 from 49 {sv.namehint = "cfgMerged_0_cfg_old_tmp_6_w"} : (i64) -> i1
    %1811 = comb.extract %cfgMerged_1_0 from 50 {sv.namehint = "cfgMerged_0_cfg_old_tmp_6_x"} : (i64) -> i1
    %1812 = comb.extract %cfgMerged_1_0 from 51 {sv.namehint = "cfgMerged_0_cfg_old_tmp_6_a"} : (i64) -> i2
    %1813 = comb.extract %cfgMerged_1_0 from 53 {sv.namehint = "cfgMerged_0_cfg_old_tmp_6_atomic"} : (i64) -> i1
    %1814 = comb.extract %cfgMerged_1_0 from 54 {sv.namehint = "cfgMerged_0_cfg_old_tmp_6_c"} : (i64) -> i1
    %1815 = comb.extract %cfgMerged_1_0 from 55 {sv.namehint = "cfgMerged_0_cfg_old_tmp_6_l"} : (i64) -> i1
    %1816 = comb.mux bin %1815, %1815, %1808 {sv.namehint = "cfgMerged_0_cfgVec_6_l"} : i1
    %1817 = comb.mux bin %1815, %1814, %1807 {sv.namehint = "cfgMerged_0_cfgVec_6_c"} : i1
    %1818 = comb.mux bin %1815, %1813, %1806 {sv.namehint = "cfgMerged_0_cfgVec_6_atomic"} : i1
    %1819 = comb.mux bin %1815, %1811, %1804 {sv.namehint = "cfgMerged_0_cfgVec_6_x"} : i1
    %1820 = comb.mux bin %1815, %1809, %1802 {sv.namehint = "cfgMerged_0_cfgVec_6_r"} : i1
    %1821 = comb.and bin %1803, %1802 {sv.namehint = "_cfgMerged_0_cfgVec_6_w_T"} : i1
    %1822 = comb.mux bin %1815, %1810, %1821 {sv.namehint = "cfgMerged_0_cfgVec_6_w"} : i1
    %1823 = comb.extract %wdata_reg from 52 {sv.namehint = "_cfgMerged_0_cfgVec_6_a_T"} : (i64) -> i1
    %1824 = comb.icmp bin ne %1805, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_6_a_T_1"} : i2
    %1825 = comb.concat %1823, %1824 {sv.namehint = "_cfgMerged_0_cfgVec_6_a_T_2"} : i1, i1
    %1826 = comb.mux bin %1815, %1812, %1825 {sv.namehint = "cfgMerged_0_cfgVec_6_a"} : i2
    %1827 = comb.extract %wdata_reg from 56 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_7_r"} : (i64) -> i1
    %1828 = comb.extract %wdata_reg from 57 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_7_w"} : (i64) -> i1
    %1829 = comb.extract %wdata_reg from 58 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_7_x"} : (i64) -> i1
    %1830 = comb.extract %wdata_reg from 59 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_7_a"} : (i64) -> i2
    %1831 = comb.extract %wdata_reg from 61 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_7_atomic"} : (i64) -> i1
    %1832 = comb.extract %wdata_reg from 62 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_7_c"} : (i64) -> i1
    %1833 = comb.extract %wdata_reg from 63 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_7_l"} : (i64) -> i1
    %1834 = comb.extract %cfgMerged_1_0 from 56 {sv.namehint = "cfgMerged_0_cfg_old_tmp_7_r"} : (i64) -> i1
    %1835 = comb.extract %cfgMerged_1_0 from 57 {sv.namehint = "cfgMerged_0_cfg_old_tmp_7_w"} : (i64) -> i1
    %1836 = comb.extract %cfgMerged_1_0 from 58 {sv.namehint = "cfgMerged_0_cfg_old_tmp_7_x"} : (i64) -> i1
    %1837 = comb.extract %cfgMerged_1_0 from 59 {sv.namehint = "cfgMerged_0_cfg_old_tmp_7_a"} : (i64) -> i2
    %1838 = comb.extract %cfgMerged_1_0 from 61 {sv.namehint = "cfgMerged_0_cfg_old_tmp_7_atomic"} : (i64) -> i1
    %1839 = comb.extract %cfgMerged_1_0 from 62 {sv.namehint = "cfgMerged_0_cfg_old_tmp_7_c"} : (i64) -> i1
    %1840 = comb.extract %cfgMerged_1_0 from 63 {sv.namehint = "cfgMerged_0_cfg_old_tmp_7_l"} : (i64) -> i1
    %1841 = comb.mux bin %1840, %1840, %1833 {sv.namehint = "cfgMerged_0_cfgVec_7_l"} : i1
    %1842 = comb.mux bin %1840, %1839, %1832 {sv.namehint = "cfgMerged_0_cfgVec_7_c"} : i1
    %1843 = comb.mux bin %1840, %1838, %1831 {sv.namehint = "cfgMerged_0_cfgVec_7_atomic"} : i1
    %1844 = comb.mux bin %1840, %1836, %1829 {sv.namehint = "cfgMerged_0_cfgVec_7_x"} : i1
    %1845 = comb.mux bin %1840, %1834, %1827 {sv.namehint = "cfgMerged_0_cfgVec_7_r"} : i1
    %1846 = comb.and bin %1828, %1827 {sv.namehint = "_cfgMerged_0_cfgVec_7_w_T"} : i1
    %1847 = comb.mux bin %1840, %1835, %1846 {sv.namehint = "cfgMerged_0_cfgVec_7_w"} : i1
    %1848 = comb.extract %wdata_reg from 60 {sv.namehint = "_cfgMerged_0_cfgVec_7_a_T"} : (i64) -> i1
    %1849 = comb.icmp bin ne %1830, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_7_a_T_1"} : i2
    %1850 = comb.concat %1848, %1849 {sv.namehint = "_cfgMerged_0_cfgVec_7_a_T_2"} : i1, i1
    %1851 = comb.mux bin %1840, %1837, %1850 {sv.namehint = "cfgMerged_0_cfgVec_7_a"} : i2
    %1852 = comb.concat %1841, %1842, %1843, %1851, %1844, %1847, %1845, %1816, %1817, %1818, %1826, %1819, %1822, %1820, %1791, %1792, %1793, %1801, %1794, %1797, %1795, %1766, %1767, %1768, %1776, %1769, %1772, %1770, %1741, %1742, %1743, %1751, %1744, %1747, %1745, %1716, %1717, %1718, %1726, %1719, %1722, %1720, %1691, %1692, %1693, %1701, %1694, %1697, %1695, %1666, %1667, %1668, %1676, %1669, %1672, %1670 {sv.namehint = "_cfgMerged_0_T_20"} : i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1
    %1853 = comb.mux bin %wen_reg_66, %1852, %cfgMerged_1_0 : i64
    %1854 = comb.and bin %469, %786 {sv.namehint = "_wen_reg_T_135"} : i1
    %wen_reg_67 = seq.firreg %1854 clock %clock : i1
    %1855 = comb.extract %fcsr from 0 {sv.namehint = "fcsr_fcsrOld_1_fflags"} : (i64) -> i5
    %1856 = comb.extract %fcsr from 8 {sv.namehint = "fcsr_fcsrOld_1_reserved"} : (i64) -> i56
    %1857 = comb.extract %wdata_reg from 0 {sv.namehint = "fcsr_fcsrOld_1_frm"} : (i64) -> i3
    %1858 = comb.concat %1856, %1857, %1855 {sv.namehint = "_fcsr_T_9"} : i56, i3, i5
    %1859 = comb.mux bin %wen_reg_67, %1858, %1429 : i64
    %1860 = comb.and bin %469, %787 {sv.namehint = "_wen_reg_T_137"} : i1
    %wen_reg_68 = seq.firreg %1860 clock %clock : i1
    %1861 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_2_T"} : i64
    %1862 = comb.and bin %perfEvents_2, %c540432780724273920_i64 {sv.namehint = "_perfEvents_2_T_2"} : i64
    %1863 = comb.or bin %1861, %1862 {sv.namehint = "_perfEvents_2_T_3"} : i64
    %1864 = comb.mux bin %wen_reg_68, %1863, %perfEvents_2 : i64
    %1865 = comb.and bin %469, %788 {sv.namehint = "_wen_reg_T_139"} : i1
    %wen_reg_69 = seq.firreg %1865 clock %clock : i1
    %1866 = comb.icmp bin eq %70, %c1_i2 {sv.namehint = "_addr_9_T_4"} : i2
    %1867 = comb.and bin %71, %1866 {sv.namehint = "_addr_9_T_5"} : i1
    %1868 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1869 = comb.xor %wen_reg_69, %true : i1
    %1870 = comb.or %1869, %69, %1867 : i1
    %1871 = comb.mux bin %1870, %addr_1_9, %1868 : i34
    %1872 = comb.and bin %469, %789 {sv.namehint = "_wen_reg_T_141"} : i1
    %wen_reg_70 = seq.firreg %1872 clock %clock : i1
    %1873 = comb.and bin %wdata_reg, %c-3_i64 {sv.namehint = "_mtvec_T"} : i64
    %1874 = comb.and bin %mtvec, %c2_i64 {sv.namehint = "_mtvec_T_2"} : i64
    %1875 = comb.or bin %1873, %1874 {sv.namehint = "_mtvec_T_3"} : i64
    %1876 = comb.mux bin %wen_reg_70, %1875, %mtvec : i64
    %1877 = comb.and bin %469, %790 {sv.namehint = "_wen_reg_T_143"} : i1
    %wen_reg_71 = seq.firreg %1877 clock %clock : i1
    %1878 = comb.icmp bin eq %91, %c1_i2 {sv.namehint = "_addr_4_T_13"} : i2
    %1879 = comb.and bin %92, %1878 {sv.namehint = "_addr_4_T_14"} : i1
    %1880 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1881 = comb.xor %wen_reg_71, %true : i1
    %1882 = comb.or %1881, %90, %1879 : i1
    %1883 = comb.mux bin %1882, %addr_2_4, %1880 : i34
    %1884 = comb.and bin %469, %791 {sv.namehint = "_wen_reg_T_145"} : i1
    %wen_reg_72 = seq.firreg %1884 clock %clock : i1
    %1885 = comb.icmp bin eq %101, %c1_i2 {sv.namehint = "_addr_9_T_13"} : i2
    %1886 = comb.and bin %102, %1885 {sv.namehint = "_addr_9_T_14"} : i1
    %1887 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1888 = comb.xor %wen_reg_72, %true : i1
    %1889 = comb.or %1888, %100, %1886 : i1
    %1890 = comb.mux bin %1889, %addr_2_9, %1887 : i34
    %1891 = comb.and bin %469, %792 {sv.namehint = "_wen_reg_T_147"} : i1
    %wen_reg_73 = seq.firreg %1891 clock %clock : i1
    %1892 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_21_T"} : i64
    %1893 = comb.and bin %perfEvents_21, %c540432780724273920_i64 {sv.namehint = "_perfEvents_21_T_2"} : i64
    %1894 = comb.or bin %1892, %1893 {sv.namehint = "_perfEvents_21_T_3"} : i64
    %1895 = comb.mux bin %wen_reg_73, %1894, %perfEvents_21 : i64
    %1896 = comb.and bin %469, %793 {sv.namehint = "_wen_reg_T_149"} : i1
    %wen_reg_74 = seq.firreg %1896 clock %clock : i1
    %1897 = comb.mux bin %wen_reg_74, %wdata_reg, %REG_11 : i64
    %1898 = comb.and bin %469, %794 {sv.namehint = "_wen_reg_T_151"} : i1
    %wen_reg_75 = seq.firreg %1898 clock %clock : i1
    %1899 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_16_T"} : i64
    %1900 = comb.and bin %perfEvents_16, %c540432780724273920_i64 {sv.namehint = "_perfEvents_16_T_2"} : i64
    %1901 = comb.or bin %1899, %1900 {sv.namehint = "_perfEvents_16_T_3"} : i64
    %1902 = comb.mux bin %wen_reg_75, %1901, %perfEvents_16 : i64
    %1903 = comb.and bin %469, %795 {sv.namehint = "_wen_reg_T_153"} : i1
    %wen_reg_76 = seq.firreg %1903 clock %clock : i1
    %1904 = comb.and bin %wdata_reg, %c2730_i64 {sv.namehint = "_mie_T_4"} : i64
    %1905 = comb.and bin %mie, %c-2731_i64 {sv.namehint = "_mie_T_6"} : i64
    %1906 = comb.or bin %1904, %1905 {sv.namehint = "_mie_T_7"} : i64
    %1907 = comb.mux bin %wen_reg_76, %1906, %1471 : i64
    %1908 = comb.and bin %469, %796 {sv.namehint = "_wen_reg_T_155"} : i1
    %wen_reg_77 = seq.firreg %1908 clock %clock : i1
    %1909 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_23_T"} : i64
    %1910 = comb.and bin %perfEvents_23, %c540432780724273920_i64 {sv.namehint = "_perfEvents_23_T_2"} : i64
    %1911 = comb.or bin %1909, %1910 {sv.namehint = "_perfEvents_23_T_3"} : i64
    %1912 = comb.mux bin %wen_reg_77, %1911, %perfEvents_23 : i64
    %1913 = comb.and bin %469, %797 {sv.namehint = "_wen_reg_T_157"} : i1
    %wen_reg_78 = seq.firreg %1913 clock %clock : i1
    %1914 = comb.icmp bin eq %80, %c1_i2 {sv.namehint = "_addr_14_T_13"} : i2
    %1915 = comb.and bin %81, %1914 {sv.namehint = "_addr_14_T_14"} : i1
    %1916 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1917 = comb.xor %wen_reg_78, %true : i1
    %1918 = comb.or %1917, %79, %1915 : i1
    %1919 = comb.mux bin %1918, %addr_1_14, %1916 : i34
    %1920 = comb.and bin %469, %798 {sv.namehint = "_wen_reg_T_159"} : i1
    %wen_reg_79 = seq.firreg %1920 clock %clock : i1
    %1921 = comb.mux bin %wen_reg_79, %wdata_reg, %REG_16 : i64
    %1922 = comb.and bin %469, %799 {sv.namehint = "_wen_reg_T_161"} : i1
    %wen_reg_80 = seq.firreg %1922 clock %clock : i1
    %1923 = comb.mux bin %wen_reg_80, %wdata_reg, %280 : i64
    %1924 = comb.and bin %469, %800 {sv.namehint = "_wen_reg_T_163"} : i1
    %wen_reg_81 = seq.firreg %1924 clock %clock : i1
    %1925 = comb.icmp bin eq %93, %c1_i2 {sv.namehint = "_addr_5_T_13"} : i2
    %1926 = comb.and bin %94, %1925 {sv.namehint = "_addr_5_T_14"} : i1
    %1927 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1928 = comb.xor %wen_reg_81, %true : i1
    %1929 = comb.or %1928, %92, %1926 : i1
    %1930 = comb.mux bin %1929, %addr_2_5, %1927 : i34
    %1931 = comb.and bin %469, %801 {sv.namehint = "_wen_reg_T_165"} : i1
    %wen_reg_82 = seq.firreg %1931 clock %clock : i1
    %1932 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_1_T"} : i64
    %1933 = comb.and bin %perfEvents_1, %c540432780724273920_i64 {sv.namehint = "_perfEvents_1_T_2"} : i64
    %1934 = comb.or bin %1932, %1933 {sv.namehint = "_perfEvents_1_T_3"} : i64
    %1935 = comb.mux bin %wen_reg_82, %1934, %perfEvents_1 : i64
    %1936 = comb.and bin %469, %802 {sv.namehint = "_wen_reg_T_167"} : i1
    %wen_reg_83 = seq.firreg %1936 clock %clock : i1
    %1937 = comb.icmp bin eq %58, %c1_i2 {sv.namehint = "_addr_3_T_13"} : i2
    %1938 = comb.and bin %59, %1937 {sv.namehint = "_addr_3_T_14"} : i1
    %1939 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1940 = comb.xor %wen_reg_83, %true : i1
    %1941 = comb.or %1940, %57, %1938 : i1
    %1942 = comb.mux bin %1941, %addr_1_3, %1939 : i34
    %1943 = comb.and bin %469, %803 {sv.namehint = "_wen_reg_T_169"} : i1
    %wen_reg_84 = seq.firreg %1943 clock %clock : i1
    %1944 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_28_T"} : i64
    %1945 = comb.and bin %perfEvents_28, %c540432780724273920_i64 {sv.namehint = "_perfEvents_28_T_2"} : i64
    %1946 = comb.or bin %1944, %1945 {sv.namehint = "_perfEvents_28_T_3"} : i64
    %1947 = comb.mux bin %wen_reg_84, %1946, %perfEvents_28 : i64
    %1948 = comb.and bin %469, %804 {sv.namehint = "_wen_reg_T_171"} : i1
    %wen_reg_85 = seq.firreg %1948 clock %clock : i1
    %1949 = comb.mux bin %wen_reg_85, %wdata_reg, %REG_20 : i64
    %1950 = comb.and bin %469, %805 {sv.namehint = "_wen_reg_T_173"} : i1
    %wen_reg_86 = seq.firreg %1950 clock %clock : i1
    %1951 = comb.mux bin %wen_reg_86, %wdata_reg, %352 : i64
    %1952 = comb.and bin %469, %806 {sv.namehint = "_wen_reg_T_175"} : i1
    %wen_reg_87 = seq.firreg %1952 clock %clock : i1
    %1953 = comb.mux bin %wen_reg_87, %wdata_reg, %dpc : i64
    %1954 = comb.and bin %469, %807 {sv.namehint = "_wen_reg_T_177"} : i1
    %wen_reg_88 = seq.firreg %1954 clock %clock : i1
    %1955 = comb.mux bin %wen_reg_88, %wdata_reg, %262 : i64
    %1956 = comb.and bin %469, %808 {sv.namehint = "_wen_reg_T_179"} : i1
    %wen_reg_89 = seq.firreg %1956 clock %clock : i1
    %1957 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_8_T"} : i64
    %1958 = comb.and bin %perfEvents_8, %c540432780724273920_i64 {sv.namehint = "_perfEvents_8_T_2"} : i64
    %1959 = comb.or bin %1957, %1958 {sv.namehint = "_perfEvents_8_T_3"} : i64
    %1960 = comb.mux bin %wen_reg_89, %1959, %perfEvents_8 : i64
    %1961 = comb.and bin %469, %809 {sv.namehint = "_wen_reg_T_181"} : i1
    %wen_reg_90 = seq.firreg %1961 clock %clock : i1
    %1962 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_13_T"} : i64
    %1963 = comb.and bin %perfEvents_13, %c540432780724273920_i64 {sv.namehint = "_perfEvents_13_T_2"} : i64
    %1964 = comb.or bin %1962, %1963 {sv.namehint = "_perfEvents_13_T_3"} : i64
    %1965 = comb.mux bin %wen_reg_90, %1964, %perfEvents_13 : i64
    %1966 = comb.and bin %469, %812 {sv.namehint = "_wen_reg_T_183"} : i1
    %wen_reg_91 = seq.firreg %1966 clock %clock : i1
    %1967 = comb.mux bin %wen_reg_91, %wdata_reg, %stval : i64
    %1968 = comb.and bin %469, %813 {sv.namehint = "_wen_reg_T_185"} : i1
    %wen_reg_92 = seq.firreg %1968 clock %clock : i1
    %1969 = comb.icmp bin eq %85, %c1_i2 {sv.namehint = "_addr_1_T_13"} : i2
    %1970 = comb.and bin %86, %1969 {sv.namehint = "_addr_1_T_14"} : i1
    %1971 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1972 = comb.xor %wen_reg_92, %true : i1
    %1973 = comb.or %1972, %84, %1970 : i1
    %1974 = comb.mux bin %1973, %addr_2_1, %1971 : i34
    %1975 = comb.and bin %469, %814 {sv.namehint = "_wen_reg_T_187"} : i1
    %wen_reg_93 = seq.firreg %1975 clock %clock : i1
    %1976 = comb.mux bin %wen_reg_93, %wdata_reg, %370 : i64
    %1977 = comb.and bin %469, %815 {sv.namehint = "_wen_reg_T_189"} : i1
    %wen_reg_94 = seq.firreg %1977 clock %clock : i1
    %1978 = comb.icmp bin ult %wdata_reg, %c10_i64 {sv.namehint = "_tselectPhy_T_4"} : i64
    %1979 = comb.extract %wdata_reg from 0 {sv.namehint = "_tselectPhy_T_5"} : (i64) -> i4
    %1980 = comb.and bin %wen_reg_94, %1978 : i1
    %1981 = comb.mux bin %1980, %1979, %tselectPhy : i4
    %1982 = comb.and bin %469, %816 {sv.namehint = "_wen_reg_T_191"} : i1
    %wen_reg_95 = seq.firreg %1982 clock %clock : i1
    %1983 = comb.mux bin %wen_reg_95, %wdata_reg, %slvpredctl : i64
    %1984 = comb.and bin %469, %817 {sv.namehint = "_wen_reg_T_193"} : i1
    %wen_reg_96 = seq.firreg %1984 clock %clock : i1
    %1985 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %1986 = comb.xor %wen_reg_96, %true : i1
    %1987 = comb.or %1986, %81 : i1
    %1988 = comb.mux bin %1987, %addr_1_15, %1985 : i34
    %1989 = comb.and bin %469, %818 {sv.namehint = "_wen_reg_T_195"} : i1
    %wen_reg_97 = seq.firreg %1989 clock %clock : i1
    %1990 = comb.mux bin %wen_reg_97, %wdata_reg, %REG_2 : i64
    %1991 = comb.and bin %469, %819 {sv.namehint = "_wen_reg_T_197"} : i1
    %wen_reg_98 = seq.firreg %1991 clock %clock : i1
    %1992 = comb.extract %fcsr from 8 {sv.namehint = "fcsr_fcsrOld_2_reserved"} : (i64) -> i56
    %1993 = comb.extract %wdata_reg from 0 : (i64) -> i8
    %1994 = comb.concat %1992, %1993 {sv.namehint = "_fcsr_T_20"} : i56, i8
    %1995 = comb.mux bin %wen_reg_98, %1994, %1859 : i64
    %1996 = comb.and bin %469, %820 {sv.namehint = "_wen_reg_T_199"} : i1
    %wen_reg_99 = seq.firreg %1996 clock %clock : i1
    %1997 = comb.mux bin %wen_reg_99, %wdata_reg, %REG_9 : i64
    %1998 = comb.and bin %469, %821 {sv.namehint = "_wen_reg_T_201"} : i1
    %wen_reg_100 = seq.firreg %1998 clock %clock : i1
    %1999 = comb.extract %wdata_reg from 1 : (i64) -> i22
    %2000 = comb.and %1999, %c-49963_i22 : i22
    %2001 = comb.extract %mstatus from 0 : (i64) -> i63
    %2002 = comb.and %2001, %c-8288683_i63 : i63
    %2003 = comb.concat %c0_i40, %2000, %false : i40, i22, i1
    %2004 = comb.or %2003, %2002 {sv.namehint = "_mstatus_mstatusNew_T_7"} : i63
    %2005 = comb.extract %2004 from 13 {sv.namehint = "mstatus_mstatusOld_1_fs"} : (i63) -> i2
    %2006 = comb.extract %2004 from 15 {sv.namehint = "mstatus_mstatusOld_1_xs"} : (i63) -> i2
    %2007 = comb.icmp bin eq %2006, %c-1_i2 {sv.namehint = "_mstatus_mstatusNew_T_4"} : i2
    %2008 = comb.icmp bin eq %2005, %c-1_i2 {sv.namehint = "_mstatus_mstatusNew_T_5"} : i2
    %2009 = comb.or bin %2007, %2008 {sv.namehint = "_mstatus_mstatusNew_T_6"} : i1
    %2010 = comb.concat %2009, %2004 {sv.namehint = "mstatus_mstatusNew_1"} : i1, i63
    %2011 = comb.mux bin %wen_reg_100, %2010, %1633 : i64
    %2012 = comb.and bin %469, %822 {sv.namehint = "_wen_reg_T_203"} : i1
    %wen_reg_101 = seq.firreg %2012 clock %clock : i1
    %2013 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_24_T"} : i64
    %2014 = comb.and bin %perfEvents_24, %c540432780724273920_i64 {sv.namehint = "_perfEvents_24_T_2"} : i64
    %2015 = comb.or bin %2013, %2014 {sv.namehint = "_perfEvents_24_T_3"} : i64
    %2016 = comb.mux bin %wen_reg_101, %2015, %perfEvents_24 : i64
    %2017 = comb.and bin %469, %823 {sv.namehint = "_wen_reg_T_205"} : i1
    %wen_reg_102 = seq.firreg %2017 clock %clock : i1
    %2018 = comb.mux bin %wen_reg_102, %wdata_reg, %328 : i64
    %2019 = comb.and bin %469, %824 {sv.namehint = "_wen_reg_T_207"} : i1
    %wen_reg_103 = seq.firreg %2019 clock %clock : i1
    %2020 = comb.icmp bin eq %109, %c1_i2 {sv.namehint = "_addr_13_T_13"} : i2
    %2021 = comb.and bin %110, %2020 {sv.namehint = "_addr_13_T_14"} : i1
    %2022 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %2023 = comb.xor %wen_reg_103, %true : i1
    %2024 = comb.or %2023, %108, %2021 : i1
    %2025 = comb.mux bin %2024, %addr_2_13, %2022 : i34
    %2026 = comb.and bin %469, %825 {sv.namehint = "_wen_reg_T_209"} : i1
    %wen_reg_104 = seq.firreg %2026 clock %clock : i1
    %2027 = comb.mux bin %wen_reg_104, %wdata_reg, %224 : i64
    %2028 = comb.and bin %469, %826 {sv.namehint = "_wen_reg_T_211"} : i1
    %wen_reg_105 = seq.firreg %2028 clock %clock : i1
    %2029 = comb.icmp bin eq %52, %c1_i2 {sv.namehint = "_addr_0_T_13"} : i2
    %2030 = comb.and bin %53, %2029 {sv.namehint = "_addr_0_T_14"} : i1
    %2031 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %2032 = comb.xor %wen_reg_105, %true : i1
    %2033 = comb.or %2032, %51, %2030 : i1
    %2034 = comb.mux bin %2033, %addr_1_0, %2031 : i34
    %2035 = comb.and bin %469, %827 {sv.namehint = "_wen_reg_T_213"} : i1
    %wen_reg_106 = seq.firreg %2035 clock %clock : i1
    %2036 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_9_T"} : i64
    %2037 = comb.and bin %perfEvents_9, %c540432780724273920_i64 {sv.namehint = "_perfEvents_9_T_2"} : i64
    %2038 = comb.or bin %2036, %2037 {sv.namehint = "_perfEvents_9_T_3"} : i64
    %2039 = comb.mux bin %wen_reg_106, %2038, %perfEvents_9 : i64
    %2040 = comb.and bin %469, %828 {sv.namehint = "_wen_reg_T_215"} : i1
    %wen_reg_107 = seq.firreg %2040 clock %clock : i1
    %2041 = comb.mux bin %wen_reg_107, %wdata_reg, %sbpctl : i64
    %2042 = comb.and bin %469, %829 {sv.namehint = "_wen_reg_T_217"} : i1
    %wen_reg_108 = seq.firreg %2042 clock %clock : i1
    %2043 = comb.mux bin %wen_reg_108, %wdata_reg, %394 : i64
    %2044 = comb.and bin %469, %830 {sv.namehint = "_wen_reg_T_219"} : i1
    %wen_reg_109 = seq.firreg %2044 clock %clock : i1
    %2045 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_20_T"} : i64
    %2046 = comb.and bin %perfEvents_20, %c540432780724273920_i64 {sv.namehint = "_perfEvents_20_T_2"} : i64
    %2047 = comb.or bin %2045, %2046 {sv.namehint = "_perfEvents_20_T_3"} : i64
    %2048 = comb.mux bin %wen_reg_109, %2047, %perfEvents_20 : i64
    %2049 = comb.and bin %469, %831 {sv.namehint = "_wen_reg_T_221"} : i1
    %wen_reg_110 = seq.firreg %2049 clock %clock : i1
    %2050 = comb.icmp bin eq %72, %c1_i2 {sv.namehint = "_addr_10_T_13"} : i2
    %2051 = comb.and bin %73, %2050 {sv.namehint = "_addr_10_T_14"} : i1
    %2052 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %2053 = comb.xor %wen_reg_110, %true : i1
    %2054 = comb.or %2053, %71, %2051 : i1
    %2055 = comb.mux bin %2054, %addr_1_10, %2052 : i34
    %2056 = comb.and bin %469, %832 {sv.namehint = "_wen_reg_T_223"} : i1
    %wen_reg_111 = seq.firreg %2056 clock %clock : i1
    %2057 = comb.mux bin %wen_reg_111, %wdata_reg, %244 : i64
    %2058 = comb.and bin %469, %833 {sv.namehint = "_wen_reg_T_225"} : i1
    %wen_reg_112 = seq.firreg %2058 clock %clock : i1
    %2059 = comb.mux bin %wen_reg_112, %wdata_reg, %REG_5 : i64
    %2060 = comb.and bin %469, %834 {sv.namehint = "_wen_reg_T_227"} : i1
    %wen_reg_113 = seq.firreg %2060 clock %clock : i1
    %2061 = comb.mux bin %wen_reg_113, %wdata_reg, %304 : i64
    %2062 = comb.and bin %469, %835 {sv.namehint = "_wen_reg_T_229"} : i1
    %wen_reg_114 = seq.firreg %2062 clock %clock : i1
    %2063 = comb.icmp bin eq %66, %c1_i2 {sv.namehint = "_addr_7_T_13"} : i2
    %2064 = comb.and bin %67, %2063 {sv.namehint = "_addr_7_T_14"} : i1
    %2065 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %2066 = comb.xor %wen_reg_114, %true : i1
    %2067 = comb.or %2066, %65, %2064 : i1
    %2068 = comb.mux bin %2067, %addr_1_7, %2065 : i34
    %2069 = comb.and bin %469, %836 {sv.namehint = "_wen_reg_T_231"} : i1
    %wen_reg_115 = seq.firreg %2069 clock %clock : i1
    %2070 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_5_T"} : i64
    %2071 = comb.and bin %perfEvents_5, %c540432780724273920_i64 {sv.namehint = "_perfEvents_5_T_2"} : i64
    %2072 = comb.or bin %2070, %2071 {sv.namehint = "_perfEvents_5_T_3"} : i64
    %2073 = comb.mux bin %wen_reg_115, %2072, %perfEvents_5 : i64
    %2074 = comb.and bin %469, %837 {sv.namehint = "_wen_reg_T_233"} : i1
    %wen_reg_116 = seq.firreg %2074 clock %clock : i1
    %2075 = comb.mux bin %wen_reg_116, %wdata_reg, %346 : i64
    %2076 = comb.and bin %469, %838 {sv.namehint = "_wen_reg_T_235"} : i1
    %wen_reg_117 = seq.firreg %2076 clock %clock : i1
    %2077 = comb.mux bin %wen_reg_117, %wdata_reg, %376 : i64
    %2078 = comb.and bin %469, %839 {sv.namehint = "_wen_reg_T_237"} : i1
    %wen_reg_118 = seq.firreg %2078 clock %clock : i1
    %2079 = comb.mux bin %wen_reg_118, %wdata_reg, %REG_10 : i64
    %2080 = comb.and bin %469, %840 {sv.namehint = "_wen_reg_T_239"} : i1
    %wen_reg_119 = seq.firreg %2080 clock %clock : i1
    %2081 = comb.mux bin %wen_reg_119, %wdata_reg, %226 : i64
    %2082 = comb.and bin %469, %841 {sv.namehint = "_wen_reg_T_241"} : i1
    %wen_reg_120 = seq.firreg %2082 clock %clock : i1
    %2083 = comb.mux bin %wen_reg_120, %wdata_reg, %286 : i64
    %2084 = comb.and bin %469, %842 {sv.namehint = "_wen_reg_T_243"} : i1
    %wen_reg_121 = seq.firreg %2084 clock %clock : i1
    %2085 = comb.and bin %wdata_reg, %c546_i64 {sv.namehint = "_mideleg_T"} : i64
    %2086 = comb.and bin %mideleg, %c-547_i64 {sv.namehint = "_mideleg_T_2"} : i64
    %2087 = comb.or bin %2085, %2086 {sv.namehint = "_mideleg_T_3"} : i64
    %2088 = comb.mux bin %wen_reg_121, %2087, %mideleg : i64
    %2089 = comb.and bin %469, %843 {sv.namehint = "_wen_reg_T_245"} : i1
    %wen_reg_122 = seq.firreg %2089 clock %clock : i1
    %2090 = comb.icmp bin eq %95, %c1_i2 {sv.namehint = "_addr_6_T_4"} : i2
    %2091 = comb.and bin %96, %2090 {sv.namehint = "_addr_6_T_5"} : i1
    %2092 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %2093 = comb.xor %wen_reg_122, %true : i1
    %2094 = comb.or %2093, %94, %2091 : i1
    %2095 = comb.mux bin %2094, %addr_2_6, %2092 : i34
    %2096 = comb.and bin %469, %844 {sv.namehint = "_wen_reg_T_247"} : i1
    %wen_reg_123 = seq.firreg %2096 clock %clock : i1
    %2097 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_10_T"} : i64
    %2098 = comb.and bin %perfEvents_10, %c540432780724273920_i64 {sv.namehint = "_perfEvents_10_T_2"} : i64
    %2099 = comb.or bin %2097, %2098 {sv.namehint = "_perfEvents_10_T_3"} : i64
    %2100 = comb.mux bin %wen_reg_123, %2099, %perfEvents_10 : i64
    %2101 = comb.and bin %469, %845 {sv.namehint = "_wen_reg_T_249"} : i1
    %wen_reg_124 = seq.firreg %2101 clock %clock : i1
    %2102 = comb.mux bin %wen_reg_124, %wdata_reg, %srnctl : i64
    %2103 = comb.and bin %469, %846 {sv.namehint = "_wen_reg_T_251"} : i1
    %wen_reg_125 = seq.firreg %2103 clock %clock : i1
    %2104 = comb.mux bin %wen_reg_125, %wdata_reg, %REG_17 : i64
    %2105 = comb.and bin %469, %847 {sv.namehint = "_wen_reg_T_253"} : i1
    %wen_reg_126 = seq.firreg %2105 clock %clock : i1
    %2106 = comb.icmp bin eq %56, %c1_i2 {sv.namehint = "_addr_2_T_4"} : i2
    %2107 = comb.and bin %57, %2106 {sv.namehint = "_addr_2_T_5"} : i1
    %2108 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %2109 = comb.xor %wen_reg_126, %true : i1
    %2110 = comb.or %2109, %55, %2107 : i1
    %2111 = comb.mux bin %2110, %addr_1_2, %2108 : i34
    %2112 = comb.and bin %469, %848 {sv.namehint = "_wen_reg_T_255"} : i1
    %wen_reg_127 = seq.firreg %2112 clock %clock : i1
    %2113 = comb.mux bin %wen_reg_127, %wdata_reg, %256 : i64
    %2114 = comb.and bin %469, %849 {sv.namehint = "_wen_reg_T_257"} : i1
    %wen_reg_128 = seq.firreg %2114 clock %clock : i1
    %2115 = comb.icmp bin eq %107, %c1_i2 {sv.namehint = "_addr_12_T_13"} : i2
    %2116 = comb.and bin %108, %2115 {sv.namehint = "_addr_12_T_14"} : i1
    %2117 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %2118 = comb.xor %wen_reg_128, %true : i1
    %2119 = comb.or %2118, %106, %2116 : i1
    %2120 = comb.mux bin %2119, %addr_2_12, %2117 : i34
    %2121 = comb.and bin %469, %851 {sv.namehint = "_wen_reg_T_259"} : i1
    %wen_reg_129 = seq.firreg %2121 clock %clock : i1
    %2122 = comb.mux bin %wen_reg_129, %wdata_reg, %REG_12 : i64
    %2123 = comb.and bin %469, %852 {sv.namehint = "_wen_reg_T_261"} : i1
    %wen_reg_130 = seq.firreg %2123 clock %clock : i1
    %2124 = comb.mux bin %wen_reg_130, %wdata_reg, %mscratch : i64
    %2125 = comb.and bin %469, %853 {sv.namehint = "_wen_reg_T_263"} : i1
    %wen_reg_131 = seq.firreg %2125 clock %clock : i1
    %2126 = comb.icmp bin eq %87, %c1_i2 {sv.namehint = "_addr_2_T_13"} : i2
    %2127 = comb.and bin %88, %2126 {sv.namehint = "_addr_2_T_14"} : i1
    %2128 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %2129 = comb.xor %wen_reg_131, %true : i1
    %2130 = comb.or %2129, %86, %2127 : i1
    %2131 = comb.mux bin %2130, %addr_2_2, %2128 : i34
    %2132 = comb.and bin %469, %854 {sv.namehint = "_wen_reg_T_265"} : i1
    %wen_reg_132 = seq.firreg %2132 clock %clock : i1
    %2133 = comb.mux bin %wen_reg_132, %wdata_reg, %mcountinhibit : i64
    %2134 = comb.and bin %469, %855 {sv.namehint = "_wen_reg_T_267"} : i1
    %wen_reg_133 = seq.firreg %2134 clock %clock : i1
    %2135 = comb.icmp bin eq %105, %c1_i2 {sv.namehint = "_addr_11_T_4"} : i2
    %2136 = comb.and bin %106, %2135 {sv.namehint = "_addr_11_T_5"} : i1
    %2137 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %2138 = comb.xor %wen_reg_133, %true : i1
    %2139 = comb.or %2138, %104, %2136 : i1
    %2140 = comb.mux bin %2139, %addr_2_11, %2137 : i34
    %2141 = comb.and bin %469, %856 {sv.namehint = "_wen_reg_T_269"} : i1
    %wen_reg_134 = seq.firreg %2141 clock %clock : i1
    %2142 = comb.and bin %wdata_reg, %c136_i64 {sv.namehint = "_tControlPhy_T"} : i64
    %2143 = comb.and bin %tControlPhy, %c-137_i64 {sv.namehint = "_tControlPhy_T_2"} : i64
    %2144 = comb.or bin %2142, %2143 {sv.namehint = "_tControlPhy_T_3"} : i64
    %2145 = comb.mux bin %wen_reg_134, %2144, %tControlPhy : i64
    %2146 = comb.and bin %469, %858 {sv.namehint = "_wen_reg_T_271"} : i1
    %wen_reg_135 = seq.firreg %2146 clock %clock : i1
    %2147 = comb.and bin %wdata_reg, %c-2_i64 {sv.namehint = "_mepc_T"} : i64
    %2148 = comb.and bin %mepc, %c1_i64 {sv.namehint = "_mepc_T_2"} : i64
    %2149 = comb.or bin %2147, %2148 {sv.namehint = "_mepc_T_3"} : i64
    %2150 = comb.mux bin %wen_reg_135, %2149, %mepc : i64
    %2151 = comb.and bin %469, %859 {sv.namehint = "_wen_reg_T_273"} : i1
    %wen_reg_136 = seq.firreg %2151 clock %clock : i1
    %2152 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_15_T"} : i64
    %2153 = comb.and bin %perfEvents_15, %c540432780724273920_i64 {sv.namehint = "_perfEvents_15_T_2"} : i64
    %2154 = comb.or bin %2152, %2153 {sv.namehint = "_perfEvents_15_T_3"} : i64
    %2155 = comb.mux bin %wen_reg_136, %2154, %perfEvents_15 : i64
    %2156 = comb.and bin %469, %860 {sv.namehint = "_wen_reg_T_275"} : i1
    %wen_reg_137 = seq.firreg %2156 clock %clock : i1
    %2157 = comb.extract %wdata_reg from 0 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_8_r"} : (i64) -> i1
    %2158 = comb.extract %wdata_reg from 1 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_8_w"} : (i64) -> i1
    %2159 = comb.extract %wdata_reg from 2 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_8_x"} : (i64) -> i1
    %2160 = comb.extract %wdata_reg from 3 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_8_a"} : (i64) -> i2
    %2161 = comb.extract %wdata_reg from 5 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_8_atomic"} : (i64) -> i1
    %2162 = comb.extract %wdata_reg from 6 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_8_c"} : (i64) -> i1
    %2163 = comb.extract %wdata_reg from 7 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_8_l"} : (i64) -> i1
    %2164 = comb.extract %cfgMerged_1_1 from 0 {sv.namehint = "cfgMerged_1_cfg_old_tmp_8_r"} : (i64) -> i1
    %2165 = comb.extract %cfgMerged_1_1 from 1 {sv.namehint = "cfgMerged_1_cfg_old_tmp_8_w"} : (i64) -> i1
    %2166 = comb.extract %cfgMerged_1_1 from 2 {sv.namehint = "cfgMerged_1_cfg_old_tmp_8_x"} : (i64) -> i1
    %2167 = comb.extract %cfgMerged_1_1 from 3 {sv.namehint = "cfgMerged_1_cfg_old_tmp_8_a"} : (i64) -> i2
    %2168 = comb.extract %cfgMerged_1_1 from 5 {sv.namehint = "cfgMerged_1_cfg_old_tmp_8_atomic"} : (i64) -> i1
    %2169 = comb.extract %cfgMerged_1_1 from 6 {sv.namehint = "cfgMerged_1_cfg_old_tmp_8_c"} : (i64) -> i1
    %2170 = comb.extract %cfgMerged_1_1 from 7 {sv.namehint = "cfgMerged_1_cfg_old_tmp_8_l"} : (i64) -> i1
    %2171 = comb.mux bin %2170, %2170, %2163 {sv.namehint = "cfgMerged_1_cfgVec_1_0_l"} : i1
    %2172 = comb.mux bin %2170, %2169, %2162 {sv.namehint = "cfgMerged_1_cfgVec_1_0_c"} : i1
    %2173 = comb.mux bin %2170, %2168, %2161 {sv.namehint = "cfgMerged_1_cfgVec_1_0_atomic"} : i1
    %2174 = comb.mux bin %2170, %2166, %2159 {sv.namehint = "cfgMerged_1_cfgVec_1_0_x"} : i1
    %2175 = comb.mux bin %2170, %2164, %2157 {sv.namehint = "cfgMerged_1_cfgVec_1_0_r"} : i1
    %2176 = comb.and bin %2158, %2157 {sv.namehint = "_cfgMerged_1_cfgVec_0_w_T_1"} : i1
    %2177 = comb.mux bin %2170, %2165, %2176 {sv.namehint = "cfgMerged_1_cfgVec_1_0_w"} : i1
    %2178 = comb.extract %wdata_reg from 4 {sv.namehint = "_cfgMerged_1_cfgVec_0_a_T_3"} : (i64) -> i1
    %2179 = comb.icmp bin ne %2160, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_0_a_T_4"} : i2
    %2180 = comb.concat %2178, %2179 {sv.namehint = "_cfgMerged_1_cfgVec_0_a_T_5"} : i1, i1
    %2181 = comb.mux bin %2170, %2167, %2180 {sv.namehint = "cfgMerged_1_cfgVec_1_0_a"} : i2
    %2182 = comb.extract %wdata_reg from 8 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_9_r"} : (i64) -> i1
    %2183 = comb.extract %wdata_reg from 9 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_9_w"} : (i64) -> i1
    %2184 = comb.extract %wdata_reg from 10 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_9_x"} : (i64) -> i1
    %2185 = comb.extract %wdata_reg from 11 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_9_a"} : (i64) -> i2
    %2186 = comb.extract %wdata_reg from 13 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_9_atomic"} : (i64) -> i1
    %2187 = comb.extract %wdata_reg from 14 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_9_c"} : (i64) -> i1
    %2188 = comb.extract %wdata_reg from 15 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_9_l"} : (i64) -> i1
    %2189 = comb.extract %cfgMerged_1_1 from 8 {sv.namehint = "cfgMerged_1_cfg_old_tmp_9_r"} : (i64) -> i1
    %2190 = comb.extract %cfgMerged_1_1 from 9 {sv.namehint = "cfgMerged_1_cfg_old_tmp_9_w"} : (i64) -> i1
    %2191 = comb.extract %cfgMerged_1_1 from 10 {sv.namehint = "cfgMerged_1_cfg_old_tmp_9_x"} : (i64) -> i1
    %2192 = comb.extract %cfgMerged_1_1 from 11 {sv.namehint = "cfgMerged_1_cfg_old_tmp_9_a"} : (i64) -> i2
    %2193 = comb.extract %cfgMerged_1_1 from 13 {sv.namehint = "cfgMerged_1_cfg_old_tmp_9_atomic"} : (i64) -> i1
    %2194 = comb.extract %cfgMerged_1_1 from 14 {sv.namehint = "cfgMerged_1_cfg_old_tmp_9_c"} : (i64) -> i1
    %2195 = comb.extract %cfgMerged_1_1 from 15 {sv.namehint = "cfgMerged_1_cfg_old_tmp_9_l"} : (i64) -> i1
    %2196 = comb.mux bin %2195, %2195, %2188 {sv.namehint = "cfgMerged_1_cfgVec_1_1_l"} : i1
    %2197 = comb.mux bin %2195, %2194, %2187 {sv.namehint = "cfgMerged_1_cfgVec_1_1_c"} : i1
    %2198 = comb.mux bin %2195, %2193, %2186 {sv.namehint = "cfgMerged_1_cfgVec_1_1_atomic"} : i1
    %2199 = comb.mux bin %2195, %2191, %2184 {sv.namehint = "cfgMerged_1_cfgVec_1_1_x"} : i1
    %2200 = comb.mux bin %2195, %2189, %2182 {sv.namehint = "cfgMerged_1_cfgVec_1_1_r"} : i1
    %2201 = comb.and bin %2183, %2182 {sv.namehint = "_cfgMerged_1_cfgVec_1_w_T_1"} : i1
    %2202 = comb.mux bin %2195, %2190, %2201 {sv.namehint = "cfgMerged_1_cfgVec_1_1_w"} : i1
    %2203 = comb.extract %wdata_reg from 12 {sv.namehint = "_cfgMerged_1_cfgVec_1_a_T_3"} : (i64) -> i1
    %2204 = comb.icmp bin ne %2185, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_1_a_T_4"} : i2
    %2205 = comb.concat %2203, %2204 {sv.namehint = "_cfgMerged_1_cfgVec_1_a_T_5"} : i1, i1
    %2206 = comb.mux bin %2195, %2192, %2205 {sv.namehint = "cfgMerged_1_cfgVec_1_1_a"} : i2
    %2207 = comb.extract %wdata_reg from 16 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_10_r"} : (i64) -> i1
    %2208 = comb.extract %wdata_reg from 17 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_10_w"} : (i64) -> i1
    %2209 = comb.extract %wdata_reg from 18 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_10_x"} : (i64) -> i1
    %2210 = comb.extract %wdata_reg from 19 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_10_a"} : (i64) -> i2
    %2211 = comb.extract %wdata_reg from 21 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_10_atomic"} : (i64) -> i1
    %2212 = comb.extract %wdata_reg from 22 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_10_c"} : (i64) -> i1
    %2213 = comb.extract %wdata_reg from 23 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_10_l"} : (i64) -> i1
    %2214 = comb.extract %cfgMerged_1_1 from 16 {sv.namehint = "cfgMerged_1_cfg_old_tmp_10_r"} : (i64) -> i1
    %2215 = comb.extract %cfgMerged_1_1 from 17 {sv.namehint = "cfgMerged_1_cfg_old_tmp_10_w"} : (i64) -> i1
    %2216 = comb.extract %cfgMerged_1_1 from 18 {sv.namehint = "cfgMerged_1_cfg_old_tmp_10_x"} : (i64) -> i1
    %2217 = comb.extract %cfgMerged_1_1 from 19 {sv.namehint = "cfgMerged_1_cfg_old_tmp_10_a"} : (i64) -> i2
    %2218 = comb.extract %cfgMerged_1_1 from 21 {sv.namehint = "cfgMerged_1_cfg_old_tmp_10_atomic"} : (i64) -> i1
    %2219 = comb.extract %cfgMerged_1_1 from 22 {sv.namehint = "cfgMerged_1_cfg_old_tmp_10_c"} : (i64) -> i1
    %2220 = comb.extract %cfgMerged_1_1 from 23 {sv.namehint = "cfgMerged_1_cfg_old_tmp_10_l"} : (i64) -> i1
    %2221 = comb.mux bin %2220, %2220, %2213 {sv.namehint = "cfgMerged_1_cfgVec_1_2_l"} : i1
    %2222 = comb.mux bin %2220, %2219, %2212 {sv.namehint = "cfgMerged_1_cfgVec_1_2_c"} : i1
    %2223 = comb.mux bin %2220, %2218, %2211 {sv.namehint = "cfgMerged_1_cfgVec_1_2_atomic"} : i1
    %2224 = comb.mux bin %2220, %2216, %2209 {sv.namehint = "cfgMerged_1_cfgVec_1_2_x"} : i1
    %2225 = comb.mux bin %2220, %2214, %2207 {sv.namehint = "cfgMerged_1_cfgVec_1_2_r"} : i1
    %2226 = comb.and bin %2208, %2207 {sv.namehint = "_cfgMerged_1_cfgVec_2_w_T_1"} : i1
    %2227 = comb.mux bin %2220, %2215, %2226 {sv.namehint = "cfgMerged_1_cfgVec_1_2_w"} : i1
    %2228 = comb.extract %wdata_reg from 20 {sv.namehint = "_cfgMerged_1_cfgVec_2_a_T_3"} : (i64) -> i1
    %2229 = comb.icmp bin ne %2210, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_2_a_T_4"} : i2
    %2230 = comb.concat %2228, %2229 {sv.namehint = "_cfgMerged_1_cfgVec_2_a_T_5"} : i1, i1
    %2231 = comb.mux bin %2220, %2217, %2230 {sv.namehint = "cfgMerged_1_cfgVec_1_2_a"} : i2
    %2232 = comb.extract %wdata_reg from 24 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_11_r"} : (i64) -> i1
    %2233 = comb.extract %wdata_reg from 25 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_11_w"} : (i64) -> i1
    %2234 = comb.extract %wdata_reg from 26 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_11_x"} : (i64) -> i1
    %2235 = comb.extract %wdata_reg from 27 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_11_a"} : (i64) -> i2
    %2236 = comb.extract %wdata_reg from 29 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_11_atomic"} : (i64) -> i1
    %2237 = comb.extract %wdata_reg from 30 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_11_c"} : (i64) -> i1
    %2238 = comb.extract %wdata_reg from 31 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_11_l"} : (i64) -> i1
    %2239 = comb.extract %cfgMerged_1_1 from 24 {sv.namehint = "cfgMerged_1_cfg_old_tmp_11_r"} : (i64) -> i1
    %2240 = comb.extract %cfgMerged_1_1 from 25 {sv.namehint = "cfgMerged_1_cfg_old_tmp_11_w"} : (i64) -> i1
    %2241 = comb.extract %cfgMerged_1_1 from 26 {sv.namehint = "cfgMerged_1_cfg_old_tmp_11_x"} : (i64) -> i1
    %2242 = comb.extract %cfgMerged_1_1 from 27 {sv.namehint = "cfgMerged_1_cfg_old_tmp_11_a"} : (i64) -> i2
    %2243 = comb.extract %cfgMerged_1_1 from 29 {sv.namehint = "cfgMerged_1_cfg_old_tmp_11_atomic"} : (i64) -> i1
    %2244 = comb.extract %cfgMerged_1_1 from 30 {sv.namehint = "cfgMerged_1_cfg_old_tmp_11_c"} : (i64) -> i1
    %2245 = comb.extract %cfgMerged_1_1 from 31 {sv.namehint = "cfgMerged_1_cfg_old_tmp_11_l"} : (i64) -> i1
    %2246 = comb.mux bin %2245, %2245, %2238 {sv.namehint = "cfgMerged_1_cfgVec_1_3_l"} : i1
    %2247 = comb.mux bin %2245, %2244, %2237 {sv.namehint = "cfgMerged_1_cfgVec_1_3_c"} : i1
    %2248 = comb.mux bin %2245, %2243, %2236 {sv.namehint = "cfgMerged_1_cfgVec_1_3_atomic"} : i1
    %2249 = comb.mux bin %2245, %2241, %2234 {sv.namehint = "cfgMerged_1_cfgVec_1_3_x"} : i1
    %2250 = comb.mux bin %2245, %2239, %2232 {sv.namehint = "cfgMerged_1_cfgVec_1_3_r"} : i1
    %2251 = comb.and bin %2233, %2232 {sv.namehint = "_cfgMerged_1_cfgVec_3_w_T_1"} : i1
    %2252 = comb.mux bin %2245, %2240, %2251 {sv.namehint = "cfgMerged_1_cfgVec_1_3_w"} : i1
    %2253 = comb.extract %wdata_reg from 28 {sv.namehint = "_cfgMerged_1_cfgVec_3_a_T_3"} : (i64) -> i1
    %2254 = comb.icmp bin ne %2235, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_3_a_T_4"} : i2
    %2255 = comb.concat %2253, %2254 {sv.namehint = "_cfgMerged_1_cfgVec_3_a_T_5"} : i1, i1
    %2256 = comb.mux bin %2245, %2242, %2255 {sv.namehint = "cfgMerged_1_cfgVec_1_3_a"} : i2
    %2257 = comb.extract %wdata_reg from 32 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_12_r"} : (i64) -> i1
    %2258 = comb.extract %wdata_reg from 33 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_12_w"} : (i64) -> i1
    %2259 = comb.extract %wdata_reg from 34 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_12_x"} : (i64) -> i1
    %2260 = comb.extract %wdata_reg from 35 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_12_a"} : (i64) -> i2
    %2261 = comb.extract %wdata_reg from 37 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_12_atomic"} : (i64) -> i1
    %2262 = comb.extract %wdata_reg from 38 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_12_c"} : (i64) -> i1
    %2263 = comb.extract %wdata_reg from 39 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_12_l"} : (i64) -> i1
    %2264 = comb.extract %cfgMerged_1_1 from 32 {sv.namehint = "cfgMerged_1_cfg_old_tmp_12_r"} : (i64) -> i1
    %2265 = comb.extract %cfgMerged_1_1 from 33 {sv.namehint = "cfgMerged_1_cfg_old_tmp_12_w"} : (i64) -> i1
    %2266 = comb.extract %cfgMerged_1_1 from 34 {sv.namehint = "cfgMerged_1_cfg_old_tmp_12_x"} : (i64) -> i1
    %2267 = comb.extract %cfgMerged_1_1 from 35 {sv.namehint = "cfgMerged_1_cfg_old_tmp_12_a"} : (i64) -> i2
    %2268 = comb.extract %cfgMerged_1_1 from 37 {sv.namehint = "cfgMerged_1_cfg_old_tmp_12_atomic"} : (i64) -> i1
    %2269 = comb.extract %cfgMerged_1_1 from 38 {sv.namehint = "cfgMerged_1_cfg_old_tmp_12_c"} : (i64) -> i1
    %2270 = comb.extract %cfgMerged_1_1 from 39 {sv.namehint = "cfgMerged_1_cfg_old_tmp_12_l"} : (i64) -> i1
    %2271 = comb.mux bin %2270, %2270, %2263 {sv.namehint = "cfgMerged_1_cfgVec_1_4_l"} : i1
    %2272 = comb.mux bin %2270, %2269, %2262 {sv.namehint = "cfgMerged_1_cfgVec_1_4_c"} : i1
    %2273 = comb.mux bin %2270, %2268, %2261 {sv.namehint = "cfgMerged_1_cfgVec_1_4_atomic"} : i1
    %2274 = comb.mux bin %2270, %2266, %2259 {sv.namehint = "cfgMerged_1_cfgVec_1_4_x"} : i1
    %2275 = comb.mux bin %2270, %2264, %2257 {sv.namehint = "cfgMerged_1_cfgVec_1_4_r"} : i1
    %2276 = comb.and bin %2258, %2257 {sv.namehint = "_cfgMerged_1_cfgVec_4_w_T_1"} : i1
    %2277 = comb.mux bin %2270, %2265, %2276 {sv.namehint = "cfgMerged_1_cfgVec_1_4_w"} : i1
    %2278 = comb.extract %wdata_reg from 36 {sv.namehint = "_cfgMerged_1_cfgVec_4_a_T_3"} : (i64) -> i1
    %2279 = comb.icmp bin ne %2260, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_4_a_T_4"} : i2
    %2280 = comb.concat %2278, %2279 {sv.namehint = "_cfgMerged_1_cfgVec_4_a_T_5"} : i1, i1
    %2281 = comb.mux bin %2270, %2267, %2280 {sv.namehint = "cfgMerged_1_cfgVec_1_4_a"} : i2
    %2282 = comb.extract %wdata_reg from 40 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_13_r"} : (i64) -> i1
    %2283 = comb.extract %wdata_reg from 41 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_13_w"} : (i64) -> i1
    %2284 = comb.extract %wdata_reg from 42 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_13_x"} : (i64) -> i1
    %2285 = comb.extract %wdata_reg from 43 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_13_a"} : (i64) -> i2
    %2286 = comb.extract %wdata_reg from 45 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_13_atomic"} : (i64) -> i1
    %2287 = comb.extract %wdata_reg from 46 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_13_c"} : (i64) -> i1
    %2288 = comb.extract %wdata_reg from 47 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_13_l"} : (i64) -> i1
    %2289 = comb.extract %cfgMerged_1_1 from 40 {sv.namehint = "cfgMerged_1_cfg_old_tmp_13_r"} : (i64) -> i1
    %2290 = comb.extract %cfgMerged_1_1 from 41 {sv.namehint = "cfgMerged_1_cfg_old_tmp_13_w"} : (i64) -> i1
    %2291 = comb.extract %cfgMerged_1_1 from 42 {sv.namehint = "cfgMerged_1_cfg_old_tmp_13_x"} : (i64) -> i1
    %2292 = comb.extract %cfgMerged_1_1 from 43 {sv.namehint = "cfgMerged_1_cfg_old_tmp_13_a"} : (i64) -> i2
    %2293 = comb.extract %cfgMerged_1_1 from 45 {sv.namehint = "cfgMerged_1_cfg_old_tmp_13_atomic"} : (i64) -> i1
    %2294 = comb.extract %cfgMerged_1_1 from 46 {sv.namehint = "cfgMerged_1_cfg_old_tmp_13_c"} : (i64) -> i1
    %2295 = comb.extract %cfgMerged_1_1 from 47 {sv.namehint = "cfgMerged_1_cfg_old_tmp_13_l"} : (i64) -> i1
    %2296 = comb.mux bin %2295, %2295, %2288 {sv.namehint = "cfgMerged_1_cfgVec_1_5_l"} : i1
    %2297 = comb.mux bin %2295, %2294, %2287 {sv.namehint = "cfgMerged_1_cfgVec_1_5_c"} : i1
    %2298 = comb.mux bin %2295, %2293, %2286 {sv.namehint = "cfgMerged_1_cfgVec_1_5_atomic"} : i1
    %2299 = comb.mux bin %2295, %2291, %2284 {sv.namehint = "cfgMerged_1_cfgVec_1_5_x"} : i1
    %2300 = comb.mux bin %2295, %2289, %2282 {sv.namehint = "cfgMerged_1_cfgVec_1_5_r"} : i1
    %2301 = comb.and bin %2283, %2282 {sv.namehint = "_cfgMerged_1_cfgVec_5_w_T_1"} : i1
    %2302 = comb.mux bin %2295, %2290, %2301 {sv.namehint = "cfgMerged_1_cfgVec_1_5_w"} : i1
    %2303 = comb.extract %wdata_reg from 44 {sv.namehint = "_cfgMerged_1_cfgVec_5_a_T_3"} : (i64) -> i1
    %2304 = comb.icmp bin ne %2285, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_5_a_T_4"} : i2
    %2305 = comb.concat %2303, %2304 {sv.namehint = "_cfgMerged_1_cfgVec_5_a_T_5"} : i1, i1
    %2306 = comb.mux bin %2295, %2292, %2305 {sv.namehint = "cfgMerged_1_cfgVec_1_5_a"} : i2
    %2307 = comb.extract %wdata_reg from 48 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_14_r"} : (i64) -> i1
    %2308 = comb.extract %wdata_reg from 49 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_14_w"} : (i64) -> i1
    %2309 = comb.extract %wdata_reg from 50 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_14_x"} : (i64) -> i1
    %2310 = comb.extract %wdata_reg from 51 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_14_a"} : (i64) -> i2
    %2311 = comb.extract %wdata_reg from 53 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_14_atomic"} : (i64) -> i1
    %2312 = comb.extract %wdata_reg from 54 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_14_c"} : (i64) -> i1
    %2313 = comb.extract %wdata_reg from 55 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_14_l"} : (i64) -> i1
    %2314 = comb.extract %cfgMerged_1_1 from 48 {sv.namehint = "cfgMerged_1_cfg_old_tmp_14_r"} : (i64) -> i1
    %2315 = comb.extract %cfgMerged_1_1 from 49 {sv.namehint = "cfgMerged_1_cfg_old_tmp_14_w"} : (i64) -> i1
    %2316 = comb.extract %cfgMerged_1_1 from 50 {sv.namehint = "cfgMerged_1_cfg_old_tmp_14_x"} : (i64) -> i1
    %2317 = comb.extract %cfgMerged_1_1 from 51 {sv.namehint = "cfgMerged_1_cfg_old_tmp_14_a"} : (i64) -> i2
    %2318 = comb.extract %cfgMerged_1_1 from 53 {sv.namehint = "cfgMerged_1_cfg_old_tmp_14_atomic"} : (i64) -> i1
    %2319 = comb.extract %cfgMerged_1_1 from 54 {sv.namehint = "cfgMerged_1_cfg_old_tmp_14_c"} : (i64) -> i1
    %2320 = comb.extract %cfgMerged_1_1 from 55 {sv.namehint = "cfgMerged_1_cfg_old_tmp_14_l"} : (i64) -> i1
    %2321 = comb.mux bin %2320, %2320, %2313 {sv.namehint = "cfgMerged_1_cfgVec_1_6_l"} : i1
    %2322 = comb.mux bin %2320, %2319, %2312 {sv.namehint = "cfgMerged_1_cfgVec_1_6_c"} : i1
    %2323 = comb.mux bin %2320, %2318, %2311 {sv.namehint = "cfgMerged_1_cfgVec_1_6_atomic"} : i1
    %2324 = comb.mux bin %2320, %2316, %2309 {sv.namehint = "cfgMerged_1_cfgVec_1_6_x"} : i1
    %2325 = comb.mux bin %2320, %2314, %2307 {sv.namehint = "cfgMerged_1_cfgVec_1_6_r"} : i1
    %2326 = comb.and bin %2308, %2307 {sv.namehint = "_cfgMerged_1_cfgVec_6_w_T_1"} : i1
    %2327 = comb.mux bin %2320, %2315, %2326 {sv.namehint = "cfgMerged_1_cfgVec_1_6_w"} : i1
    %2328 = comb.extract %wdata_reg from 52 {sv.namehint = "_cfgMerged_1_cfgVec_6_a_T_3"} : (i64) -> i1
    %2329 = comb.icmp bin ne %2310, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_6_a_T_4"} : i2
    %2330 = comb.concat %2328, %2329 {sv.namehint = "_cfgMerged_1_cfgVec_6_a_T_5"} : i1, i1
    %2331 = comb.mux bin %2320, %2317, %2330 {sv.namehint = "cfgMerged_1_cfgVec_1_6_a"} : i2
    %2332 = comb.extract %wdata_reg from 56 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_15_r"} : (i64) -> i1
    %2333 = comb.extract %wdata_reg from 57 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_15_w"} : (i64) -> i1
    %2334 = comb.extract %wdata_reg from 58 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_15_x"} : (i64) -> i1
    %2335 = comb.extract %wdata_reg from 59 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_15_a"} : (i64) -> i2
    %2336 = comb.extract %wdata_reg from 61 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_15_atomic"} : (i64) -> i1
    %2337 = comb.extract %wdata_reg from 62 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_15_c"} : (i64) -> i1
    %2338 = comb.extract %wdata_reg from 63 {sv.namehint = "cfgMerged_1_cfg_w_m_tmp_15_l"} : (i64) -> i1
    %2339 = comb.extract %cfgMerged_1_1 from 56 {sv.namehint = "cfgMerged_1_cfg_old_tmp_15_r"} : (i64) -> i1
    %2340 = comb.extract %cfgMerged_1_1 from 57 {sv.namehint = "cfgMerged_1_cfg_old_tmp_15_w"} : (i64) -> i1
    %2341 = comb.extract %cfgMerged_1_1 from 58 {sv.namehint = "cfgMerged_1_cfg_old_tmp_15_x"} : (i64) -> i1
    %2342 = comb.extract %cfgMerged_1_1 from 59 {sv.namehint = "cfgMerged_1_cfg_old_tmp_15_a"} : (i64) -> i2
    %2343 = comb.extract %cfgMerged_1_1 from 61 {sv.namehint = "cfgMerged_1_cfg_old_tmp_15_atomic"} : (i64) -> i1
    %2344 = comb.extract %cfgMerged_1_1 from 62 {sv.namehint = "cfgMerged_1_cfg_old_tmp_15_c"} : (i64) -> i1
    %2345 = comb.extract %cfgMerged_1_1 from 63 {sv.namehint = "cfgMerged_1_cfg_old_tmp_15_l"} : (i64) -> i1
    %2346 = comb.mux bin %2345, %2345, %2338 {sv.namehint = "cfgMerged_1_cfgVec_1_7_l"} : i1
    %2347 = comb.mux bin %2345, %2344, %2337 {sv.namehint = "cfgMerged_1_cfgVec_1_7_c"} : i1
    %2348 = comb.mux bin %2345, %2343, %2336 {sv.namehint = "cfgMerged_1_cfgVec_1_7_atomic"} : i1
    %2349 = comb.mux bin %2345, %2341, %2334 {sv.namehint = "cfgMerged_1_cfgVec_1_7_x"} : i1
    %2350 = comb.mux bin %2345, %2339, %2332 {sv.namehint = "cfgMerged_1_cfgVec_1_7_r"} : i1
    %2351 = comb.and bin %2333, %2332 {sv.namehint = "_cfgMerged_1_cfgVec_7_w_T_1"} : i1
    %2352 = comb.mux bin %2345, %2340, %2351 {sv.namehint = "cfgMerged_1_cfgVec_1_7_w"} : i1
    %2353 = comb.extract %wdata_reg from 60 {sv.namehint = "_cfgMerged_1_cfgVec_7_a_T_3"} : (i64) -> i1
    %2354 = comb.icmp bin ne %2335, %c0_i2 {sv.namehint = "_cfgMerged_1_cfgVec_7_a_T_4"} : i2
    %2355 = comb.concat %2353, %2354 {sv.namehint = "_cfgMerged_1_cfgVec_7_a_T_5"} : i1, i1
    %2356 = comb.mux bin %2345, %2342, %2355 {sv.namehint = "cfgMerged_1_cfgVec_1_7_a"} : i2
    %2357 = comb.concat %2346, %2347, %2348, %2356, %2349, %2352, %2350, %2321, %2322, %2323, %2331, %2324, %2327, %2325, %2296, %2297, %2298, %2306, %2299, %2302, %2300, %2271, %2272, %2273, %2281, %2274, %2277, %2275, %2246, %2247, %2248, %2256, %2249, %2252, %2250, %2221, %2222, %2223, %2231, %2224, %2227, %2225, %2196, %2197, %2198, %2206, %2199, %2202, %2200, %2171, %2172, %2173, %2181, %2174, %2177, %2175 {sv.namehint = "_cfgMerged_1_T_41"} : i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1
    %2358 = comb.mux bin %wen_reg_137, %2357, %cfgMerged_1_1 : i64
    %2359 = comb.and bin %469, %861 {sv.namehint = "_wen_reg_T_277"} : i1
    %wen_reg_138 = seq.firreg %2359 clock %clock : i1
    %2360 = comb.mux bin %wen_reg_138, %wdata_reg, %REG_4 : i64
    %2361 = comb.and bin %469, %862 {sv.namehint = "_wen_reg_T_279"} : i1
    %wen_reg_139 = seq.firreg %2361 clock %clock : i1
    %2362 = comb.icmp bin eq %64, %c1_i2 {sv.namehint = "_addr_6_T_13"} : i2
    %2363 = comb.and bin %65, %2362 {sv.namehint = "_addr_6_T_14"} : i1
    %2364 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %2365 = comb.xor %wen_reg_139, %true : i1
    %2366 = comb.or %2365, %63, %2363 : i1
    %2367 = comb.mux bin %2366, %addr_1_6, %2364 : i34
    %2368 = comb.and bin %469, %863 {sv.namehint = "_wen_reg_T_281"} : i1
    %wen_reg_140 = seq.firreg %2368 clock %clock : i1
    %2369 = comb.mux bin %wen_reg_140, %wdata_reg, %mtval : i64
    %2370 = comb.and bin %469, %864 {sv.namehint = "_wen_reg_T_283"} : i1
    %wen_reg_141 = seq.firreg %2370 clock %clock : i1
    %2371 = comb.mux bin %wen_reg_141, %wdata_reg, %scounteren : i64
    %2372 = comb.and bin %469, %865 {sv.namehint = "_wen_reg_T_285"} : i1
    %wen_reg_142 = seq.firreg %2372 clock %clock : i1
    %2373 = comb.mux bin %wen_reg_142, %wdata_reg, %REG_7 : i64
    %2374 = comb.and bin %469, %866 {sv.namehint = "_wen_reg_T_287"} : i1
    %wen_reg_143 = seq.firreg %2374 clock %clock : i1
    %2375 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_4_T"} : i64
    %2376 = comb.and bin %perfEvents_4, %c540432780724273920_i64 {sv.namehint = "_perfEvents_4_T_2"} : i64
    %2377 = comb.or bin %2375, %2376 {sv.namehint = "_perfEvents_4_T_3"} : i64
    %2378 = comb.mux bin %wen_reg_143, %2377, %perfEvents_4 : i64
    %2379 = comb.and bin %469, %867 {sv.namehint = "_wen_reg_T_289"} : i1
    %wen_reg_144 = seq.firreg %2379 clock %clock : i1
    %2380 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_25_T"} : i64
    %2381 = comb.and bin %perfEvents_25, %c540432780724273920_i64 {sv.namehint = "_perfEvents_25_T_2"} : i64
    %2382 = comb.or bin %2380, %2381 {sv.namehint = "_perfEvents_25_T_3"} : i64
    %2383 = comb.mux bin %wen_reg_144, %2382, %perfEvents_25 : i64
    %2384 = comb.and bin %469, %868 {sv.namehint = "_wen_reg_T_291"} : i1
    %wen_reg_145 = seq.firreg %2384 clock %clock : i1
    %2385 = comb.mux bin %wen_reg_145, %wdata_reg, %spfctl : i64
    %2386 = comb.and bin %469, %869 {sv.namehint = "_wen_reg_T_293"} : i1
    %wen_reg_146 = seq.firreg %2386 clock %clock : i1
    %2387 = comb.icmp bin eq %74, %c1_i2 {sv.namehint = "_addr_11_T_13"} : i2
    %2388 = comb.and bin %75, %2387 {sv.namehint = "_addr_11_T_14"} : i1
    %2389 = comb.extract %wdata_reg from 0 : (i64) -> i34
    %2390 = comb.xor %wen_reg_146, %true : i1
    %2391 = comb.or %2390, %73, %2388 : i1
    %2392 = comb.mux bin %2391, %addr_1_11, %2389 : i34
    %2393 = comb.and bin %469, %870 {sv.namehint = "_wen_reg_T_295"} : i1
    %wen_reg_147 = seq.firreg %2393 clock %clock : i1
    %2394 = comb.extract %wdata_reg from 0 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_8_r"} : (i64) -> i1
    %2395 = comb.extract %wdata_reg from 1 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_8_w"} : (i64) -> i1
    %2396 = comb.extract %wdata_reg from 2 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_8_x"} : (i64) -> i1
    %2397 = comb.extract %wdata_reg from 3 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_8_a"} : (i64) -> i2
    %2398 = comb.extract %wdata_reg from 5 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_8_atomic"} : (i64) -> i1
    %2399 = comb.extract %wdata_reg from 6 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_8_c"} : (i64) -> i1
    %2400 = comb.extract %wdata_reg from 7 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_8_l"} : (i64) -> i1
    %2401 = comb.extract %cfgMerged_0 from 0 {sv.namehint = "cfgMerged_0_cfg_old_tmp_8_r"} : (i64) -> i1
    %2402 = comb.extract %cfgMerged_0 from 1 {sv.namehint = "cfgMerged_0_cfg_old_tmp_8_w"} : (i64) -> i1
    %2403 = comb.extract %cfgMerged_0 from 2 {sv.namehint = "cfgMerged_0_cfg_old_tmp_8_x"} : (i64) -> i1
    %2404 = comb.extract %cfgMerged_0 from 3 {sv.namehint = "cfgMerged_0_cfg_old_tmp_8_a"} : (i64) -> i2
    %2405 = comb.extract %cfgMerged_0 from 5 {sv.namehint = "cfgMerged_0_cfg_old_tmp_8_atomic"} : (i64) -> i1
    %2406 = comb.extract %cfgMerged_0 from 6 {sv.namehint = "cfgMerged_0_cfg_old_tmp_8_c"} : (i64) -> i1
    %2407 = comb.extract %cfgMerged_0 from 7 {sv.namehint = "cfgMerged_0_cfg_old_tmp_8_l"} : (i64) -> i1
    %2408 = comb.mux bin %2407, %2407, %2400 {sv.namehint = "cfgMerged_0_cfgVec_1_0_l"} : i1
    %2409 = comb.mux bin %2407, %2406, %2399 {sv.namehint = "cfgMerged_0_cfgVec_1_0_c"} : i1
    %2410 = comb.mux bin %2407, %2405, %2398 {sv.namehint = "cfgMerged_0_cfgVec_1_0_atomic"} : i1
    %2411 = comb.mux bin %2407, %2403, %2396 {sv.namehint = "cfgMerged_0_cfgVec_1_0_x"} : i1
    %2412 = comb.mux bin %2407, %2401, %2394 {sv.namehint = "cfgMerged_0_cfgVec_1_0_r"} : i1
    %2413 = comb.and bin %2395, %2394 {sv.namehint = "_cfgMerged_0_cfgVec_0_w_T_1"} : i1
    %2414 = comb.mux bin %2407, %2402, %2413 {sv.namehint = "cfgMerged_0_cfgVec_1_0_w"} : i1
    %2415 = comb.extract %wdata_reg from 4 {sv.namehint = "_cfgMerged_0_cfgVec_0_a_T_3"} : (i64) -> i1
    %2416 = comb.icmp bin ne %2397, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_0_a_T_4"} : i2
    %2417 = comb.concat %2415, %2416 {sv.namehint = "_cfgMerged_0_cfgVec_0_a_T_5"} : i1, i1
    %2418 = comb.mux bin %2407, %2404, %2417 {sv.namehint = "cfgMerged_0_cfgVec_1_0_a"} : i2
    %2419 = comb.extract %wdata_reg from 8 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_9_r"} : (i64) -> i1
    %2420 = comb.extract %wdata_reg from 9 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_9_w"} : (i64) -> i1
    %2421 = comb.extract %wdata_reg from 10 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_9_x"} : (i64) -> i1
    %2422 = comb.extract %wdata_reg from 11 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_9_a"} : (i64) -> i2
    %2423 = comb.extract %wdata_reg from 13 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_9_atomic"} : (i64) -> i1
    %2424 = comb.extract %wdata_reg from 14 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_9_c"} : (i64) -> i1
    %2425 = comb.extract %wdata_reg from 15 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_9_l"} : (i64) -> i1
    %2426 = comb.extract %cfgMerged_0 from 8 {sv.namehint = "cfgMerged_0_cfg_old_tmp_9_r"} : (i64) -> i1
    %2427 = comb.extract %cfgMerged_0 from 9 {sv.namehint = "cfgMerged_0_cfg_old_tmp_9_w"} : (i64) -> i1
    %2428 = comb.extract %cfgMerged_0 from 10 {sv.namehint = "cfgMerged_0_cfg_old_tmp_9_x"} : (i64) -> i1
    %2429 = comb.extract %cfgMerged_0 from 11 {sv.namehint = "cfgMerged_0_cfg_old_tmp_9_a"} : (i64) -> i2
    %2430 = comb.extract %cfgMerged_0 from 13 {sv.namehint = "cfgMerged_0_cfg_old_tmp_9_atomic"} : (i64) -> i1
    %2431 = comb.extract %cfgMerged_0 from 14 {sv.namehint = "cfgMerged_0_cfg_old_tmp_9_c"} : (i64) -> i1
    %2432 = comb.extract %cfgMerged_0 from 15 {sv.namehint = "cfgMerged_0_cfg_old_tmp_9_l"} : (i64) -> i1
    %2433 = comb.mux bin %2432, %2432, %2425 {sv.namehint = "cfgMerged_0_cfgVec_1_1_l"} : i1
    %2434 = comb.mux bin %2432, %2431, %2424 {sv.namehint = "cfgMerged_0_cfgVec_1_1_c"} : i1
    %2435 = comb.mux bin %2432, %2430, %2423 {sv.namehint = "cfgMerged_0_cfgVec_1_1_atomic"} : i1
    %2436 = comb.mux bin %2432, %2428, %2421 {sv.namehint = "cfgMerged_0_cfgVec_1_1_x"} : i1
    %2437 = comb.mux bin %2432, %2426, %2419 {sv.namehint = "cfgMerged_0_cfgVec_1_1_r"} : i1
    %2438 = comb.and bin %2420, %2419 {sv.namehint = "_cfgMerged_0_cfgVec_1_w_T_1"} : i1
    %2439 = comb.mux bin %2432, %2427, %2438 {sv.namehint = "cfgMerged_0_cfgVec_1_1_w"} : i1
    %2440 = comb.extract %wdata_reg from 12 {sv.namehint = "_cfgMerged_0_cfgVec_1_a_T_3"} : (i64) -> i1
    %2441 = comb.icmp bin ne %2422, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_1_a_T_4"} : i2
    %2442 = comb.concat %2440, %2441 {sv.namehint = "_cfgMerged_0_cfgVec_1_a_T_5"} : i1, i1
    %2443 = comb.mux bin %2432, %2429, %2442 {sv.namehint = "cfgMerged_0_cfgVec_1_1_a"} : i2
    %2444 = comb.extract %wdata_reg from 16 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_10_r"} : (i64) -> i1
    %2445 = comb.extract %wdata_reg from 17 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_10_w"} : (i64) -> i1
    %2446 = comb.extract %wdata_reg from 18 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_10_x"} : (i64) -> i1
    %2447 = comb.extract %wdata_reg from 19 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_10_a"} : (i64) -> i2
    %2448 = comb.extract %wdata_reg from 21 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_10_atomic"} : (i64) -> i1
    %2449 = comb.extract %wdata_reg from 22 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_10_c"} : (i64) -> i1
    %2450 = comb.extract %wdata_reg from 23 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_10_l"} : (i64) -> i1
    %2451 = comb.extract %cfgMerged_0 from 16 {sv.namehint = "cfgMerged_0_cfg_old_tmp_10_r"} : (i64) -> i1
    %2452 = comb.extract %cfgMerged_0 from 17 {sv.namehint = "cfgMerged_0_cfg_old_tmp_10_w"} : (i64) -> i1
    %2453 = comb.extract %cfgMerged_0 from 18 {sv.namehint = "cfgMerged_0_cfg_old_tmp_10_x"} : (i64) -> i1
    %2454 = comb.extract %cfgMerged_0 from 19 {sv.namehint = "cfgMerged_0_cfg_old_tmp_10_a"} : (i64) -> i2
    %2455 = comb.extract %cfgMerged_0 from 21 {sv.namehint = "cfgMerged_0_cfg_old_tmp_10_atomic"} : (i64) -> i1
    %2456 = comb.extract %cfgMerged_0 from 22 {sv.namehint = "cfgMerged_0_cfg_old_tmp_10_c"} : (i64) -> i1
    %2457 = comb.extract %cfgMerged_0 from 23 {sv.namehint = "cfgMerged_0_cfg_old_tmp_10_l"} : (i64) -> i1
    %2458 = comb.mux bin %2457, %2457, %2450 {sv.namehint = "cfgMerged_0_cfgVec_1_2_l"} : i1
    %2459 = comb.mux bin %2457, %2456, %2449 {sv.namehint = "cfgMerged_0_cfgVec_1_2_c"} : i1
    %2460 = comb.mux bin %2457, %2455, %2448 {sv.namehint = "cfgMerged_0_cfgVec_1_2_atomic"} : i1
    %2461 = comb.mux bin %2457, %2453, %2446 {sv.namehint = "cfgMerged_0_cfgVec_1_2_x"} : i1
    %2462 = comb.mux bin %2457, %2451, %2444 {sv.namehint = "cfgMerged_0_cfgVec_1_2_r"} : i1
    %2463 = comb.and bin %2445, %2444 {sv.namehint = "_cfgMerged_0_cfgVec_2_w_T_1"} : i1
    %2464 = comb.mux bin %2457, %2452, %2463 {sv.namehint = "cfgMerged_0_cfgVec_1_2_w"} : i1
    %2465 = comb.extract %wdata_reg from 20 {sv.namehint = "_cfgMerged_0_cfgVec_2_a_T_3"} : (i64) -> i1
    %2466 = comb.icmp bin ne %2447, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_2_a_T_4"} : i2
    %2467 = comb.concat %2465, %2466 {sv.namehint = "_cfgMerged_0_cfgVec_2_a_T_5"} : i1, i1
    %2468 = comb.mux bin %2457, %2454, %2467 {sv.namehint = "cfgMerged_0_cfgVec_1_2_a"} : i2
    %2469 = comb.extract %wdata_reg from 24 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_11_r"} : (i64) -> i1
    %2470 = comb.extract %wdata_reg from 25 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_11_w"} : (i64) -> i1
    %2471 = comb.extract %wdata_reg from 26 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_11_x"} : (i64) -> i1
    %2472 = comb.extract %wdata_reg from 27 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_11_a"} : (i64) -> i2
    %2473 = comb.extract %wdata_reg from 29 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_11_atomic"} : (i64) -> i1
    %2474 = comb.extract %wdata_reg from 30 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_11_c"} : (i64) -> i1
    %2475 = comb.extract %wdata_reg from 31 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_11_l"} : (i64) -> i1
    %2476 = comb.extract %cfgMerged_0 from 24 {sv.namehint = "cfgMerged_0_cfg_old_tmp_11_r"} : (i64) -> i1
    %2477 = comb.extract %cfgMerged_0 from 25 {sv.namehint = "cfgMerged_0_cfg_old_tmp_11_w"} : (i64) -> i1
    %2478 = comb.extract %cfgMerged_0 from 26 {sv.namehint = "cfgMerged_0_cfg_old_tmp_11_x"} : (i64) -> i1
    %2479 = comb.extract %cfgMerged_0 from 27 {sv.namehint = "cfgMerged_0_cfg_old_tmp_11_a"} : (i64) -> i2
    %2480 = comb.extract %cfgMerged_0 from 29 {sv.namehint = "cfgMerged_0_cfg_old_tmp_11_atomic"} : (i64) -> i1
    %2481 = comb.extract %cfgMerged_0 from 30 {sv.namehint = "cfgMerged_0_cfg_old_tmp_11_c"} : (i64) -> i1
    %2482 = comb.extract %cfgMerged_0 from 31 {sv.namehint = "cfgMerged_0_cfg_old_tmp_11_l"} : (i64) -> i1
    %2483 = comb.mux bin %2482, %2482, %2475 {sv.namehint = "cfgMerged_0_cfgVec_1_3_l"} : i1
    %2484 = comb.mux bin %2482, %2481, %2474 {sv.namehint = "cfgMerged_0_cfgVec_1_3_c"} : i1
    %2485 = comb.mux bin %2482, %2480, %2473 {sv.namehint = "cfgMerged_0_cfgVec_1_3_atomic"} : i1
    %2486 = comb.mux bin %2482, %2478, %2471 {sv.namehint = "cfgMerged_0_cfgVec_1_3_x"} : i1
    %2487 = comb.mux bin %2482, %2476, %2469 {sv.namehint = "cfgMerged_0_cfgVec_1_3_r"} : i1
    %2488 = comb.and bin %2470, %2469 {sv.namehint = "_cfgMerged_0_cfgVec_3_w_T_1"} : i1
    %2489 = comb.mux bin %2482, %2477, %2488 {sv.namehint = "cfgMerged_0_cfgVec_1_3_w"} : i1
    %2490 = comb.extract %wdata_reg from 28 {sv.namehint = "_cfgMerged_0_cfgVec_3_a_T_3"} : (i64) -> i1
    %2491 = comb.icmp bin ne %2472, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_3_a_T_4"} : i2
    %2492 = comb.concat %2490, %2491 {sv.namehint = "_cfgMerged_0_cfgVec_3_a_T_5"} : i1, i1
    %2493 = comb.mux bin %2482, %2479, %2492 {sv.namehint = "cfgMerged_0_cfgVec_1_3_a"} : i2
    %2494 = comb.extract %wdata_reg from 32 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_12_r"} : (i64) -> i1
    %2495 = comb.extract %wdata_reg from 33 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_12_w"} : (i64) -> i1
    %2496 = comb.extract %wdata_reg from 34 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_12_x"} : (i64) -> i1
    %2497 = comb.extract %wdata_reg from 35 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_12_a"} : (i64) -> i2
    %2498 = comb.extract %wdata_reg from 37 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_12_atomic"} : (i64) -> i1
    %2499 = comb.extract %wdata_reg from 38 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_12_c"} : (i64) -> i1
    %2500 = comb.extract %wdata_reg from 39 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_12_l"} : (i64) -> i1
    %2501 = comb.extract %cfgMerged_0 from 32 {sv.namehint = "cfgMerged_0_cfg_old_tmp_12_r"} : (i64) -> i1
    %2502 = comb.extract %cfgMerged_0 from 33 {sv.namehint = "cfgMerged_0_cfg_old_tmp_12_w"} : (i64) -> i1
    %2503 = comb.extract %cfgMerged_0 from 34 {sv.namehint = "cfgMerged_0_cfg_old_tmp_12_x"} : (i64) -> i1
    %2504 = comb.extract %cfgMerged_0 from 35 {sv.namehint = "cfgMerged_0_cfg_old_tmp_12_a"} : (i64) -> i2
    %2505 = comb.extract %cfgMerged_0 from 37 {sv.namehint = "cfgMerged_0_cfg_old_tmp_12_atomic"} : (i64) -> i1
    %2506 = comb.extract %cfgMerged_0 from 38 {sv.namehint = "cfgMerged_0_cfg_old_tmp_12_c"} : (i64) -> i1
    %2507 = comb.extract %cfgMerged_0 from 39 {sv.namehint = "cfgMerged_0_cfg_old_tmp_12_l"} : (i64) -> i1
    %2508 = comb.mux bin %2507, %2507, %2500 {sv.namehint = "cfgMerged_0_cfgVec_1_4_l"} : i1
    %2509 = comb.mux bin %2507, %2506, %2499 {sv.namehint = "cfgMerged_0_cfgVec_1_4_c"} : i1
    %2510 = comb.mux bin %2507, %2505, %2498 {sv.namehint = "cfgMerged_0_cfgVec_1_4_atomic"} : i1
    %2511 = comb.mux bin %2507, %2503, %2496 {sv.namehint = "cfgMerged_0_cfgVec_1_4_x"} : i1
    %2512 = comb.mux bin %2507, %2501, %2494 {sv.namehint = "cfgMerged_0_cfgVec_1_4_r"} : i1
    %2513 = comb.and bin %2495, %2494 {sv.namehint = "_cfgMerged_0_cfgVec_4_w_T_1"} : i1
    %2514 = comb.mux bin %2507, %2502, %2513 {sv.namehint = "cfgMerged_0_cfgVec_1_4_w"} : i1
    %2515 = comb.extract %wdata_reg from 36 {sv.namehint = "_cfgMerged_0_cfgVec_4_a_T_3"} : (i64) -> i1
    %2516 = comb.icmp bin ne %2497, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_4_a_T_4"} : i2
    %2517 = comb.concat %2515, %2516 {sv.namehint = "_cfgMerged_0_cfgVec_4_a_T_5"} : i1, i1
    %2518 = comb.mux bin %2507, %2504, %2517 {sv.namehint = "cfgMerged_0_cfgVec_1_4_a"} : i2
    %2519 = comb.extract %wdata_reg from 40 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_13_r"} : (i64) -> i1
    %2520 = comb.extract %wdata_reg from 41 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_13_w"} : (i64) -> i1
    %2521 = comb.extract %wdata_reg from 42 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_13_x"} : (i64) -> i1
    %2522 = comb.extract %wdata_reg from 43 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_13_a"} : (i64) -> i2
    %2523 = comb.extract %wdata_reg from 45 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_13_atomic"} : (i64) -> i1
    %2524 = comb.extract %wdata_reg from 46 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_13_c"} : (i64) -> i1
    %2525 = comb.extract %wdata_reg from 47 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_13_l"} : (i64) -> i1
    %2526 = comb.extract %cfgMerged_0 from 40 {sv.namehint = "cfgMerged_0_cfg_old_tmp_13_r"} : (i64) -> i1
    %2527 = comb.extract %cfgMerged_0 from 41 {sv.namehint = "cfgMerged_0_cfg_old_tmp_13_w"} : (i64) -> i1
    %2528 = comb.extract %cfgMerged_0 from 42 {sv.namehint = "cfgMerged_0_cfg_old_tmp_13_x"} : (i64) -> i1
    %2529 = comb.extract %cfgMerged_0 from 43 {sv.namehint = "cfgMerged_0_cfg_old_tmp_13_a"} : (i64) -> i2
    %2530 = comb.extract %cfgMerged_0 from 45 {sv.namehint = "cfgMerged_0_cfg_old_tmp_13_atomic"} : (i64) -> i1
    %2531 = comb.extract %cfgMerged_0 from 46 {sv.namehint = "cfgMerged_0_cfg_old_tmp_13_c"} : (i64) -> i1
    %2532 = comb.extract %cfgMerged_0 from 47 {sv.namehint = "cfgMerged_0_cfg_old_tmp_13_l"} : (i64) -> i1
    %2533 = comb.mux bin %2532, %2532, %2525 {sv.namehint = "cfgMerged_0_cfgVec_1_5_l"} : i1
    %2534 = comb.mux bin %2532, %2531, %2524 {sv.namehint = "cfgMerged_0_cfgVec_1_5_c"} : i1
    %2535 = comb.mux bin %2532, %2530, %2523 {sv.namehint = "cfgMerged_0_cfgVec_1_5_atomic"} : i1
    %2536 = comb.mux bin %2532, %2528, %2521 {sv.namehint = "cfgMerged_0_cfgVec_1_5_x"} : i1
    %2537 = comb.mux bin %2532, %2526, %2519 {sv.namehint = "cfgMerged_0_cfgVec_1_5_r"} : i1
    %2538 = comb.and bin %2520, %2519 {sv.namehint = "_cfgMerged_0_cfgVec_5_w_T_1"} : i1
    %2539 = comb.mux bin %2532, %2527, %2538 {sv.namehint = "cfgMerged_0_cfgVec_1_5_w"} : i1
    %2540 = comb.extract %wdata_reg from 44 {sv.namehint = "_cfgMerged_0_cfgVec_5_a_T_3"} : (i64) -> i1
    %2541 = comb.icmp bin ne %2522, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_5_a_T_4"} : i2
    %2542 = comb.concat %2540, %2541 {sv.namehint = "_cfgMerged_0_cfgVec_5_a_T_5"} : i1, i1
    %2543 = comb.mux bin %2532, %2529, %2542 {sv.namehint = "cfgMerged_0_cfgVec_1_5_a"} : i2
    %2544 = comb.extract %wdata_reg from 48 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_14_r"} : (i64) -> i1
    %2545 = comb.extract %wdata_reg from 49 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_14_w"} : (i64) -> i1
    %2546 = comb.extract %wdata_reg from 50 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_14_x"} : (i64) -> i1
    %2547 = comb.extract %wdata_reg from 51 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_14_a"} : (i64) -> i2
    %2548 = comb.extract %wdata_reg from 53 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_14_atomic"} : (i64) -> i1
    %2549 = comb.extract %wdata_reg from 54 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_14_c"} : (i64) -> i1
    %2550 = comb.extract %wdata_reg from 55 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_14_l"} : (i64) -> i1
    %2551 = comb.extract %cfgMerged_0 from 48 {sv.namehint = "cfgMerged_0_cfg_old_tmp_14_r"} : (i64) -> i1
    %2552 = comb.extract %cfgMerged_0 from 49 {sv.namehint = "cfgMerged_0_cfg_old_tmp_14_w"} : (i64) -> i1
    %2553 = comb.extract %cfgMerged_0 from 50 {sv.namehint = "cfgMerged_0_cfg_old_tmp_14_x"} : (i64) -> i1
    %2554 = comb.extract %cfgMerged_0 from 51 {sv.namehint = "cfgMerged_0_cfg_old_tmp_14_a"} : (i64) -> i2
    %2555 = comb.extract %cfgMerged_0 from 53 {sv.namehint = "cfgMerged_0_cfg_old_tmp_14_atomic"} : (i64) -> i1
    %2556 = comb.extract %cfgMerged_0 from 54 {sv.namehint = "cfgMerged_0_cfg_old_tmp_14_c"} : (i64) -> i1
    %2557 = comb.extract %cfgMerged_0 from 55 {sv.namehint = "cfgMerged_0_cfg_old_tmp_14_l"} : (i64) -> i1
    %2558 = comb.mux bin %2557, %2557, %2550 {sv.namehint = "cfgMerged_0_cfgVec_1_6_l"} : i1
    %2559 = comb.mux bin %2557, %2556, %2549 {sv.namehint = "cfgMerged_0_cfgVec_1_6_c"} : i1
    %2560 = comb.mux bin %2557, %2555, %2548 {sv.namehint = "cfgMerged_0_cfgVec_1_6_atomic"} : i1
    %2561 = comb.mux bin %2557, %2553, %2546 {sv.namehint = "cfgMerged_0_cfgVec_1_6_x"} : i1
    %2562 = comb.mux bin %2557, %2551, %2544 {sv.namehint = "cfgMerged_0_cfgVec_1_6_r"} : i1
    %2563 = comb.and bin %2545, %2544 {sv.namehint = "_cfgMerged_0_cfgVec_6_w_T_1"} : i1
    %2564 = comb.mux bin %2557, %2552, %2563 {sv.namehint = "cfgMerged_0_cfgVec_1_6_w"} : i1
    %2565 = comb.extract %wdata_reg from 52 {sv.namehint = "_cfgMerged_0_cfgVec_6_a_T_3"} : (i64) -> i1
    %2566 = comb.icmp bin ne %2547, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_6_a_T_4"} : i2
    %2567 = comb.concat %2565, %2566 {sv.namehint = "_cfgMerged_0_cfgVec_6_a_T_5"} : i1, i1
    %2568 = comb.mux bin %2557, %2554, %2567 {sv.namehint = "cfgMerged_0_cfgVec_1_6_a"} : i2
    %2569 = comb.extract %wdata_reg from 56 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_15_r"} : (i64) -> i1
    %2570 = comb.extract %wdata_reg from 57 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_15_w"} : (i64) -> i1
    %2571 = comb.extract %wdata_reg from 58 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_15_x"} : (i64) -> i1
    %2572 = comb.extract %wdata_reg from 59 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_15_a"} : (i64) -> i2
    %2573 = comb.extract %wdata_reg from 61 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_15_atomic"} : (i64) -> i1
    %2574 = comb.extract %wdata_reg from 62 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_15_c"} : (i64) -> i1
    %2575 = comb.extract %wdata_reg from 63 {sv.namehint = "cfgMerged_0_cfg_w_m_tmp_15_l"} : (i64) -> i1
    %2576 = comb.extract %cfgMerged_0 from 56 {sv.namehint = "cfgMerged_0_cfg_old_tmp_15_r"} : (i64) -> i1
    %2577 = comb.extract %cfgMerged_0 from 57 {sv.namehint = "cfgMerged_0_cfg_old_tmp_15_w"} : (i64) -> i1
    %2578 = comb.extract %cfgMerged_0 from 58 {sv.namehint = "cfgMerged_0_cfg_old_tmp_15_x"} : (i64) -> i1
    %2579 = comb.extract %cfgMerged_0 from 59 {sv.namehint = "cfgMerged_0_cfg_old_tmp_15_a"} : (i64) -> i2
    %2580 = comb.extract %cfgMerged_0 from 61 {sv.namehint = "cfgMerged_0_cfg_old_tmp_15_atomic"} : (i64) -> i1
    %2581 = comb.extract %cfgMerged_0 from 62 {sv.namehint = "cfgMerged_0_cfg_old_tmp_15_c"} : (i64) -> i1
    %2582 = comb.extract %cfgMerged_0 from 63 {sv.namehint = "cfgMerged_0_cfg_old_tmp_15_l"} : (i64) -> i1
    %2583 = comb.mux bin %2582, %2582, %2575 {sv.namehint = "cfgMerged_0_cfgVec_1_7_l"} : i1
    %2584 = comb.mux bin %2582, %2581, %2574 {sv.namehint = "cfgMerged_0_cfgVec_1_7_c"} : i1
    %2585 = comb.mux bin %2582, %2580, %2573 {sv.namehint = "cfgMerged_0_cfgVec_1_7_atomic"} : i1
    %2586 = comb.mux bin %2582, %2578, %2571 {sv.namehint = "cfgMerged_0_cfgVec_1_7_x"} : i1
    %2587 = comb.mux bin %2582, %2576, %2569 {sv.namehint = "cfgMerged_0_cfgVec_1_7_r"} : i1
    %2588 = comb.and bin %2570, %2569 {sv.namehint = "_cfgMerged_0_cfgVec_7_w_T_1"} : i1
    %2589 = comb.mux bin %2582, %2577, %2588 {sv.namehint = "cfgMerged_0_cfgVec_1_7_w"} : i1
    %2590 = comb.extract %wdata_reg from 60 {sv.namehint = "_cfgMerged_0_cfgVec_7_a_T_3"} : (i64) -> i1
    %2591 = comb.icmp bin ne %2572, %c0_i2 {sv.namehint = "_cfgMerged_0_cfgVec_7_a_T_4"} : i2
    %2592 = comb.concat %2590, %2591 {sv.namehint = "_cfgMerged_0_cfgVec_7_a_T_5"} : i1, i1
    %2593 = comb.mux bin %2582, %2579, %2592 {sv.namehint = "cfgMerged_0_cfgVec_1_7_a"} : i2
    %2594 = comb.concat %2583, %2584, %2585, %2593, %2586, %2589, %2587, %2558, %2559, %2560, %2568, %2561, %2564, %2562, %2533, %2534, %2535, %2543, %2536, %2539, %2537, %2508, %2509, %2510, %2518, %2511, %2514, %2512, %2483, %2484, %2485, %2493, %2486, %2489, %2487, %2458, %2459, %2460, %2468, %2461, %2464, %2462, %2433, %2434, %2435, %2443, %2436, %2439, %2437, %2408, %2409, %2410, %2418, %2411, %2414, %2412 {sv.namehint = "_cfgMerged_0_T_41"} : i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1
    %2595 = comb.mux bin %wen_reg_147, %2594, %cfgMerged_0 : i64
    %2596 = comb.and bin %469, %871 {sv.namehint = "_wen_reg_T_297"} : i1
    %wen_reg_148 = seq.firreg %2596 clock %clock : i1
    %2597 = comb.mux bin %wen_reg_148, %wdata_reg, %400 : i64
    %2598 = comb.and bin %469, %872 {sv.namehint = "_wen_reg_T_299"} : i1
    %wen_reg_149 = seq.firreg %2598 clock %clock : i1
    %2599 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_19_T"} : i64
    %2600 = comb.and bin %perfEvents_19, %c540432780724273920_i64 {sv.namehint = "_perfEvents_19_T_2"} : i64
    %2601 = comb.or bin %2599, %2600 {sv.namehint = "_perfEvents_19_T_3"} : i64
    %2602 = comb.mux bin %wen_reg_149, %2601, %perfEvents_19 : i64
    %2603 = comb.and bin %469, %873 {sv.namehint = "_wen_reg_T_301"} : i1
    %wen_reg_150 = seq.firreg %2603 clock %clock : i1
    %2604 = comb.mux bin %wen_reg_150, %wdata_reg, %scause : i64
    %2605 = comb.and bin %469, %874 {sv.namehint = "_wen_reg_T_303"} : i1
    %wen_reg_151 = seq.firreg %2605 clock %clock : i1
    %2606 = comb.and bin %wdata_reg, %c-540432780724273921_i64 {sv.namehint = "_perfEvents_0_T"} : i64
    %2607 = comb.and bin %perfEvents_0, %c540432780724273920_i64 {sv.namehint = "_perfEvents_0_T_2"} : i64
    %2608 = comb.or bin %2606, %2607 {sv.namehint = "_perfEvents_0_T_3"} : i64
    %2609 = comb.mux bin %wen_reg_151, %2608, %perfEvents_0 : i64
    %2610 = comb.and bin %469, %875 {sv.namehint = "_wen_reg_T_305"} : i1
    %wen_reg_152 = seq.firreg %2610 clock %clock : i1
    %2611 = comb.mux bin %wen_reg_152, %wdata_reg, %310 : i64
    %2612 = comb.and bin %469, %876 {sv.namehint = "_wen_reg_T_307"} : i1
    %wen_reg_153 = seq.firreg %2612 clock %clock : i1
    %2613 = comb.mux bin %wen_reg_153, %wdata_reg, %REG_14 : i64
    %2614 = comb.and bin %469, %877 {sv.namehint = "_wen_reg_T_309"} : i1
    %wen_reg_154 = seq.firreg %2614 clock %clock : i1
    %2615 = comb.mux bin %wen_reg_154, %wdata_reg, %322 : i64
    %2616 = comb.or bin %2632, %io_in_bits_src_0 {sv.namehint = "_wdataFix_T"} : i64
    %2617 = comb.and bin %2632, %405 {sv.namehint = "_wdataFix_T_2"} : i64
    %2618 = comb.or bin %2632, %403 {sv.namehint = "_wdataFix_T_3"} : i64
    %2619 = comb.and bin %2632, %409 {sv.namehint = "_wdataFix_T_5"} : i64
    %2620 = comb.mux bin %411, %io_in_bits_src_0, %c0_i64 {sv.namehint = "_wdataFix_T_12"} : i64
    %2621 = comb.mux bin %412, %2616, %c0_i64 {sv.namehint = "_wdataFix_T_13"} : i64
    %2622 = comb.mux bin %413, %2617, %c0_i64 {sv.namehint = "_wdataFix_T_14"} : i64
    %2623 = comb.mux bin %414, %403, %c0_i64 {sv.namehint = "_wdataFix_T_15"} : i64
    %2624 = comb.mux bin %415, %2618, %c0_i64 {sv.namehint = "_wdataFix_T_16"} : i64
    %2625 = comb.mux bin %416, %2619, %c0_i64 {sv.namehint = "_wdataFix_T_17"} : i64
    %2626 = comb.or bin %2620, %2621, %2622, %2623, %2624, %2625 {sv.namehint = "wdataFix"} : i64
    %2627 = comb.extract %mipReg from 0 : (i64) -> i10
    %2628 = comb.and bin %2627, %115 : i10
    %2629 = comb.concat %c0_i54, %2628 : i54, i10
    %2630 = comb.mux bin %430, %mipReg, %c0_i64 {sv.namehint = "_rdataFix_T_4"} : i64
    %2631 = comb.mux bin %770, %2629, %c0_i64 {sv.namehint = "_rdataFix_T_5"} : i64
    %2632 = comb.or bin %2630, %2631 {sv.namehint = "_rdataFix_WIRE"} : i64
    %wdata_reg_1 = seq.firreg %2633 clock %clock : i64
    %2633 = comb.mux bin %469, %2626, %wdata_reg_1 : i64
    %2634 = comb.and bin %469, %430 {sv.namehint = "_wen_reg_T_311"} : i1
    %wen_reg_155 = seq.firreg %2634 clock %clock : i1
    %2635 = comb.and bin %wdata_reg_1, %c546_i64 {sv.namehint = "_mipReg_T"} : i64
    %2636 = comb.and bin %mipReg, %c-547_i64 {sv.namehint = "_mipReg_T_2"} : i64
    %2637 = comb.or bin %2635, %2636 {sv.namehint = "_mipReg_T_3"} : i64
    %2638 = comb.mux bin %wen_reg_155, %2637, %mipReg : i64
    %2639 = comb.and bin %469, %770 {sv.namehint = "_wen_reg_T_313"} : i1
    %wen_reg_156 = seq.firreg %2639 clock %clock : i1
    %2640 = comb.and bin %wdata_reg_1, %c2_i64 {sv.namehint = "_mipReg_T_4"} : i64
    %2641 = comb.and bin %mipReg, %c-3_i64 {sv.namehint = "_mipReg_T_6"} : i64
    %2642 = comb.or bin %2640, %2641 {sv.namehint = "_mipReg_T_7"} : i64
    %2643 = comb.mux bin %wen_reg_156, %2642, %2638 : i64
    %REG_23 = seq.firreg %csrio_fpu_fflags_valid clock %clock : i1
    %fcsr_REG = seq.firreg %csrio_fpu_fflags_bits clock %clock : i5
    %2644 = comb.extract %fcsr from 0 {sv.namehint = "fcsr_fcsrOld_3_fflags"} : (i64) -> i5
    %2645 = comb.or bin %fcsr_REG, %2644 {sv.namehint = "fcsr_fcsrNew_1_fflags"} : i5
    %2646 = comb.extract %fcsr from 5 {sv.namehint = "fcsr_hi_3"} : (i64) -> i59
    %2647 = comb.concat %2646, %2645 {sv.namehint = "_fcsr_T_21"} : i59, i5
    %2648 = comb.mux bin %REG_23, %2647, %1995 : i64
    %REG_24 = seq.firreg %csrio_fpu_dirty_fs clock %clock : i1
    %2649 = comb.or %REG_23, %wen_reg_98, %wen_reg_67, %wen_reg_38, %REG_24 {sv.namehint = "_T_359"} : i1
    %2650 = comb.extract %mstatus from 0 : (i64) -> i13
    %2651 = comb.extract %mstatus from 15 : (i64) -> i48
    %2652 = comb.concat %true, %2651, %c-1_i2, %2650 {sv.namehint = "_mstatus_T_8"} : i1, i48, i2, i13
    %2653 = comb.mux bin %2649, %2652, %2011 : i64
    %2654 = comb.extract %fcsr from 5 {sv.namehint = "_csrio_fpu_frm_WIRE_frm"} : (i64) -> i3
    %2655 = comb.extract %tdata1Phy_0 from 6 {sv.namehint = "_WIRE_3_m"} : (i64) -> i1
    %2656 = comb.and bin %2655, %459 {sv.namehint = "_T_380"} : i1
    %2657 = comb.extract %tdata1Phy_0 from 4 {sv.namehint = "_WIRE_5_s"} : (i64) -> i1
    %2658 = comb.and bin %2657, %438 {sv.namehint = "_T_401"} : i1
    %2659 = comb.extract %tdata1Phy_0 from 3 {sv.namehint = "_WIRE_7_u"} : (i64) -> i1
    %2660 = comb.and bin %2659, %443 {sv.namehint = "_T_423"} : i1
    %2661 = comb.or bin %2656, %2658, %2660 {sv.namehint = "_T_424"} : i1
    %2662 = comb.extract %tdata1Phy_1 from 6 {sv.namehint = "_WIRE_9_m"} : (i64) -> i1
    %2663 = comb.and bin %2662, %459 {sv.namehint = "_T_445"} : i1
    %2664 = comb.extract %tdata1Phy_1 from 4 {sv.namehint = "_WIRE_11_s"} : (i64) -> i1
    %2665 = comb.and bin %2664, %438 {sv.namehint = "_T_466"} : i1
    %2666 = comb.extract %tdata1Phy_1 from 3 {sv.namehint = "_WIRE_13_u"} : (i64) -> i1
    %2667 = comb.and bin %2666, %443 {sv.namehint = "_T_488"} : i1
    %2668 = comb.or bin %2663, %2665, %2667 {sv.namehint = "_T_489"} : i1
    %2669 = comb.extract %tdata1Phy_2 from 6 {sv.namehint = "_WIRE_15_m"} : (i64) -> i1
    %2670 = comb.and bin %2669, %459 {sv.namehint = "_T_510"} : i1
    %2671 = comb.extract %tdata1Phy_2 from 4 {sv.namehint = "_WIRE_17_s"} : (i64) -> i1
    %2672 = comb.and bin %2671, %438 {sv.namehint = "_T_531"} : i1
    %2673 = comb.extract %tdata1Phy_2 from 3 {sv.namehint = "_WIRE_19_u"} : (i64) -> i1
    %2674 = comb.and bin %2673, %443 {sv.namehint = "_T_553"} : i1
    %2675 = comb.or bin %2670, %2672, %2674 {sv.namehint = "_T_554"} : i1
    %2676 = comb.extract %tdata1Phy_3 from 6 {sv.namehint = "_WIRE_21_m"} : (i64) -> i1
    %2677 = comb.and bin %2676, %459 {sv.namehint = "_T_575"} : i1
    %2678 = comb.extract %tdata1Phy_3 from 4 {sv.namehint = "_WIRE_23_s"} : (i64) -> i1
    %2679 = comb.and bin %2678, %438 {sv.namehint = "_T_596"} : i1
    %2680 = comb.extract %tdata1Phy_3 from 3 {sv.namehint = "_WIRE_25_u"} : (i64) -> i1
    %2681 = comb.and bin %2680, %443 {sv.namehint = "_T_618"} : i1
    %2682 = comb.or bin %2677, %2679, %2681 {sv.namehint = "_T_619"} : i1
    %2683 = comb.extract %tdata1Phy_4 from 6 {sv.namehint = "_WIRE_27_m"} : (i64) -> i1
    %2684 = comb.and bin %2683, %459 {sv.namehint = "_T_640"} : i1
    %2685 = comb.extract %tdata1Phy_4 from 4 {sv.namehint = "_WIRE_29_s"} : (i64) -> i1
    %2686 = comb.and bin %2685, %438 {sv.namehint = "_T_661"} : i1
    %2687 = comb.extract %tdata1Phy_4 from 3 {sv.namehint = "_WIRE_31_u"} : (i64) -> i1
    %2688 = comb.and bin %2687, %443 {sv.namehint = "_T_683"} : i1
    %2689 = comb.or bin %2684, %2686, %2688 {sv.namehint = "_T_684"} : i1
    %2690 = comb.extract %tdata1Phy_5 from 6 {sv.namehint = "_WIRE_33_m"} : (i64) -> i1
    %2691 = comb.and bin %2690, %459 {sv.namehint = "_T_705"} : i1
    %2692 = comb.extract %tdata1Phy_5 from 4 {sv.namehint = "_WIRE_35_s"} : (i64) -> i1
    %2693 = comb.and bin %2692, %438 {sv.namehint = "_T_726"} : i1
    %2694 = comb.extract %tdata1Phy_5 from 3 {sv.namehint = "_WIRE_37_u"} : (i64) -> i1
    %2695 = comb.and bin %2694, %443 {sv.namehint = "_T_748"} : i1
    %2696 = comb.or bin %2691, %2693, %2695 {sv.namehint = "_T_749"} : i1
    %2697 = comb.extract %tdata1Phy_6 from 6 {sv.namehint = "_WIRE_39_m"} : (i64) -> i1
    %2698 = comb.and bin %2697, %459 {sv.namehint = "_T_770"} : i1
    %2699 = comb.extract %tdata1Phy_6 from 4 {sv.namehint = "_WIRE_41_s"} : (i64) -> i1
    %2700 = comb.and bin %2699, %438 {sv.namehint = "_T_791"} : i1
    %2701 = comb.extract %tdata1Phy_6 from 3 {sv.namehint = "_WIRE_43_u"} : (i64) -> i1
    %2702 = comb.and bin %2701, %443 {sv.namehint = "_T_813"} : i1
    %2703 = comb.or bin %2698, %2700, %2702 {sv.namehint = "_T_814"} : i1
    %2704 = comb.extract %tdata1Phy_7 from 6 {sv.namehint = "_WIRE_45_m"} : (i64) -> i1
    %2705 = comb.and bin %2704, %459 {sv.namehint = "_T_835"} : i1
    %2706 = comb.extract %tdata1Phy_7 from 4 {sv.namehint = "_WIRE_47_s"} : (i64) -> i1
    %2707 = comb.and bin %2706, %438 {sv.namehint = "_T_856"} : i1
    %2708 = comb.extract %tdata1Phy_7 from 3 {sv.namehint = "_WIRE_49_u"} : (i64) -> i1
    %2709 = comb.and bin %2708, %443 {sv.namehint = "_T_878"} : i1
    %2710 = comb.or bin %2705, %2707, %2709 {sv.namehint = "_T_879"} : i1
    %2711 = comb.extract %tdata1Phy_8 from 6 {sv.namehint = "_WIRE_51_m"} : (i64) -> i1
    %2712 = comb.and bin %2711, %459 {sv.namehint = "_T_900"} : i1
    %2713 = comb.extract %tdata1Phy_8 from 4 {sv.namehint = "_WIRE_53_s"} : (i64) -> i1
    %2714 = comb.and bin %2713, %438 {sv.namehint = "_T_921"} : i1
    %2715 = comb.extract %tdata1Phy_8 from 3 {sv.namehint = "_WIRE_55_u"} : (i64) -> i1
    %2716 = comb.and bin %2715, %443 {sv.namehint = "_T_943"} : i1
    %2717 = comb.or bin %2712, %2714, %2716 {sv.namehint = "_T_944"} : i1
    %2718 = comb.extract %tdata1Phy_9 from 6 {sv.namehint = "_WIRE_57_m"} : (i64) -> i1
    %2719 = comb.and bin %2718, %459 {sv.namehint = "_T_965"} : i1
    %2720 = comb.extract %tdata1Phy_9 from 4 {sv.namehint = "_WIRE_59_s"} : (i64) -> i1
    %2721 = comb.and bin %2720, %438 {sv.namehint = "_T_986"} : i1
    %2722 = comb.extract %tdata1Phy_9 from 3 {sv.namehint = "_WIRE_61_u"} : (i64) -> i1
    %2723 = comb.and bin %2722, %443 {sv.namehint = "_T_1008"} : i1
    %2724 = comb.or bin %2719, %2721, %2723 {sv.namehint = "_T_1009"} : i1
    %2725 = comb.or bin %775, %729 {sv.namehint = "_csrio_customCtrl_frontend_trigger_t_valid_T_2"} : i1
    %2726 = comb.or %14, %13 {sv.namehint = "_csrio_customCtrl_frontend_trigger_t_valid_T_11"} : i1
    %2727 = comb.concat %false, %2726 : i1, i1
    %2728 = comb.mux bin %1530, %c-2_i2, %2727 {sv.namehint = "_csrio_customCtrl_frontend_trigger_t_valid_T_15"} : i2
    %2729 = comb.mux bin %8, %c0_i2, %2728 {sv.namehint = "_csrio_customCtrl_frontend_trigger_t_valid_T_17"} : i2
    %2730 = comb.mux bin %20, %c1_i2, %2729 {sv.namehint = "_csrio_customCtrl_frontend_trigger_t_valid_T_19"} : i2
    %2731 = comb.mux bin %11, %c0_i2, %2730 {sv.namehint = "_csrio_customCtrl_frontend_trigger_t_valid_T_21"} : i2
    %2732 = comb.mux bin %23, %c-2_i2, %2731 {sv.namehint = "_csrio_customCtrl_frontend_trigger_t_valid_T_23"} : i2
    %2733 = comb.icmp bin eq %2732, %c0_i2 {sv.namehint = "_csrio_customCtrl_frontend_trigger_t_valid_T_24"} : i2
    %2734 = comb.and bin %449, %2725, %2733 {sv.namehint = "_csrio_customCtrl_frontend_trigger_t_valid_T_25"} : i1
    %csrio_customCtrl_frontend_trigger_t_valid_REG = seq.firreg %2734 clock %clock : i1
    %2735 = comb.or bin %775, %729 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_2"} : i1
    %2736 = comb.or %14, %13 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_11"} : i1
    %2737 = comb.concat %false, %2736 : i1, i1
    %2738 = comb.mux bin %1530, %c-2_i2, %2737 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_15"} : i2
    %2739 = comb.mux bin %8, %c0_i2, %2738 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_17"} : i2
    %2740 = comb.mux bin %20, %c1_i2, %2739 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_19"} : i2
    %2741 = comb.mux bin %11, %c0_i2, %2740 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_21"} : i2
    %2742 = comb.mux bin %23, %c-2_i2, %2741 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_23"} : i2
    %2743 = comb.icmp bin ne %2742, %c0_i2 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_24"} : i2
    %2744 = comb.and bin %449, %2735, %2743 {sv.namehint = "_csrio_customCtrl_mem_trigger_t_valid_T_25"} : i1
    %csrio_customCtrl_mem_trigger_t_valid_REG = seq.firreg %2744 clock %clock : i1
    %2745 = comb.icmp bin eq %io_in_bits_uop_ctrl_fuOpType, %c0_i7 {sv.namehint = "_isXRet_T"} : i7
    %2746 = comb.and bin %755, %2745 {sv.namehint = "isEbreak"} : i1
    %2747 = comb.icmp bin eq %401, %c0_i12 {sv.namehint = "_isEcall_T"} : i12
    %2748 = comb.and bin %2747, %2745 {sv.namehint = "isEcall"} : i1
    %2749 = comb.icmp bin eq %401, %c258_i12 {sv.namehint = "_isSret_T"} : i12
    %2750 = comb.icmp bin eq %io_in_bits_uop_ctrl_fuOpType, %c4_i7 {sv.namehint = "isWFI"} : i7
    %2751 = comb.and bin %io_in_valid, %741, %2745 {sv.namehint = "_T_1031"} : i1
    %2752 = comb.icmp bin ne %priviledgeMode, %c-1_i2 {sv.namehint = "_delegS_T_3"} : i2
    %2753 = comb.and bin %2751, %2752 {sv.namehint = "illegalMret"} : i1
    %2754 = comb.and bin %io_in_valid, %2749, %2745 {sv.namehint = "_T_1035"} : i1
    %2755 = comb.icmp bin eq %priviledgeMode, %c0_i2 {sv.namehint = "_intrVecEnable_11_T_2"} : i2
    %2756 = comb.and bin %2754, %2755 {sv.namehint = "illegalSret"} : i1
    %2757 = comb.and bin %2754, %438, %50 {sv.namehint = "illegalSModeSret"} : i1
    %2758 = comb.and bin %io_in_valid, %2750, %2752, %49 {sv.namehint = "illegalWFI"} : i1
    %2759 = comb.icmp bin ne %445, %c0_i2 {sv.namehint = "_isIllegalAddr_T_1"} : i2
    %2760 = comb.xor bin %755, %true {sv.namehint = "_isIllegalAddr_illegalAddr_T_1"} : i1
    %2761 = comb.or bin %811, %857, %850, %720, %756, %871, %829, %783, %730, %838, %814, %776, %773, %805, %837, %721, %782, %823, %877, %751, %875, %834, %780, %744, %841, %799, %771, %734, %807, %848, %716, %832, %772, %735, %840, %825, %767, %758, %745, %784, %824, %849, %855, %754, %791, %759, %725, %843, %800, %790, %718, %853, %813, %737, %860, %785, %722, %777, %806, %768, %856, %719, %729, %775, %815, %724, %820, %865, %742, %779, %804, %851, %876, %746, %798, %765, %723, %839, %833, %793, %736, %846, %861, %740, %781, %818, %845, %732, %816, %868, %828, %817, %797, %760, %752, %869, %831, %788, %762, %835, %862, %738, %774, %802, %847, %727, %826, %728, %870, %430, %863, %748, %858, %852, %803, %769, %731, %867, %822, %796, %761, %792, %830, %872, %750, %764, %794, %859, %739, %809, %766, %726, %844, %827, %808, %757, %717, %836, %866, %749, %787, %801, %874, %854, %753, %789, %795, %842, %741, %810, %821, %440, %770, %812, %873, %747, %733, %864, %743, %763, %778, %819, %786 : i1
    %2762 = comb.xor %2761, %true : i1
    %2763 = comb.and %io_in_valid, %2759, %2762, %2760 {sv.namehint = "isIllegalAddr"} : i1
    %2764 = comb.xor bin %468, %true {sv.namehint = "_isIllegalAccess_T"} : i1
    %2765 = comb.and bin %449, %2764 {sv.namehint = "isIllegalAccess"} : i1
    %2766 = comb.extract %dcsr from 4 {sv.namehint = "_tlbBundle_priv_dmode_WIRE_mprven"} : (i32) -> i1
    %2767 = comb.and bin %debugMode, %2766 {sv.namehint = "_tlbBundle_priv_dmode_T_16"} : i1
    %2768 = comb.mux bin %45, %44, %priviledgeMode {sv.namehint = "_tlbBundle_priv_dmode_T_18"} : i2
    %2769 = comb.mux bin %2767, %c-1_i2, %2768 {sv.namehint = "tlbBundle_priv_dmode"} : i2
    %2770 = comb.and bin %440, %449 {sv.namehint = "resetSatp"} : i1
    %2771 = comb.xor bin %2748, %true {sv.namehint = "_isXRet_T_2"} : i1
    %2772 = comb.xor bin %2746, %true {sv.namehint = "_isXRet_T_4"} : i1
    %2773 = comb.and bin %io_in_valid, %2745, %2771, %2772 {sv.namehint = "_flushPipe_T_5"} : i1
    %2774 = comb.or bin %2770, %2773 {sv.namehint = "flushPipe"} : i1
    %2775 = comb.and bin %io_in_valid, %777, %2745 {sv.namehint = "_T_1013"} : i1
    %2776 = comb.extract %mstatus from 17 {sv.namehint = "_mstatusNew_WIRE_2_mprv"} : (i64) -> i1
    %2777 = comb.extract %dcsr from 0 {sv.namehint = "dcsrNew_prv"} : (i32) -> i2
    %2778 = comb.extract %dcsr from 0 {sv.namehint = "_WIRE_63_prv"} : (i32) -> i2
    %2779 = comb.icmp bin eq %2778, %c-1_i2 : i2
    %2780 = comb.and %2779, %2776 {sv.namehint = "mstatusNew_1_mprv"} : i1
    %2781 = comb.extract %mstatus from 0 {sv.namehint = "mstatus_lo_1"} : (i64) -> i17
    %2782 = comb.extract %mstatus from 18 : (i64) -> i46
    %2783 = comb.concat %2782, %2780, %2781 {sv.namehint = "_mstatus_T_9"} : i46, i1, i17
    %2784 = comb.mux bin %2775, %2783, %2653 : i64
    %2785 = comb.mux bin %2775, %2777, %priviledgeMode : i2
    %2786 = comb.extract %dpc from 0 {sv.namehint = "_retTarget_T"} : (i64) -> i39
    %2787 = comb.or %2775, %debugIntrEnable : i1
    %2788 = comb.xor %2775, %true : i1
    %2789 = comb.and %2788, %debugMode : i1
    %2790 = comb.xor bin %2753, %true {sv.namehint = "_T_1032"} : i1
    %2791 = comb.and bin %2751, %2790 {sv.namehint = "_T_1033"} : i1
    %2792 = comb.extract %mstatus from 7 {sv.namehint = "mstatusNew_2_ie_m"} : (i64) -> i1
    %2793 = comb.extract %mstatus from 11 {sv.namehint = "mstatusOld_1_mpp"} : (i64) -> i2
    %2794 = comb.extract %mstatus from 17 {sv.namehint = "_mstatusNew_WIRE_4_mprv"} : (i64) -> i1
    %2795 = comb.mux bin %2791, %2793, %2785 : i2
    %2796 = comb.icmp bin eq %2793, %c-1_i2 : i2
    %2797 = comb.and %2796, %2794 {sv.namehint = "mstatusNew_2_mprv"} : i1
    %2798 = comb.extract %mstatus from 0 {sv.namehint = "mstatus_lo_lo_lo_2"} : (i64) -> i3
    %2799 = comb.extract %mstatus from 13 {sv.namehint = "mstatus_lo_hi_hi_hi_2"} : (i64) -> i4
    %2800 = comb.extract %mstatus from 8 : (i64) -> i3
    %2801 = comb.extract %mstatus from 4 : (i64) -> i3
    %2802 = comb.extract %mstatus from 18 : (i64) -> i46
    %2803 = comb.concat %2802, %2797, %2799, %c0_i2, %2800, %true, %2801, %2792, %2798 {sv.namehint = "_mstatus_T_10"} : i46, i1, i4, i2, i3, i1, i3, i1, i3
    %2804 = comb.mux bin %2791, %2803, %2784 : i64
    %2805 = comb.extract %mepc from 0 {sv.namehint = "_retTarget_T_1"} : (i64) -> i39
    %2806 = comb.mux bin %2791, %2805, %2786 : i39
    %2807 = comb.xor bin %2756, %true {sv.namehint = "_T_1036"} : i1
    %2808 = comb.xor bin %2757, %true {sv.namehint = "_T_1038"} : i1
    %2809 = comb.and bin %2754, %2807, %2808 {sv.namehint = "_T_1039"} : i1
    %2810 = comb.extract %mstatus from 5 {sv.namehint = "mstatusNew_3_ie_s"} : (i64) -> i1
    %2811 = comb.extract %mstatus from 8 {sv.namehint = "mstatusOld_2_spp"} : (i64) -> i1
    %2812 = comb.extract %mstatus from 0 {sv.namehint = "mstatusNew_3_ie_u"} : (i64) -> i1
    %2813 = comb.concat %false, %2811 {sv.namehint = "_priviledgeMode_T"} : i1, i1
    %2814 = comb.mux bin %2809, %2813, %2795 : i2
    %2815 = comb.extract %mstatus from 2 : (i64) -> i3
    %2816 = comb.extract %mstatus from 6 : (i64) -> i2
    %2817 = comb.extract %mstatus from 9 {sv.namehint = "mstatus_lo_hi_hi_3"} : (i64) -> i8
    %2818 = comb.extract %mstatus from 18 : (i64) -> i46
    %2819 = comb.concat %2818, %false, %2817, %false, %2816, %true, %2815, %2810, %2812 {sv.namehint = "_mstatus_T_11"} : i46, i1, i8, i1, i2, i1, i3, i1, i1
    %2820 = comb.mux bin %2809, %2819, %2804 : i64
    %2821 = comb.extract %sepc from 0 {sv.namehint = "_retTarget_T_2"} : (i64) -> i39
    %2822 = comb.mux bin %2809, %2821, %2806 : i39
    %2823 = comb.and bin %io_in_valid, %786, %2745 {sv.namehint = "_T_1041"} : i1
    %2824 = comb.extract %mstatus from 4 {sv.namehint = "mstatusNew_4_ie_u"} : (i64) -> i1
    %2825 = comb.mux bin %2823, %c0_i2, %2814 : i2
    %2826 = comb.extract %mstatus from 1 : (i64) -> i3
    %2827 = comb.extract %mstatus from 5 : (i64) -> i59
    %2828 = comb.concat %2827, %true, %2826, %2824 {sv.namehint = "_mstatus_T_12"} : i59, i1, i3, i1
    %2829 = comb.mux bin %2823, %2828, %2820 : i64
    %2830 = comb.mux bin %2823, %c0_i39, %2822 {sv.namehint = "retTarget"} : i39
    %2831 = comb.and bin %459, %4 {sv.namehint = "_ebreakCauseException_T_1"} : i1
    %2832 = comb.and bin %438, %3 {sv.namehint = "_ebreakCauseException_T_3"} : i1
    %2833 = comb.and bin %443, %2 {sv.namehint = "_ebreakCauseException_T_6"} : i1
    %2834 = comb.or bin %2831, %2832, %2833, %debugMode {sv.namehint = "_csrExceptionVec_3_T_1"} : i1
    %2835 = comb.and bin %io_in_valid, %2746, %2834 {sv.namehint = "csrExceptionVec_3"} : i1
    %2836 = comb.and bin %459, %io_in_valid, %2748 {sv.namehint = "csrExceptionVec_11"} : i1
    %2837 = comb.and bin %438, %io_in_valid, %2748 {sv.namehint = "csrExceptionVec_9"} : i1
    %2838 = comb.and bin %443, %io_in_valid, %2748 {sv.namehint = "csrExceptionVec_8"} : i1
    %2839 = comb.or bin %2763, %2765, %2753, %2756, %2757, %2758 {sv.namehint = "csrExceptionVec_2"} : i1
    %2840 = comb.extract %mideleg from 0 : (i64) -> i12
    %2841 = comb.and bin %2840, %38 : i12
    %2842 = comb.and bin %csrio_externalInterrupt_debug, %debugIntrEnable {sv.namehint = "debugIntr"} : i1
    %2843 = comb.xor bin %1, %true {sv.namehint = "_disableInterrupt_T"} : i1
    %2844 = comb.and bin %0, %2843 {sv.namehint = "_disableInterrupt_T_1"} : i1
    %2845 = comb.or bin %debugMode, %2844 {sv.namehint = "disableInterrupt"} : i1
    %2846 = comb.extract %2841 from 0 {sv.namehint = "_T_1043"} : (i12) -> i1
    %2847 = comb.extract %2841 from 1 {sv.namehint = "_T_1044"} : (i12) -> i1
    %2848 = comb.extract %2841 from 2 {sv.namehint = "_T_1045"} : (i12) -> i1
    %2849 = comb.extract %2841 from 3 {sv.namehint = "_T_1046"} : (i12) -> i1
    %2850 = comb.extract %2841 from 4 {sv.namehint = "_T_1047"} : (i12) -> i1
    %2851 = comb.extract %2841 from 5 {sv.namehint = "_T_1048"} : (i12) -> i1
    %2852 = comb.extract %2841 from 6 {sv.namehint = "_T_1049"} : (i12) -> i1
    %2853 = comb.extract %2841 from 7 {sv.namehint = "_T_1050"} : (i12) -> i1
    %2854 = comb.extract %2841 from 8 {sv.namehint = "_T_1051"} : (i12) -> i1
    %2855 = comb.extract %2841 from 9 {sv.namehint = "_T_1052"} : (i12) -> i1
    %2856 = comb.extract %2841 from 10 {sv.namehint = "_T_1053"} : (i12) -> i1
    %2857 = comb.extract %2841 from 11 {sv.namehint = "_T_1054"} : (i12) -> i1
    %2858 = comb.and bin %438, %42 {sv.namehint = "_intrVecEnable_0_T_1"} : i1
    %2859 = comb.or bin %2858, %2755 {sv.namehint = "_intrVecEnable_0_T_3"} : i1
    %2860 = comb.and bin %459, %43 {sv.namehint = "_intrVecEnable_0_T_5"} : i1
    %2861 = comb.or bin %2860, %2752 {sv.namehint = "_intrVecEnable_0_T_7"} : i1
    %2862 = comb.mux bin %2846, %2859, %2861 {sv.namehint = "_intrVecEnable_0_T_8"} : i1
    %2863 = comb.xor bin %2845, %true {sv.namehint = "_intrVecEnable_11_T_9"} : i1
    %2864 = comb.and bin %2862, %2863 {sv.namehint = "intrVecEnable_0"} : i1
    %2865 = comb.and bin %438, %42 {sv.namehint = "_intrVecEnable_1_T_1"} : i1
    %2866 = comb.or bin %2865, %2755 {sv.namehint = "_intrVecEnable_1_T_3"} : i1
    %2867 = comb.and bin %459, %43 {sv.namehint = "_intrVecEnable_1_T_5"} : i1
    %2868 = comb.or bin %2867, %2752 {sv.namehint = "_intrVecEnable_1_T_7"} : i1
    %2869 = comb.mux bin %2847, %2866, %2868 {sv.namehint = "_intrVecEnable_1_T_8"} : i1
    %2870 = comb.and bin %2869, %2863 {sv.namehint = "intrVecEnable_1"} : i1
    %2871 = comb.and bin %438, %42 {sv.namehint = "_intrVecEnable_2_T_1"} : i1
    %2872 = comb.or bin %2871, %2755 {sv.namehint = "_intrVecEnable_2_T_3"} : i1
    %2873 = comb.and bin %459, %43 {sv.namehint = "_intrVecEnable_2_T_5"} : i1
    %2874 = comb.or bin %2873, %2752 {sv.namehint = "_intrVecEnable_2_T_7"} : i1
    %2875 = comb.mux bin %2848, %2872, %2874 {sv.namehint = "_intrVecEnable_2_T_8"} : i1
    %2876 = comb.and bin %2875, %2863 {sv.namehint = "intrVecEnable_2"} : i1
    %2877 = comb.and bin %438, %42 {sv.namehint = "_intrVecEnable_3_T_1"} : i1
    %2878 = comb.or bin %2877, %2755 {sv.namehint = "_intrVecEnable_3_T_3"} : i1
    %2879 = comb.and bin %459, %43 {sv.namehint = "_intrVecEnable_3_T_5"} : i1
    %2880 = comb.or bin %2879, %2752 {sv.namehint = "_intrVecEnable_3_T_7"} : i1
    %2881 = comb.mux bin %2849, %2878, %2880 {sv.namehint = "_intrVecEnable_3_T_8"} : i1
    %2882 = comb.and bin %2881, %2863 {sv.namehint = "intrVecEnable_3"} : i1
    %2883 = comb.and bin %438, %42 {sv.namehint = "_intrVecEnable_4_T_1"} : i1
    %2884 = comb.or bin %2883, %2755 {sv.namehint = "_intrVecEnable_4_T_3"} : i1
    %2885 = comb.and bin %459, %43 {sv.namehint = "_intrVecEnable_4_T_5"} : i1
    %2886 = comb.or bin %2885, %2752 {sv.namehint = "_intrVecEnable_4_T_7"} : i1
    %2887 = comb.mux bin %2850, %2884, %2886 {sv.namehint = "_intrVecEnable_4_T_8"} : i1
    %2888 = comb.and bin %2887, %2863 {sv.namehint = "intrVecEnable_4"} : i1
    %2889 = comb.and bin %438, %42 {sv.namehint = "_intrVecEnable_5_T_1"} : i1
    %2890 = comb.or bin %2889, %2755 {sv.namehint = "_intrVecEnable_5_T_3"} : i1
    %2891 = comb.and bin %459, %43 {sv.namehint = "_intrVecEnable_5_T_5"} : i1
    %2892 = comb.or bin %2891, %2752 {sv.namehint = "_intrVecEnable_5_T_7"} : i1
    %2893 = comb.mux bin %2851, %2890, %2892 {sv.namehint = "_intrVecEnable_5_T_8"} : i1
    %2894 = comb.and bin %2893, %2863 {sv.namehint = "intrVecEnable_5"} : i1
    %2895 = comb.and bin %438, %42 {sv.namehint = "_intrVecEnable_6_T_1"} : i1
    %2896 = comb.or bin %2895, %2755 {sv.namehint = "_intrVecEnable_6_T_3"} : i1
    %2897 = comb.and bin %459, %43 {sv.namehint = "_intrVecEnable_6_T_5"} : i1
    %2898 = comb.or bin %2897, %2752 {sv.namehint = "_intrVecEnable_6_T_7"} : i1
    %2899 = comb.mux bin %2852, %2896, %2898 {sv.namehint = "_intrVecEnable_6_T_8"} : i1
    %2900 = comb.and bin %2899, %2863 {sv.namehint = "intrVecEnable_6"} : i1
    %2901 = comb.and bin %438, %42 {sv.namehint = "_intrVecEnable_7_T_1"} : i1
    %2902 = comb.or bin %2901, %2755 {sv.namehint = "_intrVecEnable_7_T_3"} : i1
    %2903 = comb.and bin %459, %43 {sv.namehint = "_intrVecEnable_7_T_5"} : i1
    %2904 = comb.or bin %2903, %2752 {sv.namehint = "_intrVecEnable_7_T_7"} : i1
    %2905 = comb.mux bin %2853, %2902, %2904 {sv.namehint = "_intrVecEnable_7_T_8"} : i1
    %2906 = comb.and bin %2905, %2863 {sv.namehint = "intrVecEnable_7"} : i1
    %2907 = comb.and bin %438, %42 {sv.namehint = "_intrVecEnable_8_T_1"} : i1
    %2908 = comb.or bin %2907, %2755 {sv.namehint = "_intrVecEnable_8_T_3"} : i1
    %2909 = comb.and bin %459, %43 {sv.namehint = "_intrVecEnable_8_T_5"} : i1
    %2910 = comb.or bin %2909, %2752 {sv.namehint = "_intrVecEnable_8_T_7"} : i1
    %2911 = comb.mux bin %2854, %2908, %2910 {sv.namehint = "_intrVecEnable_8_T_8"} : i1
    %2912 = comb.and bin %2911, %2863 {sv.namehint = "intrVecEnable_8"} : i1
    %2913 = comb.and bin %438, %42 {sv.namehint = "_intrVecEnable_9_T_1"} : i1
    %2914 = comb.or bin %2913, %2755 {sv.namehint = "_intrVecEnable_9_T_3"} : i1
    %2915 = comb.and bin %459, %43 {sv.namehint = "_intrVecEnable_9_T_5"} : i1
    %2916 = comb.or bin %2915, %2752 {sv.namehint = "_intrVecEnable_9_T_7"} : i1
    %2917 = comb.mux bin %2855, %2914, %2916 {sv.namehint = "_intrVecEnable_9_T_8"} : i1
    %2918 = comb.and bin %2917, %2863 {sv.namehint = "intrVecEnable_9"} : i1
    %2919 = comb.and bin %438, %42 {sv.namehint = "_intrVecEnable_10_T_1"} : i1
    %2920 = comb.or bin %2919, %2755 {sv.namehint = "_intrVecEnable_10_T_3"} : i1
    %2921 = comb.and bin %459, %43 {sv.namehint = "_intrVecEnable_10_T_5"} : i1
    %2922 = comb.or bin %2921, %2752 {sv.namehint = "_intrVecEnable_10_T_7"} : i1
    %2923 = comb.mux bin %2856, %2920, %2922 {sv.namehint = "_intrVecEnable_10_T_8"} : i1
    %2924 = comb.and bin %2923, %2863 {sv.namehint = "intrVecEnable_10"} : i1
    %2925 = comb.and bin %438, %42 {sv.namehint = "_intrVecEnable_11_T_1"} : i1
    %2926 = comb.or bin %2925, %2755 {sv.namehint = "_intrVecEnable_11_T_3"} : i1
    %2927 = comb.and bin %459, %43 {sv.namehint = "_intrVecEnable_11_T_5"} : i1
    %2928 = comb.or bin %2927, %2752 {sv.namehint = "_intrVecEnable_11_T_7"} : i1
    %2929 = comb.mux bin %2857, %2926, %2928 {sv.namehint = "_intrVecEnable_11_T_8"} : i1
    %2930 = comb.and bin %2929, %2863 {sv.namehint = "intrVecEnable_11"} : i1
    %2931 = comb.and bin %2842, %5 {sv.namehint = "_intrVec_T_1"} : i1
    %2932 = comb.extract %mie from 0 {sv.namehint = "_csrio_wfi_event_T"} : (i64) -> i12
    %2933 = comb.concat %2930, %2924, %2918, %2912, %2906, %2900, %2894, %2888, %2882, %2876, %2870, %2864 {sv.namehint = "_intrVec_T_5"} : i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1
    %2934 = comb.and bin %2932, %38, %2933 {sv.namehint = "_intrVec_T_6"} : i12
    %2935 = comb.concat %2931, %2934 {sv.namehint = "intrVec"} : i1, i12
    %2936 = comb.icmp bin ne %2935, %c0_i13 {sv.namehint = "intrBitSet"} : i13
    %2937 = comb.and bin %2932, %38 {sv.namehint = "_csrio_wfi_event_T_2"} : i12
    %2938 = comb.icmp bin ne %2937, %c0_i12 {sv.namehint = "_csrio_wfi_event_T_3"} : i12
    %2939 = comb.or bin %2842, %2938 {sv.namehint = "_csrio_wfi_event_T_4"} : i1
    %2940 = comb.extract %2934 from 4 {sv.namehint = "_intrNO_T"} : (i12) -> i1
    %2941 = comb.concat %2940, %c0_i2 {sv.namehint = "_intrNO_T_1"} : i1, i2
    %2942 = comb.extract %2934 from 0 {sv.namehint = "_intrNO_T_2"} : (i12) -> i1
    %2943 = comb.mux bin %2942, %c0_i3, %2941 {sv.namehint = "_intrNO_T_3"} : i3
    %2944 = comb.extract %2934 from 8 {sv.namehint = "_intrNO_T_4"} : (i12) -> i1
    %2945 = comb.concat %false, %2943 : i1, i3
    %2946 = comb.mux bin %2944, %c-8_i4, %2945 {sv.namehint = "_intrNO_T_5"} : i4
    %2947 = comb.extract %2934 from 5 {sv.namehint = "_intrNO_T_6"} : (i12) -> i1
    %2948 = comb.mux bin %2947, %c5_i4, %2946 {sv.namehint = "_intrNO_T_7"} : i4
    %2949 = comb.extract %2934 from 1 {sv.namehint = "_intrNO_T_8"} : (i12) -> i1
    %2950 = comb.mux bin %2949, %c1_i4, %2948 {sv.namehint = "_intrNO_T_9"} : i4
    %2951 = comb.extract %2934 from 9 {sv.namehint = "_intrNO_T_10"} : (i12) -> i1
    %2952 = comb.mux bin %2951, %c-7_i4, %2950 {sv.namehint = "_intrNO_T_11"} : i4
    %2953 = comb.extract %2934 from 7 {sv.namehint = "_intrNO_T_12"} : (i12) -> i1
    %2954 = comb.mux bin %2953, %c7_i4, %2952 {sv.namehint = "_intrNO_T_13"} : i4
    %2955 = comb.extract %2934 from 3 {sv.namehint = "_intrNO_T_14"} : (i12) -> i1
    %2956 = comb.mux bin %2955, %c3_i4, %2954 {sv.namehint = "_intrNO_T_15"} : i4
    %2957 = comb.extract %2934 from 11 {sv.namehint = "_intrNO_T_16"} : (i12) -> i1
    %2958 = comb.mux bin %2957, %c-5_i4, %2956 {sv.namehint = "_intrNO_T_17"} : i4
    %2959 = comb.mux bin %2931, %c-4_i4, %2958 {sv.namehint = "intrNO"} : i4
    %2960 = comb.and bin %csrio_exception_valid, %csrio_exception_bits_isInterrupt {sv.namehint = "raiseIntr"} : i1
    %2961 = comb.icmp bin ne %priviledgeMode, %c-1_i2 {sv.namehint = "_ivmEnable_T"} : i2
    %2962 = comb.extract %satp from 60 {sv.namehint = "_ivmEnable_WIRE_mode"} : (i64) -> i4
    %2963 = comb.icmp bin eq %2962, %c-8_i4 {sv.namehint = "_ivmEnable_T_4"} : i4
    %2964 = comb.and bin %2961, %2963 {sv.namehint = "ivmEnable"} : i1
    %2965 = comb.extract %csrio_exception_bits_uop_cf_pc from 38 {sv.namehint = "iexceptionPC_signBit"} : (i39) -> i1
    %2966 = comb.replicate %2965 : (i1) -> i25
    %2967 = comb.mux bin %2964, %2966, %c0_i25 : i25
    %2968 = comb.concat %2967, %csrio_exception_bits_uop_cf_pc {sv.namehint = "iexceptionPC"} : i25, i39
    %2969 = comb.icmp bin ne %2769, %c-1_i2 {sv.namehint = "_dvmEnable_T"} : i2
    %2970 = comb.extract %satp from 60 {sv.namehint = "_dvmEnable_WIRE_mode"} : (i64) -> i4
    %2971 = comb.icmp bin eq %2970, %c-8_i4 {sv.namehint = "_dvmEnable_T_4"} : i4
    %2972 = comb.and bin %2969, %2971 {sv.namehint = "dvmEnable"} : i1
    %2973 = comb.replicate %2965 : (i1) -> i25
    %2974 = comb.mux bin %2972, %2973, %c0_i25 : i25
    %2975 = comb.concat %2974, %csrio_exception_bits_uop_cf_pc {sv.namehint = "difftest_exceptionPC"} : i25, i39
    %2976 = comb.icmp bin eq %2959, %c-4_i4 {sv.namehint = "_raiseDebugIntr_T"} : i4
    %2977 = comb.and bin %2976, %2960 {sv.namehint = "raiseDebugIntr"} : i1
    %2978 = comb.xor bin %csrio_exception_bits_isInterrupt, %true {sv.namehint = "_raiseException_T"} : i1
    %2979 = comb.and bin %csrio_exception_valid, %2978 {sv.namehint = "raiseException"} : i1
    %2980 = comb.and bin %csrio_exception_bits_uop_cf_exceptionVec_12, %2979 {sv.namehint = "_updateTval_WIRE_0"} : i1
    %2981 = comb.and bin %csrio_exception_bits_uop_cf_exceptionVec_13, %2979 {sv.namehint = "_updateTval_WIRE_1"} : i1
    %2982 = comb.and bin %csrio_exception_bits_uop_cf_exceptionVec_15, %2979 {sv.namehint = "_updateTval_WIRE_2"} : i1
    %2983 = comb.and bin %csrio_exception_bits_uop_cf_exceptionVec_6, %2979 {sv.namehint = "_updateTval_WIRE_7"} : i1
    %2984 = comb.and bin %csrio_exception_bits_uop_cf_exceptionVec_4, %2979 {sv.namehint = "_updateTval_WIRE_6"} : i1
    %2985 = comb.and bin %csrio_exception_bits_uop_cf_exceptionVec_1, %2979 {sv.namehint = "_updateTval_WIRE_3"} : i1
    %2986 = comb.and bin %csrio_exception_bits_uop_cf_exceptionVec_5, %2979 {sv.namehint = "_updateTval_WIRE_4"} : i1
    %2987 = comb.and bin %csrio_exception_bits_uop_cf_exceptionVec_7, %2979 {sv.namehint = "_updateTval_WIRE_5"} : i1
    %2988 = comb.and bin %csrio_exception_bits_uop_cf_exceptionVec_3, %2979 {sv.namehint = "hasbreakPoint"} : i1
    %2989 = comb.and bin %csrio_exception_bits_uop_ctrl_singleStep, %2979 {sv.namehint = "hasSingleStep"} : i1
    %2990 = comb.or bin %csrio_exception_bits_uop_cf_trigger_frontendHit_0, %csrio_exception_bits_uop_cf_trigger_frontendHit_1, %csrio_exception_bits_uop_cf_trigger_frontendHit_2, %csrio_exception_bits_uop_cf_trigger_frontendHit_3, %csrio_exception_bits_uop_cf_trigger_backendHit_0, %csrio_exception_bits_uop_cf_trigger_backendHit_1, %csrio_exception_bits_uop_cf_trigger_backendHit_2, %csrio_exception_bits_uop_cf_trigger_backendHit_3, %csrio_exception_bits_uop_cf_trigger_backendHit_4, %csrio_exception_bits_uop_cf_trigger_backendHit_5 {sv.namehint = "_hasTriggerHit_T_8"} : i1
    %2991 = comb.and bin %2990, %2979 {sv.namehint = "hasTriggerHit"} : i1
    %2992 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_5, %c-3_i3, %c0_i3 {sv.namehint = "_regularExceptionNO_T"} : i3
    %2993 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_7, %c-1_i3, %2992 {sv.namehint = "_regularExceptionNO_T_1"} : i3
    %2994 = comb.concat %false, %2993 : i1, i3
    %2995 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_13, %c-3_i4, %2994 {sv.namehint = "_regularExceptionNO_T_2"} : i4
    %2996 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_15, %c-1_i4, %2995 {sv.namehint = "_regularExceptionNO_T_3"} : i4
    %2997 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_4, %c4_i4, %2996 {sv.namehint = "_regularExceptionNO_T_4"} : i4
    %2998 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_6, %c6_i4, %2997 {sv.namehint = "_regularExceptionNO_T_5"} : i4
    %2999 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_8, %c-8_i4, %2998 {sv.namehint = "_regularExceptionNO_T_6"} : i4
    %3000 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_9, %c-7_i4, %2999 {sv.namehint = "_regularExceptionNO_T_7"} : i4
    %3001 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_11, %c-5_i4, %3000 {sv.namehint = "_regularExceptionNO_T_8"} : i4
    %3002 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_0, %c0_i4, %3001 {sv.namehint = "_regularExceptionNO_T_9"} : i4
    %3003 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_2, %c2_i4, %3002 {sv.namehint = "_regularExceptionNO_T_10"} : i4
    %3004 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_1, %c1_i4, %3003 {sv.namehint = "_regularExceptionNO_T_11"} : i4
    %3005 = comb.mux bin %csrio_exception_bits_uop_cf_exceptionVec_12, %c-4_i4, %3004 {sv.namehint = "_regularExceptionNO_T_12"} : i4
    %3006 = comb.or bin %2989, %2991, %csrio_exception_bits_uop_cf_exceptionVec_3 : i1
    %3007 = comb.mux bin %3006, %c3_i4, %3005 {sv.namehint = "exceptionNO"} : i4
    %3008 = comb.mux bin %2960, %2959, %3007 {sv.namehint = "_causeNO_T_1"} : i4
    %3009 = comb.concat %2960, %c0_i59, %3008 {sv.namehint = "causeNO"} : i1, i59, i4
    %3010 = comb.and bin %2991, %triggerAction {sv.namehint = "_raiseDebugExceptionIntr_T_3"} : i1
    %3011 = comb.or bin %2988, %2977, %2989, %3010 {sv.namehint = "_raiseDebugExceptionIntr_T_4"} : i1
    %3012 = comb.and bin %5, %3011 {sv.namehint = "raiseDebugExceptionIntr"} : i1
    %3013 = comb.and bin %debugMode, %csrio_exception_valid {sv.namehint = "ebreakEnterParkLoop"} : i1
    %3014 = comb.extract %csrio_memExceptionVAddr from 38 {sv.namehint = "memExceptionAddr_signBit"} : (i39) -> i1
    %3015 = comb.replicate %3014 {sv.namehint = "_memExceptionAddr_T_1"} : (i1) -> i25
    %3016 = comb.concat %3015, %csrio_memExceptionVAddr {sv.namehint = "memExceptionAddr"} : i25, i39
    %3017 = comb.concat %2983, %2984, %2987, %2986, %2985, %2982, %2981, %2980 {sv.namehint = "_updateTval_T"} : i1, i1, i1, i1, i1, i1, i1, i1
    %3018 = comb.icmp bin ne %3017, %c0_i8 {sv.namehint = "updateTval"} : i8
    %REG_25 = seq.firreg %3018 clock %clock : i1
    %REG_26 = seq.firreg %REG_25 clock %clock : i1
    %3019 = comb.or bin %2980, %2985 {sv.namehint = "_tval_T"} : i1
    %tval_REG = seq.firreg %3019 clock %clock : i1
    %tval_REG_1 = seq.firreg %tval_REG clock %clock : i1
    %3020 = comb.add %csrio_exception_bits_uop_cf_pc, %c2_i39 {sv.namehint = "_tval_T_2"} : i39
    %3021 = comb.extract %3020 from 38 {sv.namehint = "tval_signBit"} : (i39) -> i1
    %3022 = comb.replicate %3021 {sv.namehint = "_tval_T_4"} : (i1) -> i25
    %3023 = comb.concat %3022, %3020 {sv.namehint = "_tval_T_5"} : i25, i39
    %3024 = comb.mux bin %csrio_exception_bits_uop_cf_crossPageIPFFix, %3023, %2968 {sv.namehint = "_tval_T_6"} : i64
    %tval_REG_2 = seq.firreg %3024 clock %clock : i64
    %tval_REG_3 = seq.firreg %tval_REG_2 clock %clock : i64
    %3025 = comb.mux bin %tval_REG_1, %tval_REG_3, %3016 {sv.namehint = "tval"} : i64
    %REG_27 = seq.firreg %459 clock %clock : i1
    %3026 = comb.and bin %REG_26, %REG_27 : i1
    %3027 = comb.mux bin %3026, %3025, %2369 : i64
    %3028 = comb.xor %REG_26, %true : i1
    %3029 = comb.or %3028, %REG_27 : i1
    %3030 = comb.mux bin %3029, %1967, %3025 : i64
    %3031 = comb.and bin %2772, %debugMode {sv.namehint = "_debugTrapTarget_T_1"} : i1
    %3032 = comb.mux bin %2960, %mideleg, %medeleg {sv.namehint = "deleg"} : i64
    %3033 = comb.concat %c0_i60, %3008 : i60, i4
    %3034 = comb.shru bin %3032, %3033 {sv.namehint = "_delegS_T_1"} : i64
    %3035 = comb.extract %3034 from 0 {sv.namehint = "_delegS_T_2"} : (i64) -> i1
    %3036 = comb.and bin %3035, %2752 {sv.namehint = "delegS"} : i1
    %3037 = comb.xor bin %3018, %true {sv.namehint = "_clearTval_T"} : i1
    %3038 = comb.or bin %3037, %2960 {sv.namehint = "clearTval"} : i1
    %3039 = comb.and bin %io_in_valid, %2745, %2771, %2772 {sv.namehint = "isXRet"} : i1
    %isXRetFlag = seq.firreg %3042 clock %clock reset async %reset, %false : i1
    %delay.io_out = hw.instance "delay" @DelayN_147(clock: %clock: i1, io_in: %io_redirectIn_valid: i1) -> (io_out: i1)
    %3040 = comb.or %3039, %isXRetFlag : i1
    %3041 = comb.xor %delay.io_out, %true : i1
    %3042 = comb.and %3041, %3040 : i1
    %retTargetReg = seq.firreg %3043 clock %clock : i39
    %3043 = comb.mux bin %3039, %2830, %retTargetReg : i39
    %3044 = comb.extract %stvec from 0 : (i64) -> i39
    %3045 = comb.extract %mtvec from 0 : (i64) -> i39
    %3046 = comb.mux %3036, %3044, %3045 : i39
    %3047 = comb.extract %3046 from 2 {sv.namehint = "tvecBase"} : (i39) -> i37
    %3048 = comb.or bin %3012, %3013 {sv.namehint = "_csrio_trapTarget_T"} : i1
    %3049 = comb.extract %3046 from 0 {sv.namehint = "_csrio_trapTarget_T_1"} : (i39) -> i1
    %3050 = comb.and bin %3049, %2960 {sv.namehint = "_csrio_trapTarget_T_2"} : i1
    %3051 = comb.mux bin %3050, %3008, %c0_i4 {sv.namehint = "_csrio_trapTarget_T_4"} : i4
    %3052 = comb.concat %c0_i33, %3051 : i33, i4
    %3053 = comb.add %3047, %3052 {sv.namehint = "_csrio_trapTarget_T_6"} : i37
    %3054 = comb.concat %3053, %c0_i2 {sv.namehint = "_csrio_trapTarget_T_7"} : i37, i2
    %3055 = comb.concat %c58728576_i35, %3031, %c0_i3 : i35, i1, i3
    %3056 = comb.mux bin %3048, %3055, %3054 {sv.namehint = "_csrio_trapTarget_T_8"} : i39
    %3057 = comb.mux bin %isXRetFlag, %retTargetReg, %3056 {sv.namehint = "_csrio_trapTarget_T_9"} : i39
    %3058 = comb.or bin %isXRetFlag, %csrio_exception_valid {sv.namehint = "_csrio_trapTarget_T_10"} : i1
    %csrio_trapTarget_r = seq.firreg %3059 clock %clock : i39
    %3059 = comb.mux bin %3058, %3057, %csrio_trapTarget_r : i39
    %3060 = comb.extract %mstatus from 1 {sv.namehint = "mstatusOld_4_ie_s"} : (i64) -> i1
    %3061 = comb.extract %mstatus from 3 {sv.namehint = "mstatusOld_4_ie_m"} : (i64) -> i1
    %3062 = comb.extract %mstatus from 0 {sv.namehint = "mstatusNew_5_ie_u"} : (i64) -> i1
    %3063 = comb.extract %mstatus from 1 {sv.namehint = "_mstatusNew_WIRE_10_ie_s"} : (i64) -> i1
    %3064 = comb.extract %mstatus from 2 {sv.namehint = "mstatusNew_5_ie_h"} : (i64) -> i1
    %3065 = comb.extract %mstatus from 3 {sv.namehint = "_mstatusNew_WIRE_10_ie_m"} : (i64) -> i1
    %3066 = comb.extract %mstatus from 4 {sv.namehint = "mstatusNew_5_pie_u"} : (i64) -> i1
    %3067 = comb.extract %mstatus from 5 {sv.namehint = "_mstatusNew_WIRE_10_pie_s"} : (i64) -> i1
    %3068 = comb.extract %mstatus from 6 {sv.namehint = "mstatusNew_5_pie_h"} : (i64) -> i1
    %3069 = comb.extract %mstatus from 7 {sv.namehint = "_mstatusNew_WIRE_10_pie_m"} : (i64) -> i1
    %3070 = comb.extract %mstatus from 8 {sv.namehint = "_mstatusNew_WIRE_10_spp"} : (i64) -> i1
    %3071 = comb.extract %mstatus from 9 {sv.namehint = "mstatusNew_5_hpp"} : (i64) -> i2
    %3072 = comb.extract %mstatus from 11 {sv.namehint = "_mstatusNew_WIRE_10_mpp"} : (i64) -> i2
    %3073 = comb.extract %mstatus from 17 {sv.namehint = "_mstatusNew_WIRE_10_mprv"} : (i64) -> i1
    %3074 = comb.extract %dcsr from 0 {sv.namehint = "_dcsrNew_WIRE_2_prv"} : (i32) -> i2
    %3075 = comb.extract %dcsr from 6 {sv.namehint = "_dcsrNew_WIRE_2_cause"} : (i32) -> i3
    %3076 = comb.or bin %2988, %2989 {sv.namehint = "_T_1111"} : i1
    %3077 = comb.and bin %3076, %5 {sv.namehint = "_T_1113"} : i1
    %3078 = comb.or bin %2977, %3077 : i1
    %3079 = comb.and bin %3012, %3078 : i1
    %3080 = comb.or %3079, %debugMode {sv.namehint = "debugModeNew_1"} : i1
    %3081 = comb.and bin %csrio_exception_valid, %3079 : i1
    %3082 = comb.mux bin %3081, %2968, %1953 : i64
    %3083 = comb.mux bin %2988, %c1_i3, %c-4_i3 {sv.namehint = "_dcsrNew_cause_T"} : i3
    %3084 = comb.mux bin %2991, %c2_i3, %3083 {sv.namehint = "_dcsrNew_cause_T_1"} : i3
    %3085 = comb.mux bin %3077, %3084, %3075 : i3
    %3086 = comb.mux bin %2977, %c3_i3, %3085 : i3
    %3087 = comb.mux bin %3012, %3086, %3075 {sv.namehint = "dcsrNew_1_cause"} : i3
    %3088 = comb.mux bin %3079, %priviledgeMode, %3074 {sv.namehint = "dcsrNew_1_prv"} : i2
    %3089 = comb.mux bin %3078, %c-1_i2, %2825 : i2
    %3090 = comb.xor %3079, %true : i1
    %3091 = comb.and %3090, %3073 {sv.namehint = "mstatusNew_5_mprv"} : i1
    %3092 = comb.extract %dcsr from 2 : (i32) -> i4
    %3093 = comb.extract %dcsr from 9 : (i32) -> i23
    %3094 = comb.concat %3093, %3087, %3092, %3088 {sv.namehint = "_dcsr_T_4"} : i23, i3, i4, i2
    %3095 = comb.and bin %csrio_exception_valid, %3012 : i1
    %3096 = comb.mux bin %3095, %3094, %1498 : i32
    %3097 = comb.xor %3095, %true : i1
    %3098 = comb.and %3097, %2787 : i1
    %3099 = comb.or bin %3012, %debugMode : i1
    %3100 = comb.xor %3036, %true : i1
    %3101 = comb.xor %csrio_exception_valid, %true : i1
    %3102 = comb.or %3101, %3099, %3100 : i1
    %3103 = comb.mux bin %3102, %2604, %3009 : i64
    %3104 = comb.or bin %2980, %2985 {sv.namehint = "_sepc_T_4"} : i1
    %3105 = comb.mux bin %3104, %2967, %2974 : i25
    %3106 = comb.concat %3105, %csrio_exception_bits_uop_cf_pc {sv.namehint = "_sepc_T_5"} : i25, i39
    %3107 = comb.xor %3036, %true : i1
    %3108 = comb.xor %csrio_exception_valid, %true : i1
    %3109 = comb.or %3108, %3099, %3107 : i1
    %3110 = comb.mux bin %3109, %1394, %3106 : i64
    %3111 = comb.extract %priviledgeMode from 0 : (i2) -> i1
    %3112 = comb.xor %3036, %true : i1
    %3113 = comb.or %3099, %3112 : i1
    %3114 = comb.mux bin %3113, %3070, %3111 {sv.namehint = "mstatusNew_5_spp"} : i1
    %3115 = comb.xor %3036, %true : i1
    %3116 = comb.or %3099, %3115 : i1
    %3117 = comb.mux bin %3116, %3067, %3060 {sv.namehint = "mstatusNew_5_pie_s"} : i1
    %3118 = comb.xor %3036, %true : i1
    %3119 = comb.or %3099, %3118 : i1
    %3120 = comb.and %3119, %3063 {sv.namehint = "mstatusNew_5_ie_s"} : i1
    %3121 = comb.and bin %3036, %3038 : i1
    %3122 = comb.xor %3121, %true : i1
    %3123 = comb.xor %csrio_exception_valid, %true : i1
    %3124 = comb.or %3123, %3099, %3122 : i1
    %3125 = comb.mux bin %3124, %3030, %c0_i64 : i64
    %3126 = comb.or bin %3012, %debugMode, %3036 : i1
    %3127 = comb.xor %csrio_exception_valid, %true : i1
    %3128 = comb.or %3127, %3126 : i1
    %3129 = comb.mux bin %3128, %1396, %3009 : i64
    %3130 = comb.or bin %2980, %2985 {sv.namehint = "_mepc_T_4"} : i1
    %3131 = comb.mux bin %3130, %2967, %2974 : i25
    %3132 = comb.concat %3131, %csrio_exception_bits_uop_cf_pc {sv.namehint = "_mepc_T_5"} : i25, i39
    %3133 = comb.xor %csrio_exception_valid, %true : i1
    %3134 = comb.or %3133, %3126 : i1
    %3135 = comb.mux bin %3134, %2150, %3132 : i64
    %3136 = comb.mux bin %3126, %3072, %priviledgeMode {sv.namehint = "mstatusNew_5_mpp"} : i2
    %3137 = comb.mux bin %3126, %3069, %3061 {sv.namehint = "mstatusNew_5_pie_m"} : i1
    %3138 = comb.and %3126, %3065 {sv.namehint = "mstatusNew_5_ie_m"} : i1
    %3139 = comb.xor %3036, %true : i1
    %3140 = comb.concat %3139, %true : i1, i1
    %3141 = comb.mux bin %debugMode, %2825, %3140 : i2
    %3142 = comb.mux bin %3012, %3089, %3141 : i2
    %3143 = comb.mux bin %csrio_exception_valid, %3142, %2825 : i2
    %3144 = comb.xor %3038, %true : i1
    %3145 = comb.xor %csrio_exception_valid, %true : i1
    %3146 = comb.or %3145, %3126, %3144 : i1
    %3147 = comb.mux bin %3146, %3027, %c0_i64 : i64
    %3148 = comb.extract %mstatus from 13 {sv.namehint = "mstatus_lo_hi_hi_hi_5"} : (i64) -> i4
    %3149 = comb.extract %mstatus from 18 : (i64) -> i46
    %3150 = comb.concat %3149, %3091, %3148, %3136, %3071, %3114, %3137, %3068, %3117, %3066, %3138, %3064, %3120, %3062 {sv.namehint = "_mstatus_T_13"} : i46, i1, i4, i2, i2, i1, i1, i1, i1, i1, i1, i1, i1, i1
    %3151 = comb.mux bin %csrio_exception_valid, %3150, %2829 : i64
    %3152 = comb.mux bin %csrio_exception_valid, %3080, %2789 : i1
    %delayedUpdate0_delay.io_out_w_valid, %delayedUpdate0_delay.io_out_w_bits_addr, %delayedUpdate0_delay.io_out_w_bits_data = hw.instance "delayedUpdate0_delay" @DelayN_148(clock: %clock: i1, io_in_w_valid: %csrio_distributedUpdate_0_w_valid: i1, io_in_w_bits_addr: %csrio_distributedUpdate_0_w_bits_addr: i12, io_in_w_bits_data: %csrio_distributedUpdate_0_w_bits_data: i64) -> (io_out_w_valid: i1, io_out_w_bits_addr: i12, io_out_w_bits_data: i64)
    %delayedUpdate1_delay.io_out_w_valid, %delayedUpdate1_delay.io_out_w_bits_addr, %delayedUpdate1_delay.io_out_w_bits_data = hw.instance "delayedUpdate1_delay" @DelayN_149(clock: %clock: i1, io_in_w_valid: %csrio_distributedUpdate_1_w_valid: i1, io_in_w_bits_addr: %csrio_distributedUpdate_1_w_bits_addr: i12, io_in_w_bits_data: %csrio_distributedUpdate_1_w_bits_data: i64) -> (io_out_w_valid: i1, io_out_w_bits_addr: i12, io_out_w_bits_data: i64)
    %3153 = comb.or bin %delayedUpdate0_delay.io_out_w_valid, %delayedUpdate1_delay.io_out_w_valid {sv.namehint = "distributedUpdateValid"} : i1
    %3154 = comb.mux bin %delayedUpdate0_delay.io_out_w_valid, %delayedUpdate0_delay.io_out_w_bits_addr, %delayedUpdate1_delay.io_out_w_bits_addr {sv.namehint = "distributedUpdateAddr"} : i12
    %3155 = comb.mux bin %delayedUpdate0_delay.io_out_w_valid, %delayedUpdate0_delay.io_out_w_bits_data, %delayedUpdate1_delay.io_out_w_bits_data {sv.namehint = "distributedUpdateData"} : i64
    %3156 = comb.xor bin %reset, %true {sv.namehint = "_T_1118"} : i1
    %3157 = comb.and bin %3156, %delayedUpdate0_delay.io_out_w_valid, %delayedUpdate1_delay.io_out_w_valid : i1
    sv.ifdef  "SYNTHESIS" {
    } else {
      sv.always posedge %clock {
        sv.if %3157 {
          %ASSERT_VERBOSE_COND_ = sv.macro.ref< "ASSERT_VERBOSE_COND_"> : i1
          sv.if %ASSERT_VERBOSE_COND_ {
            sv.error "Assertion failed\0A    at CSR.scala:1188 assert(!(delayedUpdate0.w.valid && delayedUpdate1.w.valid))\0A"
          }
          %STOP_COND_ = sv.macro.ref< "STOP_COND_"> : i1
          sv.if %STOP_COND_ {
            sv.fatal 1
          }
        }
      }
    }
    %3158 = comb.icmp bin eq %3154, %c1477_i12 {sv.namehint = "_T_1120"} : i12
    %3159 = comb.and bin %3153, %3158 : i1
    %3160 = comb.mux bin %3159, %3155, %1990 : i64
    %3161 = comb.icmp bin eq %3154, %c1478_i12 {sv.namehint = "_T_1121"} : i12
    %3162 = comb.and bin %3153, %3161 : i1
    %3163 = comb.mux bin %3162, %3155, %1639 : i64
    %3164 = comb.icmp bin eq %3154, %c1480_i12 {sv.namehint = "_T_1122"} : i12
    %3165 = comb.and bin %3153, %3164 : i1
    %3166 = comb.mux bin %3165, %3155, %2360 : i64
    %3167 = comb.icmp bin eq %3154, %c1484_i12 {sv.namehint = "_T_1123"} : i12
    %3168 = comb.and bin %3153, %3167 : i1
    %3169 = comb.mux bin %3168, %3155, %2059 : i64
    %3170 = comb.icmp bin eq %3154, %c1497_i12 {sv.namehint = "_T_1124"} : i12
    %3171 = comb.and bin %3153, %3170 : i1
    %3172 = comb.mux bin %3171, %3155, %1072 : i64
    %3173 = comb.icmp bin eq %3154, %c1495_i12 {sv.namehint = "_T_1125"} : i12
    %3174 = comb.and bin %3153, %3173 : i1
    %3175 = comb.mux bin %3174, %3155, %2373 : i64
    %3176 = comb.icmp bin eq %3154, %c1494_i12 {sv.namehint = "_T_1126"} : i12
    %3177 = comb.and bin %3153, %3176 : i1
    %3178 = comb.mux bin %3177, %3155, %1375 : i64
    %3179 = comb.icmp bin eq %3154, %c1496_i12 {sv.namehint = "_T_1127"} : i12
    %3180 = comb.and bin %3153, %3179 : i1
    %3181 = comb.mux bin %3180, %3155, %1997 : i64
    %3182 = comb.icmp bin eq %3154, %c1485_i12 {sv.namehint = "_T_1128"} : i12
    %3183 = comb.and bin %3153, %3182 : i1
    %3184 = comb.mux bin %3183, %3155, %2079 : i64
    %3185 = comb.icmp bin eq %3154, %c1483_i12 {sv.namehint = "_T_1129"} : i12
    %3186 = comb.and bin %3153, %3185 : i1
    %3187 = comb.mux bin %3186, %3155, %1897 : i64
    %3188 = comb.icmp bin eq %3154, %c1491_i12 {sv.namehint = "_T_1130"} : i12
    %3189 = comb.and bin %3153, %3188 : i1
    %3190 = comb.mux bin %3189, %3155, %2122 : i64
    %3191 = comb.icmp bin eq %3154, %c1482_i12 {sv.namehint = "_T_1131"} : i12
    %3192 = comb.and bin %3153, %3191 : i1
    %3193 = comb.mux bin %3192, %3155, %1347 : i64
    %3194 = comb.icmp bin eq %3154, %c1490_i12 {sv.namehint = "_T_1132"} : i12
    %3195 = comb.and bin %3153, %3194 : i1
    %3196 = comb.mux bin %3195, %3155, %2613 : i64
    %3197 = comb.icmp bin eq %3154, %c1487_i12 {sv.namehint = "_T_1133"} : i12
    %3198 = comb.and bin %3153, %3197 : i1
    %3199 = comb.mux bin %3198, %3155, %1478 : i64
    %3200 = comb.icmp bin eq %3154, %c1488_i12 {sv.namehint = "_T_1134"} : i12
    %3201 = comb.and bin %3153, %3200 : i1
    %3202 = comb.mux bin %3201, %3155, %1921 : i64
    %3203 = comb.icmp bin eq %3154, %c1481_i12 {sv.namehint = "_T_1135"} : i12
    %3204 = comb.and bin %3153, %3203 : i1
    %3205 = comb.mux bin %3204, %3155, %2104 : i64
    %3206 = comb.icmp bin eq %3154, %c1493_i12 {sv.namehint = "_T_1136"} : i12
    %3207 = comb.and bin %3153, %3206 : i1
    %3208 = comb.mux bin %3207, %3155, %1635 : i64
    %3209 = comb.icmp bin eq %3154, %c1479_i12 {sv.namehint = "_T_1137"} : i12
    %3210 = comb.and bin %3153, %3209 : i1
    %3211 = comb.mux bin %3210, %3155, %1368 : i64
    %3212 = comb.icmp bin eq %3154, %c1492_i12 {sv.namehint = "_T_1138"} : i12
    %3213 = comb.and bin %3153, %3212 : i1
    %3214 = comb.mux bin %3213, %3155, %1949 : i64
    %3215 = comb.icmp bin eq %3154, %c1489_i12 {sv.namehint = "_T_1139"} : i12
    %3216 = comb.and bin %3153, %3215 : i1
    %3217 = comb.mux bin %3216, %3155, %1389 : i64
    %3218 = comb.icmp bin eq %3154, %c1486_i12 {sv.namehint = "_T_1140"} : i12
    %3219 = comb.and bin %3153, %3218 : i1
    %3220 = comb.mux bin %3219, %3155, %1070 : i64
    hw.instance "cache_error_decoder" @CSRCacheErrorDecoder(clock: %clock: i1, reset: %reset: i1, io_encoded_cache_error: %REG_6: i64) -> ()
    %REG_28 = seq.firreg %reset clock %clock : i1
    %3221 = comb.xor bin %reset, %true {sv.namehint = "_T_1143"} : i1
    %3222 = comb.and bin %REG_28, %3221 {sv.namehint = "_T_1144"} : i1
    %REG_29 = seq.firreg %3222 clock %clock : i1
    %3223 = comb.extract %mepc from 1 {sv.namehint = "_mepc_T_6"} : (i64) -> i63
    %3224 = comb.concat %3223, %false {sv.namehint = "_mepc_T_7"} : i63, i1
    %3225 = comb.mux bin %REG_29, %3224, %3135 : i64
    %3226 = comb.extract %sepc from 1 {sv.namehint = "_sepc_T_6"} : (i64) -> i63
    %3227 = comb.concat %3226, %false {sv.namehint = "_sepc_T_7"} : i63, i1
    %3228 = comb.mux bin %REG_29, %3227, %3110 : i64
    %3229 = comb.concat %c0_i28, %3008 : i28, i4
    %3230 = comb.mux %2960, %3229, %c0_i32 {sv.namehint = "difftest_interrupt"} : i32
    hw.instance "difftest_sink_module" @DummyDPICWrapper_11(clock: %clock: i1, io: %3231: i169) -> ()
    %3231 = comb.concat %difftest_sink_delayer.o_valid, %difftest_sink_delayer.o_interrupt, %difftest_sink_delayer.o_exception, %difftest_sink_delayer.o_exceptionPC, %c0_i40 {sv.namehint = "_difftest_sink_module_io_T"} : i1, i32, i32, i64, i40
    %difftest_sink_delayer.o_valid, %difftest_sink_delayer.o_interrupt, %difftest_sink_delayer.o_exception, %difftest_sink_delayer.o_exceptionPC = hw.instance "difftest_sink_delayer" @Delayer_1(clock: %clock: i1, reset: %reset: i1, i_valid: %csrio_exception_valid: i1, i_interrupt: %3230: i32, i_exception: %3233: i32, i_exceptionPC: %2975: i64) -> (o_valid: i1, o_interrupt: i32, o_exception: i32, o_exceptionPC: i64) {sv.namehint = "difftest_sink_exceptionPC"}
    %3232 = comb.concat %c0_i28, %3008 : i28, i4
    %3233 = comb.mux %2979, %3232, %c0_i32 {sv.namehint = "difftest_exception"} : i32
    hw.instance "difftest_sink_module_1" @DummyDPICWrapper_12(clock: %clock: i1, io: %3234: i1160) -> ()
    %3234 = comb.concat %c0_i62, %priviledgeMode, %mstatus, %570, %mepc, %sepc, %mtval, %stval, %mtvec, %stvec, %mcause, %scause, %satp, %mipReg, %mie, %mscratch, %sscratch, %mideleg, %medeleg, %c0_i8 {sv.namehint = "_difftest_sink_module_io_T_1"} : i62, i2, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i8
    hw.instance "difftest_sink_module_2" @DummyDPICWrapper_13(clock: %clock: i1, io: %3235: i265) -> ()
    %3235 = comb.concat %debugMode, %c0_i32, %dcsr, %dpc, %dscratch, %dscratch1, %c0_i8 {sv.namehint = "_difftest_sink_module_io_T_2"} : i1, i32, i32, i64, i64, i64, i8
    hw.output %io_in_valid, %1049, %2839, %2835, %2838, %2837, %2836, %io_in_bits_uop_cf_trigger_backendHit_0, %io_in_bits_uop_cf_trigger_backendHit_1, %io_in_bits_uop_cf_trigger_backendHit_2, %io_in_bits_uop_cf_trigger_backendHit_3, %io_in_bits_uop_cf_trigger_backendHit_4, %io_in_bits_uop_cf_trigger_backendHit_5, %io_in_bits_uop_cf_pd_isRVC, %io_in_bits_uop_cf_pd_brType, %io_in_bits_uop_cf_pd_isCall, %io_in_bits_uop_cf_pd_isRet, %io_in_bits_uop_ctrl_rfWen, %io_in_bits_uop_ctrl_fpWen, %2774, %io_in_bits_uop_ctrl_imm, %io_in_bits_uop_pdest, %io_in_bits_uop_robIdx_flag, %io_in_bits_uop_robIdx_value, %io_in_bits_uop_lqIdx_flag, %io_in_bits_uop_lqIdx_value, %io_in_bits_uop_sqIdx_flag, %io_in_bits_uop_sqIdx_value, %io_in_bits_uop_debugInfo_enqRsTime, %io_in_bits_uop_debugInfo_selectTime, %io_in_bits_uop_debugInfo_issueTime, %io_in_bits_uop_debugInfo_tlbFirstReqTime, %io_in_bits_uop_debugInfo_tlbRespTime, %433, %2654, %isXRetFlag, %csrio_trapTarget_r, %2936, %2939, %131, %130, %133, %134, %47, %46, %priviledgeMode, %2769, %444, %121, %122, %123, %116, %117, %118, %119, %120, %124, %125, %126, %127, %129, %128, %469, %401, %423, %6, %csrio_customCtrl_frontend_trigger_t_valid_REG, %12, %30, %29, %28, %27, %32, %csrio_customCtrl_mem_trigger_t_valid_REG, %24, %35, %34, %33, %32, %2661, %2668, %2675, %2682, %2689, %2696, %2703, %2710, %2717, %2724 : i1, i64, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i2, i1, i1, i1, i1, i1, i20, i6, i1, i5, i1, i4, i1, i4, i64, i64, i64, i64, i64, i1, i3, i1, i39, i1, i1, i4, i16, i44, i1, i1, i1, i2, i2, i1, i1, i1, i5, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1, i12, i64, i1, i1, i2, i2, i1, i1, i1, i64, i1, i3, i2, i1, i1, i64, i1, i1, i1, i1, i1, i1, i1, i1, i1, i1
  }
}
