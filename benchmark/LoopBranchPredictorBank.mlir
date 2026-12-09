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
  hw.module private @LoopBranchPredictorColumn(%clock: i1, %reset: i1, %io_f2_req_idx: i37, %io_f3_req_fire: i1, %io_f3_pred_in: i1, %io_update_mispredict: i1, %io_update_repair: i1, %io_update_idx: i37, %io_update_meta_s_cnt: i10) -> (io_f3_pred: i1, io_f3_meta_s_cnt: i10) {
    %true = hw.constant true
    %c-1_i3 = hw.constant -1 : i3
    %c1_i3 = hw.constant 1 : i3
    %c1_i10 = hw.constant 1 : i10
    %c0_i3 = hw.constant 0 : i3
    %c-1_i4 = hw.constant -1 : i4
    %c0_i4 = hw.constant 0 : i4
    %c1_i4 = hw.constant 1 : i4
    %c2_i4 = hw.constant 2 : i4
    %c3_i4 = hw.constant 3 : i4
    %c4_i4 = hw.constant 4 : i4
    %c5_i4 = hw.constant 5 : i4
    %c6_i4 = hw.constant 6 : i4
    %c7_i4 = hw.constant 7 : i4
    %c-8_i4 = hw.constant -8 : i4
    %c-7_i4 = hw.constant -7 : i4
    %c-6_i4 = hw.constant -6 : i4
    %c-5_i4 = hw.constant -5 : i4
    %c-4_i4 = hw.constant -4 : i4
    %c-3_i4 = hw.constant -3 : i4
    %c-2_i4 = hw.constant -2 : i4
    %c0_i10 = hw.constant 0 : i10
    %doing_reset = seq.firreg %3 clock %clock reset sync %reset, %true : i1
    %reset_idx = seq.firreg %1 clock %clock reset sync %reset, %c0_i4 : i4
    %0 = comb.concat %c0_i3, %doing_reset : i3, i1
    %1 = comb.add %reset_idx, %0 {sv.namehint = "_reset_idx_T_1"} : i4
    %2 = comb.icmp bin ne %reset_idx, %c-1_i4 : i4
    %3 = comb.and %2, %doing_reset : i1
    %entries_0_tag = seq.firreg %625 clock %clock : i10
    %entries_0_conf = seq.firreg %609 clock %clock : i3
    %entries_0_age = seq.firreg %593 clock %clock : i3
    %entries_0_p_cnt = seq.firreg %577 clock %clock : i10
    %entries_0_s_cnt = seq.firreg %531 clock %clock : i10
    %entries_1_tag = seq.firreg %626 clock %clock : i10
    %entries_1_conf = seq.firreg %610 clock %clock : i3
    %entries_1_age = seq.firreg %594 clock %clock : i3
    %entries_1_p_cnt = seq.firreg %578 clock %clock : i10
    %entries_1_s_cnt = seq.firreg %534 clock %clock : i10
    %entries_2_tag = seq.firreg %627 clock %clock : i10
    %entries_2_conf = seq.firreg %611 clock %clock : i3
    %entries_2_age = seq.firreg %595 clock %clock : i3
    %entries_2_p_cnt = seq.firreg %579 clock %clock : i10
    %entries_2_s_cnt = seq.firreg %537 clock %clock : i10
    %entries_3_tag = seq.firreg %628 clock %clock : i10
    %entries_3_conf = seq.firreg %612 clock %clock : i3
    %entries_3_age = seq.firreg %596 clock %clock : i3
    %entries_3_p_cnt = seq.firreg %580 clock %clock : i10
    %entries_3_s_cnt = seq.firreg %540 clock %clock : i10
    %entries_4_tag = seq.firreg %629 clock %clock : i10
    %entries_4_conf = seq.firreg %613 clock %clock : i3
    %entries_4_age = seq.firreg %597 clock %clock : i3
    %entries_4_p_cnt = seq.firreg %581 clock %clock : i10
    %entries_4_s_cnt = seq.firreg %543 clock %clock : i10
    %entries_5_tag = seq.firreg %630 clock %clock : i10
    %entries_5_conf = seq.firreg %614 clock %clock : i3
    %entries_5_age = seq.firreg %598 clock %clock : i3
    %entries_5_p_cnt = seq.firreg %582 clock %clock : i10
    %entries_5_s_cnt = seq.firreg %546 clock %clock : i10
    %entries_6_tag = seq.firreg %631 clock %clock : i10
    %entries_6_conf = seq.firreg %615 clock %clock : i3
    %entries_6_age = seq.firreg %599 clock %clock : i3
    %entries_6_p_cnt = seq.firreg %583 clock %clock : i10
    %entries_6_s_cnt = seq.firreg %549 clock %clock : i10
    %entries_7_tag = seq.firreg %632 clock %clock : i10
    %entries_7_conf = seq.firreg %616 clock %clock : i3
    %entries_7_age = seq.firreg %600 clock %clock : i3
    %entries_7_p_cnt = seq.firreg %584 clock %clock : i10
    %entries_7_s_cnt = seq.firreg %552 clock %clock : i10
    %entries_8_tag = seq.firreg %633 clock %clock : i10
    %entries_8_conf = seq.firreg %617 clock %clock : i3
    %entries_8_age = seq.firreg %601 clock %clock : i3
    %entries_8_p_cnt = seq.firreg %585 clock %clock : i10
    %entries_8_s_cnt = seq.firreg %555 clock %clock : i10
    %entries_9_tag = seq.firreg %634 clock %clock : i10
    %entries_9_conf = seq.firreg %618 clock %clock : i3
    %entries_9_age = seq.firreg %602 clock %clock : i3
    %entries_9_p_cnt = seq.firreg %586 clock %clock : i10
    %entries_9_s_cnt = seq.firreg %558 clock %clock : i10
    %entries_10_tag = seq.firreg %635 clock %clock : i10
    %entries_10_conf = seq.firreg %619 clock %clock : i3
    %entries_10_age = seq.firreg %603 clock %clock : i3
    %entries_10_p_cnt = seq.firreg %587 clock %clock : i10
    %entries_10_s_cnt = seq.firreg %561 clock %clock : i10
    %entries_11_tag = seq.firreg %636 clock %clock : i10
    %entries_11_conf = seq.firreg %620 clock %clock : i3
    %entries_11_age = seq.firreg %604 clock %clock : i3
    %entries_11_p_cnt = seq.firreg %588 clock %clock : i10
    %entries_11_s_cnt = seq.firreg %564 clock %clock : i10
    %entries_12_tag = seq.firreg %637 clock %clock : i10
    %entries_12_conf = seq.firreg %621 clock %clock : i3
    %entries_12_age = seq.firreg %605 clock %clock : i3
    %entries_12_p_cnt = seq.firreg %589 clock %clock : i10
    %entries_12_s_cnt = seq.firreg %567 clock %clock : i10
    %entries_13_tag = seq.firreg %638 clock %clock : i10
    %entries_13_conf = seq.firreg %622 clock %clock : i3
    %entries_13_age = seq.firreg %606 clock %clock : i3
    %entries_13_p_cnt = seq.firreg %590 clock %clock : i10
    %entries_13_s_cnt = seq.firreg %570 clock %clock : i10
    %entries_14_tag = seq.firreg %639 clock %clock : i10
    %entries_14_conf = seq.firreg %623 clock %clock : i3
    %entries_14_age = seq.firreg %607 clock %clock : i3
    %entries_14_p_cnt = seq.firreg %591 clock %clock : i10
    %entries_14_s_cnt = seq.firreg %573 clock %clock : i10
    %entries_15_tag = seq.firreg %640 clock %clock : i10
    %entries_15_conf = seq.firreg %624 clock %clock : i3
    %entries_15_age = seq.firreg %608 clock %clock : i3
    %entries_15_p_cnt = seq.firreg %592 clock %clock : i10
    %entries_15_s_cnt = seq.firreg %576 clock %clock : i10
    %4 = comb.extract %io_f2_req_idx from 0 {sv.namehint = "_f2_entry_T_1"} : (i37) -> i4
    %5 = hw.array_create %entries_15_tag, %entries_14_tag, %entries_13_tag, %entries_12_tag, %entries_11_tag, %entries_10_tag, %entries_9_tag, %entries_8_tag, %entries_7_tag, %entries_6_tag, %entries_5_tag, %entries_4_tag, %entries_3_tag, %entries_2_tag, %entries_1_tag, %entries_0_tag : i10
    %6 = hw.array_get %5[%4] {sv.namehint = "f2_entry_tag"} : !hw.array<16xi10>, i4
    %7 = hw.array_create %entries_15_conf, %entries_14_conf, %entries_13_conf, %entries_12_conf, %entries_11_conf, %entries_10_conf, %entries_9_conf, %entries_8_conf, %entries_7_conf, %entries_6_conf, %entries_5_conf, %entries_4_conf, %entries_3_conf, %entries_2_conf, %entries_1_conf, %entries_0_conf : i3
    %8 = hw.array_get %7[%4] {sv.namehint = "f2_entry_conf"} : !hw.array<16xi3>, i4
    %9 = hw.array_create %entries_15_age, %entries_14_age, %entries_13_age, %entries_12_age, %entries_11_age, %entries_10_age, %entries_9_age, %entries_8_age, %entries_7_age, %entries_6_age, %entries_5_age, %entries_4_age, %entries_3_age, %entries_2_age, %entries_1_age, %entries_0_age : i3
    %10 = hw.array_get %9[%4] {sv.namehint = "f2_entry_age"} : !hw.array<16xi3>, i4
    %11 = hw.array_create %entries_15_p_cnt, %entries_14_p_cnt, %entries_13_p_cnt, %entries_12_p_cnt, %entries_11_p_cnt, %entries_10_p_cnt, %entries_9_p_cnt, %entries_8_p_cnt, %entries_7_p_cnt, %entries_6_p_cnt, %entries_5_p_cnt, %entries_4_p_cnt, %entries_3_p_cnt, %entries_2_p_cnt, %entries_1_p_cnt, %entries_0_p_cnt : i10
    %12 = hw.array_get %11[%4] {sv.namehint = "f2_entry_p_cnt"} : !hw.array<16xi10>, i4
    %13 = hw.array_create %entries_15_s_cnt, %entries_14_s_cnt, %entries_13_s_cnt, %entries_12_s_cnt, %entries_11_s_cnt, %entries_10_s_cnt, %entries_9_s_cnt, %entries_8_s_cnt, %entries_7_s_cnt, %entries_6_s_cnt, %entries_5_s_cnt, %entries_4_s_cnt, %entries_3_s_cnt, %entries_2_s_cnt, %entries_1_s_cnt, %entries_0_s_cnt : i10
    %14 = hw.array_get %13[%4] : !hw.array<16xi10>, i4
    %15 = comb.icmp bin eq %io_update_idx, %io_f2_req_idx {sv.namehint = "_T_3"} : i37
    %16 = comb.and bin %io_update_repair, %15 {sv.namehint = "_T_2"} : i1
    %17 = comb.and bin %io_update_mispredict, %15 {sv.namehint = "_T_4"} : i1
    %18 = comb.mux bin %17, %c0_i10, %14 : i10
    %19 = comb.mux bin %16, %io_update_meta_s_cnt, %18 {sv.namehint = "f2_entry_s_cnt"} : i10
    %f3_entry_tag = seq.firreg %6 clock %clock : i10
    %f3_entry_conf = seq.firreg %8 clock %clock : i3
    %f3_entry_age = seq.firreg %10 clock %clock : i3
    %f3_entry_p_cnt = seq.firreg %12 clock %clock : i10
    %f3_entry_s_cnt = seq.firreg %19 clock %clock : i10
    %f3_scnt_REG = seq.firreg %io_f2_req_idx clock %clock : i37
    %20 = comb.icmp bin eq %io_update_idx, %f3_scnt_REG {sv.namehint = "_f3_scnt_T"} : i37
    %21 = comb.and bin %io_update_repair, %20 {sv.namehint = "_f3_scnt_T_1"} : i1
    %22 = comb.mux bin %21, %io_update_meta_s_cnt, %f3_entry_s_cnt {sv.namehint = "f3_scnt"} : i10
    %23 = comb.extract %io_f2_req_idx from 4 {sv.namehint = "_f3_tag_T"} : (i37) -> i10
    %f3_tag = seq.firreg %23 clock %clock : i10
    %24 = comb.icmp bin eq %f3_entry_tag, %f3_tag {sv.namehint = "_T_5"} : i10
    %25 = comb.icmp bin eq %22, %f3_entry_p_cnt {sv.namehint = "_T_6"} : i10
    %26 = comb.icmp bin eq %f3_entry_conf, %c-1_i3 {sv.namehint = "_T_7"} : i3
    %27 = comb.and bin %24, %25, %26 : i1
    %28 = comb.xor %27, %io_f3_pred_in : i1
    %f4_fire = seq.firreg %io_f3_req_fire clock %clock : i1
    %f4_entry_tag = seq.firreg %f3_entry_tag clock %clock : i10
    %f4_entry_conf = seq.firreg %f3_entry_conf clock %clock : i3
    %f4_entry_age = seq.firreg %f3_entry_age clock %clock : i3
    %f4_entry_p_cnt = seq.firreg %f3_entry_p_cnt clock %clock : i10
    %f4_tag = seq.firreg %f3_tag clock %clock : i10
    %f4_scnt = seq.firreg %22 clock %clock : i10
    %f4_idx_REG = seq.firreg %io_f2_req_idx clock %clock : i37
    %f4_idx = seq.firreg %f4_idx_REG clock %clock : i37
    %29 = comb.icmp bin eq %f4_entry_tag, %f4_tag {sv.namehint = "_T_9"} : i10
    %30 = comb.icmp bin eq %f4_scnt, %f4_entry_p_cnt {sv.namehint = "_T_10"} : i10
    %31 = comb.icmp bin eq %f4_entry_conf, %c-1_i3 {sv.namehint = "_T_11"} : i3
    %32 = comb.and bin %30, %31 {sv.namehint = "_T_12"} : i1
    %33 = comb.extract %f4_idx from 0 {sv.namehint = "_T_14"} : (i37) -> i4
    %34 = comb.icmp bin eq %33, %c0_i4 : i4
    %35 = comb.mux bin %34, %c-1_i3, %entries_0_age : i3
    %36 = comb.icmp bin eq %33, %c1_i4 : i4
    %37 = comb.mux bin %36, %c-1_i3, %entries_1_age : i3
    %38 = comb.icmp bin eq %33, %c2_i4 : i4
    %39 = comb.mux bin %38, %c-1_i3, %entries_2_age : i3
    %40 = comb.icmp bin eq %33, %c3_i4 : i4
    %41 = comb.mux bin %40, %c-1_i3, %entries_3_age : i3
    %42 = comb.icmp bin eq %33, %c4_i4 : i4
    %43 = comb.mux bin %42, %c-1_i3, %entries_4_age : i3
    %44 = comb.icmp bin eq %33, %c5_i4 : i4
    %45 = comb.mux bin %44, %c-1_i3, %entries_5_age : i3
    %46 = comb.icmp bin eq %33, %c6_i4 : i4
    %47 = comb.mux bin %46, %c-1_i3, %entries_6_age : i3
    %48 = comb.icmp bin eq %33, %c7_i4 : i4
    %49 = comb.mux bin %48, %c-1_i3, %entries_7_age : i3
    %50 = comb.icmp bin eq %33, %c-8_i4 : i4
    %51 = comb.mux bin %50, %c-1_i3, %entries_8_age : i3
    %52 = comb.icmp bin eq %33, %c-7_i4 : i4
    %53 = comb.mux bin %52, %c-1_i3, %entries_9_age : i3
    %54 = comb.icmp bin eq %33, %c-6_i4 : i4
    %55 = comb.mux bin %54, %c-1_i3, %entries_10_age : i3
    %56 = comb.icmp bin eq %33, %c-5_i4 : i4
    %57 = comb.mux bin %56, %c-1_i3, %entries_11_age : i3
    %58 = comb.icmp bin eq %33, %c-4_i4 : i4
    %59 = comb.mux bin %58, %c-1_i3, %entries_12_age : i3
    %60 = comb.icmp bin eq %33, %c-3_i4 : i4
    %61 = comb.mux bin %60, %c-1_i3, %entries_13_age : i3
    %62 = comb.icmp bin eq %33, %c-2_i4 : i4
    %63 = comb.mux bin %62, %c-1_i3, %entries_14_age : i3
    %64 = comb.icmp bin eq %33, %c-1_i4 : i4
    %65 = comb.mux bin %64, %c-1_i3, %entries_15_age : i3
    %66 = comb.extract %f4_idx from 0 {sv.namehint = "_T_16"} : (i37) -> i4
    %67 = comb.icmp bin eq %66, %c0_i4 : i4
    %68 = comb.mux bin %67, %c0_i10, %entries_0_s_cnt : i10
    %69 = comb.icmp bin eq %66, %c1_i4 : i4
    %70 = comb.mux bin %69, %c0_i10, %entries_1_s_cnt : i10
    %71 = comb.icmp bin eq %66, %c2_i4 : i4
    %72 = comb.mux bin %71, %c0_i10, %entries_2_s_cnt : i10
    %73 = comb.icmp bin eq %66, %c3_i4 : i4
    %74 = comb.mux bin %73, %c0_i10, %entries_3_s_cnt : i10
    %75 = comb.icmp bin eq %66, %c4_i4 : i4
    %76 = comb.mux bin %75, %c0_i10, %entries_4_s_cnt : i10
    %77 = comb.icmp bin eq %66, %c5_i4 : i4
    %78 = comb.mux bin %77, %c0_i10, %entries_5_s_cnt : i10
    %79 = comb.icmp bin eq %66, %c6_i4 : i4
    %80 = comb.mux bin %79, %c0_i10, %entries_6_s_cnt : i10
    %81 = comb.icmp bin eq %66, %c7_i4 : i4
    %82 = comb.mux bin %81, %c0_i10, %entries_7_s_cnt : i10
    %83 = comb.icmp bin eq %66, %c-8_i4 : i4
    %84 = comb.mux bin %83, %c0_i10, %entries_8_s_cnt : i10
    %85 = comb.icmp bin eq %66, %c-7_i4 : i4
    %86 = comb.mux bin %85, %c0_i10, %entries_9_s_cnt : i10
    %87 = comb.icmp bin eq %66, %c-6_i4 : i4
    %88 = comb.mux bin %87, %c0_i10, %entries_10_s_cnt : i10
    %89 = comb.icmp bin eq %66, %c-5_i4 : i4
    %90 = comb.mux bin %89, %c0_i10, %entries_11_s_cnt : i10
    %91 = comb.icmp bin eq %66, %c-4_i4 : i4
    %92 = comb.mux bin %91, %c0_i10, %entries_12_s_cnt : i10
    %93 = comb.icmp bin eq %66, %c-3_i4 : i4
    %94 = comb.mux bin %93, %c0_i10, %entries_13_s_cnt : i10
    %95 = comb.icmp bin eq %66, %c-2_i4 : i4
    %96 = comb.mux bin %95, %c0_i10, %entries_14_s_cnt : i10
    %97 = comb.icmp bin eq %66, %c-1_i4 : i4
    %98 = comb.mux bin %97, %c0_i10, %entries_15_s_cnt : i10
    %99 = comb.extract %f4_idx from 0 {sv.namehint = "_T_18"} : (i37) -> i4
    %100 = comb.add %f4_scnt, %c1_i10 {sv.namehint = "_entries_s_cnt_T_1"} : i10
    %101 = comb.icmp bin eq %99, %c0_i4 : i4
    %102 = comb.mux bin %101, %100, %entries_0_s_cnt : i10
    %103 = comb.mux bin %32, %68, %102 : i10
    %104 = comb.and bin %f4_fire, %29 : i1
    %105 = comb.mux bin %104, %103, %entries_0_s_cnt : i10
    %106 = comb.icmp bin eq %99, %c1_i4 : i4
    %107 = comb.mux bin %106, %100, %entries_1_s_cnt : i10
    %108 = comb.mux bin %32, %70, %107 : i10
    %109 = comb.mux bin %104, %108, %entries_1_s_cnt : i10
    %110 = comb.icmp bin eq %99, %c2_i4 : i4
    %111 = comb.mux bin %110, %100, %entries_2_s_cnt : i10
    %112 = comb.mux bin %32, %72, %111 : i10
    %113 = comb.mux bin %104, %112, %entries_2_s_cnt : i10
    %114 = comb.icmp bin eq %99, %c3_i4 : i4
    %115 = comb.mux bin %114, %100, %entries_3_s_cnt : i10
    %116 = comb.mux bin %32, %74, %115 : i10
    %117 = comb.mux bin %104, %116, %entries_3_s_cnt : i10
    %118 = comb.icmp bin eq %99, %c4_i4 : i4
    %119 = comb.mux bin %118, %100, %entries_4_s_cnt : i10
    %120 = comb.mux bin %32, %76, %119 : i10
    %121 = comb.mux bin %104, %120, %entries_4_s_cnt : i10
    %122 = comb.icmp bin eq %99, %c5_i4 : i4
    %123 = comb.mux bin %122, %100, %entries_5_s_cnt : i10
    %124 = comb.mux bin %32, %78, %123 : i10
    %125 = comb.mux bin %104, %124, %entries_5_s_cnt : i10
    %126 = comb.icmp bin eq %99, %c6_i4 : i4
    %127 = comb.mux bin %126, %100, %entries_6_s_cnt : i10
    %128 = comb.mux bin %32, %80, %127 : i10
    %129 = comb.mux bin %104, %128, %entries_6_s_cnt : i10
    %130 = comb.icmp bin eq %99, %c7_i4 : i4
    %131 = comb.mux bin %130, %100, %entries_7_s_cnt : i10
    %132 = comb.mux bin %32, %82, %131 : i10
    %133 = comb.mux bin %104, %132, %entries_7_s_cnt : i10
    %134 = comb.icmp bin eq %99, %c-8_i4 : i4
    %135 = comb.mux bin %134, %100, %entries_8_s_cnt : i10
    %136 = comb.mux bin %32, %84, %135 : i10
    %137 = comb.mux bin %104, %136, %entries_8_s_cnt : i10
    %138 = comb.icmp bin eq %99, %c-7_i4 : i4
    %139 = comb.mux bin %138, %100, %entries_9_s_cnt : i10
    %140 = comb.mux bin %32, %86, %139 : i10
    %141 = comb.mux bin %104, %140, %entries_9_s_cnt : i10
    %142 = comb.icmp bin eq %99, %c-6_i4 : i4
    %143 = comb.mux bin %142, %100, %entries_10_s_cnt : i10
    %144 = comb.mux bin %32, %88, %143 : i10
    %145 = comb.mux bin %104, %144, %entries_10_s_cnt : i10
    %146 = comb.icmp bin eq %99, %c-5_i4 : i4
    %147 = comb.mux bin %146, %100, %entries_11_s_cnt : i10
    %148 = comb.mux bin %32, %90, %147 : i10
    %149 = comb.mux bin %104, %148, %entries_11_s_cnt : i10
    %150 = comb.icmp bin eq %99, %c-4_i4 : i4
    %151 = comb.mux bin %150, %100, %entries_12_s_cnt : i10
    %152 = comb.mux bin %32, %92, %151 : i10
    %153 = comb.mux bin %104, %152, %entries_12_s_cnt : i10
    %154 = comb.icmp bin eq %99, %c-3_i4 : i4
    %155 = comb.mux bin %154, %100, %entries_13_s_cnt : i10
    %156 = comb.mux bin %32, %94, %155 : i10
    %157 = comb.mux bin %104, %156, %entries_13_s_cnt : i10
    %158 = comb.icmp bin eq %99, %c-2_i4 : i4
    %159 = comb.mux bin %158, %100, %entries_14_s_cnt : i10
    %160 = comb.mux bin %32, %96, %159 : i10
    %161 = comb.mux bin %104, %160, %entries_14_s_cnt : i10
    %162 = comb.icmp bin eq %99, %c-1_i4 : i4
    %163 = comb.mux bin %162, %100, %entries_15_s_cnt : i10
    %164 = comb.mux bin %32, %98, %163 : i10
    %165 = comb.mux bin %104, %164, %entries_15_s_cnt : i10
    %166 = comb.extract %f4_idx from 0 {sv.namehint = "_T_20"} : (i37) -> i4
    %167 = comb.icmp bin eq %f4_entry_age, %c-1_i3 {sv.namehint = "_entries_age_T"} : i3
    %168 = comb.add %f4_entry_age, %c1_i3 {sv.namehint = "_entries_age_T_2"} : i3
    %169 = comb.mux bin %167, %c-1_i3, %168 {sv.namehint = "_entries_age_T_3"} : i3
    %170 = comb.icmp bin eq %166, %c0_i4 : i4
    %171 = comb.mux bin %170, %169, %entries_0_age : i3
    %172 = comb.mux bin %32, %35, %171 : i3
    %173 = comb.mux bin %104, %172, %entries_0_age : i3
    %174 = comb.icmp bin eq %166, %c1_i4 : i4
    %175 = comb.mux bin %174, %169, %entries_1_age : i3
    %176 = comb.mux bin %32, %37, %175 : i3
    %177 = comb.mux bin %104, %176, %entries_1_age : i3
    %178 = comb.icmp bin eq %166, %c2_i4 : i4
    %179 = comb.mux bin %178, %169, %entries_2_age : i3
    %180 = comb.mux bin %32, %39, %179 : i3
    %181 = comb.mux bin %104, %180, %entries_2_age : i3
    %182 = comb.icmp bin eq %166, %c3_i4 : i4
    %183 = comb.mux bin %182, %169, %entries_3_age : i3
    %184 = comb.mux bin %32, %41, %183 : i3
    %185 = comb.mux bin %104, %184, %entries_3_age : i3
    %186 = comb.icmp bin eq %166, %c4_i4 : i4
    %187 = comb.mux bin %186, %169, %entries_4_age : i3
    %188 = comb.mux bin %32, %43, %187 : i3
    %189 = comb.mux bin %104, %188, %entries_4_age : i3
    %190 = comb.icmp bin eq %166, %c5_i4 : i4
    %191 = comb.mux bin %190, %169, %entries_5_age : i3
    %192 = comb.mux bin %32, %45, %191 : i3
    %193 = comb.mux bin %104, %192, %entries_5_age : i3
    %194 = comb.icmp bin eq %166, %c6_i4 : i4
    %195 = comb.mux bin %194, %169, %entries_6_age : i3
    %196 = comb.mux bin %32, %47, %195 : i3
    %197 = comb.mux bin %104, %196, %entries_6_age : i3
    %198 = comb.icmp bin eq %166, %c7_i4 : i4
    %199 = comb.mux bin %198, %169, %entries_7_age : i3
    %200 = comb.mux bin %32, %49, %199 : i3
    %201 = comb.mux bin %104, %200, %entries_7_age : i3
    %202 = comb.icmp bin eq %166, %c-8_i4 : i4
    %203 = comb.mux bin %202, %169, %entries_8_age : i3
    %204 = comb.mux bin %32, %51, %203 : i3
    %205 = comb.mux bin %104, %204, %entries_8_age : i3
    %206 = comb.icmp bin eq %166, %c-7_i4 : i4
    %207 = comb.mux bin %206, %169, %entries_9_age : i3
    %208 = comb.mux bin %32, %53, %207 : i3
    %209 = comb.mux bin %104, %208, %entries_9_age : i3
    %210 = comb.icmp bin eq %166, %c-6_i4 : i4
    %211 = comb.mux bin %210, %169, %entries_10_age : i3
    %212 = comb.mux bin %32, %55, %211 : i3
    %213 = comb.mux bin %104, %212, %entries_10_age : i3
    %214 = comb.icmp bin eq %166, %c-5_i4 : i4
    %215 = comb.mux bin %214, %169, %entries_11_age : i3
    %216 = comb.mux bin %32, %57, %215 : i3
    %217 = comb.mux bin %104, %216, %entries_11_age : i3
    %218 = comb.icmp bin eq %166, %c-4_i4 : i4
    %219 = comb.mux bin %218, %169, %entries_12_age : i3
    %220 = comb.mux bin %32, %59, %219 : i3
    %221 = comb.mux bin %104, %220, %entries_12_age : i3
    %222 = comb.icmp bin eq %166, %c-3_i4 : i4
    %223 = comb.mux bin %222, %169, %entries_13_age : i3
    %224 = comb.mux bin %32, %61, %223 : i3
    %225 = comb.mux bin %104, %224, %entries_13_age : i3
    %226 = comb.icmp bin eq %166, %c-2_i4 : i4
    %227 = comb.mux bin %226, %169, %entries_14_age : i3
    %228 = comb.mux bin %32, %63, %227 : i3
    %229 = comb.mux bin %104, %228, %entries_14_age : i3
    %230 = comb.icmp bin eq %166, %c-1_i4 : i4
    %231 = comb.mux bin %230, %169, %entries_15_age : i3
    %232 = comb.mux bin %32, %65, %231 : i3
    %233 = comb.mux bin %104, %232, %entries_15_age : i3
    %234 = comb.extract %io_update_idx from 0 {sv.namehint = "_entry_T_1"} : (i37) -> i4
    %235 = comb.extract %io_update_idx from 4 {sv.namehint = "tag"} : (i37) -> i10
    %236 = hw.array_get %5[%234] : !hw.array<16xi10>, i4
    %237 = hw.array_get %7[%234] : !hw.array<16xi3>, i4
    %238 = hw.array_get %9[%234] : !hw.array<16xi3>, i4
    %239 = hw.array_get %11[%234] : !hw.array<16xi10>, i4
    %240 = hw.array_get %13[%234] : !hw.array<16xi10>, i4
    %241 = comb.icmp bin eq %236, %235 {sv.namehint = "tag_match"} : i10
    %242 = comb.icmp bin eq %239, %io_update_meta_s_cnt {sv.namehint = "ctr_match"} : i10
    %243 = comb.xor bin %doing_reset, %true {sv.namehint = "_T_57"} : i1
    %244 = comb.and bin %io_update_mispredict, %243 {sv.namehint = "_T_22"} : i1
    %245 = comb.icmp bin eq %237, %c-1_i3 {sv.namehint = "_T_25"} : i3
    %246 = comb.and bin %245, %241 {sv.namehint = "_T_24"} : i1
    %247 = comb.xor bin %241, %true {sv.namehint = "_T_53"} : i1
    %248 = comb.and bin %245, %247 {sv.namehint = "_T_27"} : i1
    %249 = comb.icmp bin ne %237, %c0_i3 {sv.namehint = "_T_40"} : i3
    %250 = comb.and bin %249, %241, %242 {sv.namehint = "_T_30"} : i1
    %251 = comb.add %237, %c1_i3 {sv.namehint = "_wentry_conf_T_1"} : i3
    %252 = comb.xor bin %242, %true {sv.namehint = "_T_50"} : i1
    %253 = comb.and bin %249, %241, %252 {sv.namehint = "_T_34"} : i1
    %254 = comb.icmp bin eq %238, %c0_i3 {sv.namehint = "_T_38"} : i3
    %255 = comb.and bin %249, %247, %254 {sv.namehint = "_T_39"} : i1
    %256 = comb.icmp bin ne %238, %c0_i3 {sv.namehint = "_T_43"} : i3
    %257 = comb.and bin %249, %247, %256 {sv.namehint = "_T_44"} : i1
    %258 = comb.add %238, %c-1_i3 {sv.namehint = "_wentry_age_T_1"} : i3
    %259 = comb.icmp bin eq %237, %c0_i3 {sv.namehint = "_T_52"} : i3
    %260 = comb.and bin %259, %241, %242 {sv.namehint = "_T_47"} : i1
    %261 = comb.and bin %259, %241, %252 {sv.namehint = "_T_51"} : i1
    %262 = comb.and bin %259, %247 {sv.namehint = "_T_54"} : i1
    %263 = comb.xor %262, %true : i1
    %264 = comb.or %257, %260, %261, %263 : i1
    %265 = comb.xor %264, %true : i1
    %266 = comb.or %255, %265 : i1
    %267 = comb.xor %266, %true : i1
    %268 = comb.xor %244, %true : i1
    %269 = comb.or %268, %246, %248, %250, %253, %267 : i1
    %270 = comb.mux bin %269, %236, %235 {sv.namehint = "wentry_tag"} : i10
    %271 = comb.xor %262, %true : i1
    %272 = comb.or %261, %271 : i1
    %273 = comb.xor %272, %true : i1
    %274 = comb.or %260, %273 : i1
    %275 = comb.xor %274, %true : i1
    %276 = comb.or %257, %275 : i1
    %277 = comb.xor %276, %true : i1
    %278 = comb.or %255, %277 : i1
    %279 = comb.mux bin %278, %c1_i3, %237 : i3
    %280 = comb.mux bin %253, %c0_i3, %279 : i3
    %281 = comb.mux bin %250, %251, %280 : i3
    %282 = comb.mux bin %248, %237, %281 : i3
    %283 = comb.mux bin %246, %c0_i3, %282 : i3
    %284 = comb.mux bin %244, %283, %237 {sv.namehint = "wentry_conf"} : i3
    %285 = comb.or bin %261, %262 : i1
    %286 = comb.or bin %260, %285 : i1
    %287 = comb.mux bin %286, %c-1_i3, %238 : i3
    %288 = comb.mux bin %257, %258, %287 : i3
    %289 = comb.or bin %253, %255 : i1
    %290 = comb.or bin %250, %289 : i1
    %291 = comb.xor %244, %true : i1
    %292 = comb.or %291, %246, %248, %290 : i1
    %293 = comb.mux bin %292, %238, %288 {sv.namehint = "wentry_age"} : i3
    %294 = comb.xor %286, %true : i1
    %295 = comb.or %257, %294 : i1
    %296 = comb.xor %295, %true : i1
    %297 = comb.or %290, %296 : i1
    %298 = comb.xor %297, %true : i1
    %299 = comb.or %248, %298 : i1
    %300 = comb.xor %299, %true : i1
    %301 = comb.or %246, %300 : i1
    %302 = comb.mux bin %301, %c0_i10, %240 : i10
    %303 = comb.xor %285, %true : i1
    %304 = comb.or %257, %260, %303 : i1
    %305 = comb.xor %304, %true : i1
    %306 = comb.or %289, %305 : i1
    %307 = comb.xor %306, %true : i1
    %308 = comb.xor %244, %true : i1
    %309 = comb.or %308, %246, %248, %250, %307 : i1
    %310 = comb.mux bin %309, %239, %io_update_meta_s_cnt {sv.namehint = "wentry_p_cnt"} : i10
    %311 = comb.extract %io_update_idx from 0 {sv.namehint = "_T_56"} : (i37) -> i4
    %312 = comb.icmp bin eq %311, %c0_i4 : i4
    %313 = comb.icmp bin eq %311, %c1_i4 : i4
    %314 = comb.icmp bin eq %311, %c2_i4 : i4
    %315 = comb.icmp bin eq %311, %c3_i4 : i4
    %316 = comb.icmp bin eq %311, %c4_i4 : i4
    %317 = comb.icmp bin eq %311, %c5_i4 : i4
    %318 = comb.icmp bin eq %311, %c6_i4 : i4
    %319 = comb.icmp bin eq %311, %c7_i4 : i4
    %320 = comb.icmp bin eq %311, %c-8_i4 : i4
    %321 = comb.icmp bin eq %311, %c-7_i4 : i4
    %322 = comb.icmp bin eq %311, %c-6_i4 : i4
    %323 = comb.icmp bin eq %311, %c-5_i4 : i4
    %324 = comb.icmp bin eq %311, %c-4_i4 : i4
    %325 = comb.icmp bin eq %311, %c-3_i4 : i4
    %326 = comb.icmp bin eq %311, %c-2_i4 : i4
    %327 = comb.icmp bin eq %311, %c-1_i4 : i4
    %328 = comb.and bin %io_update_repair, %243 {sv.namehint = "_T_58"} : i1
    %329 = comb.icmp bin eq %io_update_idx, %f4_idx {sv.namehint = "_T_59"} : i37
    %330 = comb.and bin %f4_fire, %329 {sv.namehint = "_T_60"} : i1
    %331 = comb.xor bin %330, %true {sv.namehint = "_T_61"} : i1
    %332 = comb.and bin %241, %331 {sv.namehint = "_T_62"} : i1
    %333 = comb.and bin %328, %332 : i1
    %334 = comb.mux bin %333, %io_update_meta_s_cnt, %240 : i10
    %335 = comb.mux bin %244, %302, %334 {sv.namehint = "wentry_s_cnt"} : i10
    %336 = comb.extract %io_update_idx from 0 {sv.namehint = "_T_64"} : (i37) -> i4
    %337 = comb.icmp bin eq %336, %c0_i4 : i4
    %338 = comb.and bin %328, %332, %337 : i1
    %339 = comb.mux %244, %312, %338 : i1
    %340 = comb.mux bin %339, %335, %105 : i10
    %341 = comb.icmp bin eq %336, %c1_i4 : i4
    %342 = comb.and bin %328, %332, %341 : i1
    %343 = comb.mux %244, %313, %342 : i1
    %344 = comb.mux bin %343, %335, %109 : i10
    %345 = comb.icmp bin eq %336, %c2_i4 : i4
    %346 = comb.and bin %328, %332, %345 : i1
    %347 = comb.mux %244, %314, %346 : i1
    %348 = comb.mux bin %347, %335, %113 : i10
    %349 = comb.icmp bin eq %336, %c3_i4 : i4
    %350 = comb.and bin %328, %332, %349 : i1
    %351 = comb.mux %244, %315, %350 : i1
    %352 = comb.mux bin %351, %335, %117 : i10
    %353 = comb.icmp bin eq %336, %c4_i4 : i4
    %354 = comb.and bin %328, %332, %353 : i1
    %355 = comb.mux %244, %316, %354 : i1
    %356 = comb.mux bin %355, %335, %121 : i10
    %357 = comb.icmp bin eq %336, %c5_i4 : i4
    %358 = comb.and bin %328, %332, %357 : i1
    %359 = comb.mux %244, %317, %358 : i1
    %360 = comb.mux bin %359, %335, %125 : i10
    %361 = comb.icmp bin eq %336, %c6_i4 : i4
    %362 = comb.and bin %328, %332, %361 : i1
    %363 = comb.mux %244, %318, %362 : i1
    %364 = comb.mux bin %363, %335, %129 : i10
    %365 = comb.icmp bin eq %336, %c7_i4 : i4
    %366 = comb.and bin %328, %332, %365 : i1
    %367 = comb.mux %244, %319, %366 : i1
    %368 = comb.mux bin %367, %335, %133 : i10
    %369 = comb.icmp bin eq %336, %c-8_i4 : i4
    %370 = comb.and bin %328, %332, %369 : i1
    %371 = comb.mux %244, %320, %370 : i1
    %372 = comb.mux bin %371, %335, %137 : i10
    %373 = comb.icmp bin eq %336, %c-7_i4 : i4
    %374 = comb.and bin %328, %332, %373 : i1
    %375 = comb.mux %244, %321, %374 : i1
    %376 = comb.mux bin %375, %335, %141 : i10
    %377 = comb.icmp bin eq %336, %c-6_i4 : i4
    %378 = comb.and bin %328, %332, %377 : i1
    %379 = comb.mux %244, %322, %378 : i1
    %380 = comb.mux bin %379, %335, %145 : i10
    %381 = comb.icmp bin eq %336, %c-5_i4 : i4
    %382 = comb.and bin %328, %332, %381 : i1
    %383 = comb.mux %244, %323, %382 : i1
    %384 = comb.mux bin %383, %335, %149 : i10
    %385 = comb.icmp bin eq %336, %c-4_i4 : i4
    %386 = comb.and bin %328, %332, %385 : i1
    %387 = comb.mux %244, %324, %386 : i1
    %388 = comb.mux bin %387, %335, %153 : i10
    %389 = comb.icmp bin eq %336, %c-3_i4 : i4
    %390 = comb.and bin %328, %332, %389 : i1
    %391 = comb.mux %244, %325, %390 : i1
    %392 = comb.mux bin %391, %335, %157 : i10
    %393 = comb.icmp bin eq %336, %c-2_i4 : i4
    %394 = comb.and bin %328, %332, %393 : i1
    %395 = comb.mux %244, %326, %394 : i1
    %396 = comb.mux bin %395, %335, %161 : i10
    %397 = comb.icmp bin eq %336, %c-1_i4 : i4
    %398 = comb.and bin %328, %332, %397 : i1
    %399 = comb.mux %244, %327, %398 : i1
    %400 = comb.mux bin %399, %335, %165 : i10
    %401 = comb.mux %244, %312, %338 : i1
    %402 = comb.mux bin %401, %310, %entries_0_p_cnt : i10
    %403 = comb.mux %244, %313, %342 : i1
    %404 = comb.mux bin %403, %310, %entries_1_p_cnt : i10
    %405 = comb.mux %244, %314, %346 : i1
    %406 = comb.mux bin %405, %310, %entries_2_p_cnt : i10
    %407 = comb.mux %244, %315, %350 : i1
    %408 = comb.mux bin %407, %310, %entries_3_p_cnt : i10
    %409 = comb.mux %244, %316, %354 : i1
    %410 = comb.mux bin %409, %310, %entries_4_p_cnt : i10
    %411 = comb.mux %244, %317, %358 : i1
    %412 = comb.mux bin %411, %310, %entries_5_p_cnt : i10
    %413 = comb.mux %244, %318, %362 : i1
    %414 = comb.mux bin %413, %310, %entries_6_p_cnt : i10
    %415 = comb.mux %244, %319, %366 : i1
    %416 = comb.mux bin %415, %310, %entries_7_p_cnt : i10
    %417 = comb.mux %244, %320, %370 : i1
    %418 = comb.mux bin %417, %310, %entries_8_p_cnt : i10
    %419 = comb.mux %244, %321, %374 : i1
    %420 = comb.mux bin %419, %310, %entries_9_p_cnt : i10
    %421 = comb.mux %244, %322, %378 : i1
    %422 = comb.mux bin %421, %310, %entries_10_p_cnt : i10
    %423 = comb.mux %244, %323, %382 : i1
    %424 = comb.mux bin %423, %310, %entries_11_p_cnt : i10
    %425 = comb.mux %244, %324, %386 : i1
    %426 = comb.mux bin %425, %310, %entries_12_p_cnt : i10
    %427 = comb.mux %244, %325, %390 : i1
    %428 = comb.mux bin %427, %310, %entries_13_p_cnt : i10
    %429 = comb.mux %244, %326, %394 : i1
    %430 = comb.mux bin %429, %310, %entries_14_p_cnt : i10
    %431 = comb.mux %244, %327, %398 : i1
    %432 = comb.mux bin %431, %310, %entries_15_p_cnt : i10
    %433 = comb.mux %244, %312, %338 : i1
    %434 = comb.mux bin %433, %293, %173 : i3
    %435 = comb.mux %244, %313, %342 : i1
    %436 = comb.mux bin %435, %293, %177 : i3
    %437 = comb.mux %244, %314, %346 : i1
    %438 = comb.mux bin %437, %293, %181 : i3
    %439 = comb.mux %244, %315, %350 : i1
    %440 = comb.mux bin %439, %293, %185 : i3
    %441 = comb.mux %244, %316, %354 : i1
    %442 = comb.mux bin %441, %293, %189 : i3
    %443 = comb.mux %244, %317, %358 : i1
    %444 = comb.mux bin %443, %293, %193 : i3
    %445 = comb.mux %244, %318, %362 : i1
    %446 = comb.mux bin %445, %293, %197 : i3
    %447 = comb.mux %244, %319, %366 : i1
    %448 = comb.mux bin %447, %293, %201 : i3
    %449 = comb.mux %244, %320, %370 : i1
    %450 = comb.mux bin %449, %293, %205 : i3
    %451 = comb.mux %244, %321, %374 : i1
    %452 = comb.mux bin %451, %293, %209 : i3
    %453 = comb.mux %244, %322, %378 : i1
    %454 = comb.mux bin %453, %293, %213 : i3
    %455 = comb.mux %244, %323, %382 : i1
    %456 = comb.mux bin %455, %293, %217 : i3
    %457 = comb.mux %244, %324, %386 : i1
    %458 = comb.mux bin %457, %293, %221 : i3
    %459 = comb.mux %244, %325, %390 : i1
    %460 = comb.mux bin %459, %293, %225 : i3
    %461 = comb.mux %244, %326, %394 : i1
    %462 = comb.mux bin %461, %293, %229 : i3
    %463 = comb.mux %244, %327, %398 : i1
    %464 = comb.mux bin %463, %293, %233 : i3
    %465 = comb.mux %244, %312, %338 : i1
    %466 = comb.mux bin %465, %284, %entries_0_conf : i3
    %467 = comb.mux %244, %313, %342 : i1
    %468 = comb.mux bin %467, %284, %entries_1_conf : i3
    %469 = comb.mux %244, %314, %346 : i1
    %470 = comb.mux bin %469, %284, %entries_2_conf : i3
    %471 = comb.mux %244, %315, %350 : i1
    %472 = comb.mux bin %471, %284, %entries_3_conf : i3
    %473 = comb.mux %244, %316, %354 : i1
    %474 = comb.mux bin %473, %284, %entries_4_conf : i3
    %475 = comb.mux %244, %317, %358 : i1
    %476 = comb.mux bin %475, %284, %entries_5_conf : i3
    %477 = comb.mux %244, %318, %362 : i1
    %478 = comb.mux bin %477, %284, %entries_6_conf : i3
    %479 = comb.mux %244, %319, %366 : i1
    %480 = comb.mux bin %479, %284, %entries_7_conf : i3
    %481 = comb.mux %244, %320, %370 : i1
    %482 = comb.mux bin %481, %284, %entries_8_conf : i3
    %483 = comb.mux %244, %321, %374 : i1
    %484 = comb.mux bin %483, %284, %entries_9_conf : i3
    %485 = comb.mux %244, %322, %378 : i1
    %486 = comb.mux bin %485, %284, %entries_10_conf : i3
    %487 = comb.mux %244, %323, %382 : i1
    %488 = comb.mux bin %487, %284, %entries_11_conf : i3
    %489 = comb.mux %244, %324, %386 : i1
    %490 = comb.mux bin %489, %284, %entries_12_conf : i3
    %491 = comb.mux %244, %325, %390 : i1
    %492 = comb.mux bin %491, %284, %entries_13_conf : i3
    %493 = comb.mux %244, %326, %394 : i1
    %494 = comb.mux bin %493, %284, %entries_14_conf : i3
    %495 = comb.mux %244, %327, %398 : i1
    %496 = comb.mux bin %495, %284, %entries_15_conf : i3
    %497 = comb.mux %244, %312, %338 : i1
    %498 = comb.mux bin %497, %270, %entries_0_tag : i10
    %499 = comb.mux %244, %313, %342 : i1
    %500 = comb.mux bin %499, %270, %entries_1_tag : i10
    %501 = comb.mux %244, %314, %346 : i1
    %502 = comb.mux bin %501, %270, %entries_2_tag : i10
    %503 = comb.mux %244, %315, %350 : i1
    %504 = comb.mux bin %503, %270, %entries_3_tag : i10
    %505 = comb.mux %244, %316, %354 : i1
    %506 = comb.mux bin %505, %270, %entries_4_tag : i10
    %507 = comb.mux %244, %317, %358 : i1
    %508 = comb.mux bin %507, %270, %entries_5_tag : i10
    %509 = comb.mux %244, %318, %362 : i1
    %510 = comb.mux bin %509, %270, %entries_6_tag : i10
    %511 = comb.mux %244, %319, %366 : i1
    %512 = comb.mux bin %511, %270, %entries_7_tag : i10
    %513 = comb.mux %244, %320, %370 : i1
    %514 = comb.mux bin %513, %270, %entries_8_tag : i10
    %515 = comb.mux %244, %321, %374 : i1
    %516 = comb.mux bin %515, %270, %entries_9_tag : i10
    %517 = comb.mux %244, %322, %378 : i1
    %518 = comb.mux bin %517, %270, %entries_10_tag : i10
    %519 = comb.mux %244, %323, %382 : i1
    %520 = comb.mux bin %519, %270, %entries_11_tag : i10
    %521 = comb.mux %244, %324, %386 : i1
    %522 = comb.mux bin %521, %270, %entries_12_tag : i10
    %523 = comb.mux %244, %325, %390 : i1
    %524 = comb.mux bin %523, %270, %entries_13_tag : i10
    %525 = comb.mux %244, %326, %394 : i1
    %526 = comb.mux bin %525, %270, %entries_14_tag : i10
    %527 = comb.mux %244, %327, %398 : i1
    %528 = comb.mux bin %527, %270, %entries_15_tag : i10
    %529 = comb.icmp bin eq %reset_idx, %c0_i4 : i4
    %530 = comb.and bin %doing_reset, %529 : i1
    %531 = comb.mux bin %530, %c0_i10, %340 : i10
    %532 = comb.icmp bin eq %reset_idx, %c1_i4 : i4
    %533 = comb.and bin %doing_reset, %532 : i1
    %534 = comb.mux bin %533, %c0_i10, %344 : i10
    %535 = comb.icmp bin eq %reset_idx, %c2_i4 : i4
    %536 = comb.and bin %doing_reset, %535 : i1
    %537 = comb.mux bin %536, %c0_i10, %348 : i10
    %538 = comb.icmp bin eq %reset_idx, %c3_i4 : i4
    %539 = comb.and bin %doing_reset, %538 : i1
    %540 = comb.mux bin %539, %c0_i10, %352 : i10
    %541 = comb.icmp bin eq %reset_idx, %c4_i4 : i4
    %542 = comb.and bin %doing_reset, %541 : i1
    %543 = comb.mux bin %542, %c0_i10, %356 : i10
    %544 = comb.icmp bin eq %reset_idx, %c5_i4 : i4
    %545 = comb.and bin %doing_reset, %544 : i1
    %546 = comb.mux bin %545, %c0_i10, %360 : i10
    %547 = comb.icmp bin eq %reset_idx, %c6_i4 : i4
    %548 = comb.and bin %doing_reset, %547 : i1
    %549 = comb.mux bin %548, %c0_i10, %364 : i10
    %550 = comb.icmp bin eq %reset_idx, %c7_i4 : i4
    %551 = comb.and bin %doing_reset, %550 : i1
    %552 = comb.mux bin %551, %c0_i10, %368 : i10
    %553 = comb.icmp bin eq %reset_idx, %c-8_i4 : i4
    %554 = comb.and bin %doing_reset, %553 : i1
    %555 = comb.mux bin %554, %c0_i10, %372 : i10
    %556 = comb.icmp bin eq %reset_idx, %c-7_i4 : i4
    %557 = comb.and bin %doing_reset, %556 : i1
    %558 = comb.mux bin %557, %c0_i10, %376 : i10
    %559 = comb.icmp bin eq %reset_idx, %c-6_i4 : i4
    %560 = comb.and bin %doing_reset, %559 : i1
    %561 = comb.mux bin %560, %c0_i10, %380 : i10
    %562 = comb.icmp bin eq %reset_idx, %c-5_i4 : i4
    %563 = comb.and bin %doing_reset, %562 : i1
    %564 = comb.mux bin %563, %c0_i10, %384 : i10
    %565 = comb.icmp bin eq %reset_idx, %c-4_i4 : i4
    %566 = comb.and bin %doing_reset, %565 : i1
    %567 = comb.mux bin %566, %c0_i10, %388 : i10
    %568 = comb.icmp bin eq %reset_idx, %c-3_i4 : i4
    %569 = comb.and bin %doing_reset, %568 : i1
    %570 = comb.mux bin %569, %c0_i10, %392 : i10
    %571 = comb.icmp bin eq %reset_idx, %c-2_i4 : i4
    %572 = comb.and bin %doing_reset, %571 : i1
    %573 = comb.mux bin %572, %c0_i10, %396 : i10
    %574 = comb.icmp bin eq %reset_idx, %c-1_i4 : i4
    %575 = comb.and bin %doing_reset, %574 : i1
    %576 = comb.mux bin %575, %c0_i10, %400 : i10
    %577 = comb.mux bin %530, %c0_i10, %402 : i10
    %578 = comb.mux bin %533, %c0_i10, %404 : i10
    %579 = comb.mux bin %536, %c0_i10, %406 : i10
    %580 = comb.mux bin %539, %c0_i10, %408 : i10
    %581 = comb.mux bin %542, %c0_i10, %410 : i10
    %582 = comb.mux bin %545, %c0_i10, %412 : i10
    %583 = comb.mux bin %548, %c0_i10, %414 : i10
    %584 = comb.mux bin %551, %c0_i10, %416 : i10
    %585 = comb.mux bin %554, %c0_i10, %418 : i10
    %586 = comb.mux bin %557, %c0_i10, %420 : i10
    %587 = comb.mux bin %560, %c0_i10, %422 : i10
    %588 = comb.mux bin %563, %c0_i10, %424 : i10
    %589 = comb.mux bin %566, %c0_i10, %426 : i10
    %590 = comb.mux bin %569, %c0_i10, %428 : i10
    %591 = comb.mux bin %572, %c0_i10, %430 : i10
    %592 = comb.mux bin %575, %c0_i10, %432 : i10
    %593 = comb.mux bin %530, %c0_i3, %434 : i3
    %594 = comb.mux bin %533, %c0_i3, %436 : i3
    %595 = comb.mux bin %536, %c0_i3, %438 : i3
    %596 = comb.mux bin %539, %c0_i3, %440 : i3
    %597 = comb.mux bin %542, %c0_i3, %442 : i3
    %598 = comb.mux bin %545, %c0_i3, %444 : i3
    %599 = comb.mux bin %548, %c0_i3, %446 : i3
    %600 = comb.mux bin %551, %c0_i3, %448 : i3
    %601 = comb.mux bin %554, %c0_i3, %450 : i3
    %602 = comb.mux bin %557, %c0_i3, %452 : i3
    %603 = comb.mux bin %560, %c0_i3, %454 : i3
    %604 = comb.mux bin %563, %c0_i3, %456 : i3
    %605 = comb.mux bin %566, %c0_i3, %458 : i3
    %606 = comb.mux bin %569, %c0_i3, %460 : i3
    %607 = comb.mux bin %572, %c0_i3, %462 : i3
    %608 = comb.mux bin %575, %c0_i3, %464 : i3
    %609 = comb.mux bin %530, %c0_i3, %466 : i3
    %610 = comb.mux bin %533, %c0_i3, %468 : i3
    %611 = comb.mux bin %536, %c0_i3, %470 : i3
    %612 = comb.mux bin %539, %c0_i3, %472 : i3
    %613 = comb.mux bin %542, %c0_i3, %474 : i3
    %614 = comb.mux bin %545, %c0_i3, %476 : i3
    %615 = comb.mux bin %548, %c0_i3, %478 : i3
    %616 = comb.mux bin %551, %c0_i3, %480 : i3
    %617 = comb.mux bin %554, %c0_i3, %482 : i3
    %618 = comb.mux bin %557, %c0_i3, %484 : i3
    %619 = comb.mux bin %560, %c0_i3, %486 : i3
    %620 = comb.mux bin %563, %c0_i3, %488 : i3
    %621 = comb.mux bin %566, %c0_i3, %490 : i3
    %622 = comb.mux bin %569, %c0_i3, %492 : i3
    %623 = comb.mux bin %572, %c0_i3, %494 : i3
    %624 = comb.mux bin %575, %c0_i3, %496 : i3
    %625 = comb.mux bin %530, %c0_i10, %498 : i10
    %626 = comb.mux bin %533, %c0_i10, %500 : i10
    %627 = comb.mux bin %536, %c0_i10, %502 : i10
    %628 = comb.mux bin %539, %c0_i10, %504 : i10
    %629 = comb.mux bin %542, %c0_i10, %506 : i10
    %630 = comb.mux bin %545, %c0_i10, %508 : i10
    %631 = comb.mux bin %548, %c0_i10, %510 : i10
    %632 = comb.mux bin %551, %c0_i10, %512 : i10
    %633 = comb.mux bin %554, %c0_i10, %514 : i10
    %634 = comb.mux bin %557, %c0_i10, %516 : i10
    %635 = comb.mux bin %560, %c0_i10, %518 : i10
    %636 = comb.mux bin %563, %c0_i10, %520 : i10
    %637 = comb.mux bin %566, %c0_i10, %522 : i10
    %638 = comb.mux bin %569, %c0_i10, %524 : i10
    %639 = comb.mux bin %572, %c0_i10, %526 : i10
    %640 = comb.mux bin %575, %c0_i10, %528 : i10
    hw.output %28, %22 : i1, i10
  }
  hw.module private @LoopBranchPredictorColumn_1(%clock: i1, %reset: i1, %io_f2_req_idx: i37, %io_f3_req_fire: i1, %io_f3_pred_in: i1, %io_update_mispredict: i1, %io_update_repair: i1, %io_update_idx: i37, %io_update_meta_s_cnt: i10) -> (io_f3_pred: i1, io_f3_meta_s_cnt: i10) {
    %true = hw.constant true
    %c-1_i3 = hw.constant -1 : i3
    %c1_i3 = hw.constant 1 : i3
    %c1_i10 = hw.constant 1 : i10
    %c0_i3 = hw.constant 0 : i3
    %c-1_i4 = hw.constant -1 : i4
    %c0_i4 = hw.constant 0 : i4
    %c1_i4 = hw.constant 1 : i4
    %c2_i4 = hw.constant 2 : i4
    %c3_i4 = hw.constant 3 : i4
    %c4_i4 = hw.constant 4 : i4
    %c5_i4 = hw.constant 5 : i4
    %c6_i4 = hw.constant 6 : i4
    %c7_i4 = hw.constant 7 : i4
    %c-8_i4 = hw.constant -8 : i4
    %c-7_i4 = hw.constant -7 : i4
    %c-6_i4 = hw.constant -6 : i4
    %c-5_i4 = hw.constant -5 : i4
    %c-4_i4 = hw.constant -4 : i4
    %c-3_i4 = hw.constant -3 : i4
    %c-2_i4 = hw.constant -2 : i4
    %c0_i10 = hw.constant 0 : i10
    %doing_reset = seq.firreg %3 clock %clock reset sync %reset, %true : i1
    %reset_idx = seq.firreg %1 clock %clock reset sync %reset, %c0_i4 : i4
    %0 = comb.concat %c0_i3, %doing_reset : i3, i1
    %1 = comb.add %reset_idx, %0 {sv.namehint = "_reset_idx_T_1"} : i4
    %2 = comb.icmp bin ne %reset_idx, %c-1_i4 : i4
    %3 = comb.and %2, %doing_reset : i1
    %entries_0_tag = seq.firreg %625 clock %clock : i10
    %entries_0_conf = seq.firreg %609 clock %clock : i3
    %entries_0_age = seq.firreg %593 clock %clock : i3
    %entries_0_p_cnt = seq.firreg %577 clock %clock : i10
    %entries_0_s_cnt = seq.firreg %531 clock %clock : i10
    %entries_1_tag = seq.firreg %626 clock %clock : i10
    %entries_1_conf = seq.firreg %610 clock %clock : i3
    %entries_1_age = seq.firreg %594 clock %clock : i3
    %entries_1_p_cnt = seq.firreg %578 clock %clock : i10
    %entries_1_s_cnt = seq.firreg %534 clock %clock : i10
    %entries_2_tag = seq.firreg %627 clock %clock : i10
    %entries_2_conf = seq.firreg %611 clock %clock : i3
    %entries_2_age = seq.firreg %595 clock %clock : i3
    %entries_2_p_cnt = seq.firreg %579 clock %clock : i10
    %entries_2_s_cnt = seq.firreg %537 clock %clock : i10
    %entries_3_tag = seq.firreg %628 clock %clock : i10
    %entries_3_conf = seq.firreg %612 clock %clock : i3
    %entries_3_age = seq.firreg %596 clock %clock : i3
    %entries_3_p_cnt = seq.firreg %580 clock %clock : i10
    %entries_3_s_cnt = seq.firreg %540 clock %clock : i10
    %entries_4_tag = seq.firreg %629 clock %clock : i10
    %entries_4_conf = seq.firreg %613 clock %clock : i3
    %entries_4_age = seq.firreg %597 clock %clock : i3
    %entries_4_p_cnt = seq.firreg %581 clock %clock : i10
    %entries_4_s_cnt = seq.firreg %543 clock %clock : i10
    %entries_5_tag = seq.firreg %630 clock %clock : i10
    %entries_5_conf = seq.firreg %614 clock %clock : i3
    %entries_5_age = seq.firreg %598 clock %clock : i3
    %entries_5_p_cnt = seq.firreg %582 clock %clock : i10
    %entries_5_s_cnt = seq.firreg %546 clock %clock : i10
    %entries_6_tag = seq.firreg %631 clock %clock : i10
    %entries_6_conf = seq.firreg %615 clock %clock : i3
    %entries_6_age = seq.firreg %599 clock %clock : i3
    %entries_6_p_cnt = seq.firreg %583 clock %clock : i10
    %entries_6_s_cnt = seq.firreg %549 clock %clock : i10
    %entries_7_tag = seq.firreg %632 clock %clock : i10
    %entries_7_conf = seq.firreg %616 clock %clock : i3
    %entries_7_age = seq.firreg %600 clock %clock : i3
    %entries_7_p_cnt = seq.firreg %584 clock %clock : i10
    %entries_7_s_cnt = seq.firreg %552 clock %clock : i10
    %entries_8_tag = seq.firreg %633 clock %clock : i10
    %entries_8_conf = seq.firreg %617 clock %clock : i3
    %entries_8_age = seq.firreg %601 clock %clock : i3
    %entries_8_p_cnt = seq.firreg %585 clock %clock : i10
    %entries_8_s_cnt = seq.firreg %555 clock %clock : i10
    %entries_9_tag = seq.firreg %634 clock %clock : i10
    %entries_9_conf = seq.firreg %618 clock %clock : i3
    %entries_9_age = seq.firreg %602 clock %clock : i3
    %entries_9_p_cnt = seq.firreg %586 clock %clock : i10
    %entries_9_s_cnt = seq.firreg %558 clock %clock : i10
    %entries_10_tag = seq.firreg %635 clock %clock : i10
    %entries_10_conf = seq.firreg %619 clock %clock : i3
    %entries_10_age = seq.firreg %603 clock %clock : i3
    %entries_10_p_cnt = seq.firreg %587 clock %clock : i10
    %entries_10_s_cnt = seq.firreg %561 clock %clock : i10
    %entries_11_tag = seq.firreg %636 clock %clock : i10
    %entries_11_conf = seq.firreg %620 clock %clock : i3
    %entries_11_age = seq.firreg %604 clock %clock : i3
    %entries_11_p_cnt = seq.firreg %588 clock %clock : i10
    %entries_11_s_cnt = seq.firreg %564 clock %clock : i10
    %entries_12_tag = seq.firreg %637 clock %clock : i10
    %entries_12_conf = seq.firreg %621 clock %clock : i3
    %entries_12_age = seq.firreg %605 clock %clock : i3
    %entries_12_p_cnt = seq.firreg %589 clock %clock : i10
    %entries_12_s_cnt = seq.firreg %567 clock %clock : i10
    %entries_13_tag = seq.firreg %638 clock %clock : i10
    %entries_13_conf = seq.firreg %622 clock %clock : i3
    %entries_13_age = seq.firreg %606 clock %clock : i3
    %entries_13_p_cnt = seq.firreg %590 clock %clock : i10
    %entries_13_s_cnt = seq.firreg %570 clock %clock : i10
    %entries_14_tag = seq.firreg %639 clock %clock : i10
    %entries_14_conf = seq.firreg %623 clock %clock : i3
    %entries_14_age = seq.firreg %607 clock %clock : i3
    %entries_14_p_cnt = seq.firreg %591 clock %clock : i10
    %entries_14_s_cnt = seq.firreg %573 clock %clock : i10
    %entries_15_tag = seq.firreg %640 clock %clock : i10
    %entries_15_conf = seq.firreg %624 clock %clock : i3
    %entries_15_age = seq.firreg %608 clock %clock : i3
    %entries_15_p_cnt = seq.firreg %592 clock %clock : i10
    %entries_15_s_cnt = seq.firreg %576 clock %clock : i10
    %4 = comb.extract %io_f2_req_idx from 0 {sv.namehint = "_f2_entry_T_1"} : (i37) -> i4
    %5 = hw.array_create %entries_15_tag, %entries_14_tag, %entries_13_tag, %entries_12_tag, %entries_11_tag, %entries_10_tag, %entries_9_tag, %entries_8_tag, %entries_7_tag, %entries_6_tag, %entries_5_tag, %entries_4_tag, %entries_3_tag, %entries_2_tag, %entries_1_tag, %entries_0_tag : i10
    %6 = hw.array_get %5[%4] {sv.namehint = "f2_entry_tag"} : !hw.array<16xi10>, i4
    %7 = hw.array_create %entries_15_conf, %entries_14_conf, %entries_13_conf, %entries_12_conf, %entries_11_conf, %entries_10_conf, %entries_9_conf, %entries_8_conf, %entries_7_conf, %entries_6_conf, %entries_5_conf, %entries_4_conf, %entries_3_conf, %entries_2_conf, %entries_1_conf, %entries_0_conf : i3
    %8 = hw.array_get %7[%4] {sv.namehint = "f2_entry_conf"} : !hw.array<16xi3>, i4
    %9 = hw.array_create %entries_15_age, %entries_14_age, %entries_13_age, %entries_12_age, %entries_11_age, %entries_10_age, %entries_9_age, %entries_8_age, %entries_7_age, %entries_6_age, %entries_5_age, %entries_4_age, %entries_3_age, %entries_2_age, %entries_1_age, %entries_0_age : i3
    %10 = hw.array_get %9[%4] {sv.namehint = "f2_entry_age"} : !hw.array<16xi3>, i4
    %11 = hw.array_create %entries_15_p_cnt, %entries_14_p_cnt, %entries_13_p_cnt, %entries_12_p_cnt, %entries_11_p_cnt, %entries_10_p_cnt, %entries_9_p_cnt, %entries_8_p_cnt, %entries_7_p_cnt, %entries_6_p_cnt, %entries_5_p_cnt, %entries_4_p_cnt, %entries_3_p_cnt, %entries_2_p_cnt, %entries_1_p_cnt, %entries_0_p_cnt : i10
    %12 = hw.array_get %11[%4] {sv.namehint = "f2_entry_p_cnt"} : !hw.array<16xi10>, i4
    %13 = hw.array_create %entries_15_s_cnt, %entries_14_s_cnt, %entries_13_s_cnt, %entries_12_s_cnt, %entries_11_s_cnt, %entries_10_s_cnt, %entries_9_s_cnt, %entries_8_s_cnt, %entries_7_s_cnt, %entries_6_s_cnt, %entries_5_s_cnt, %entries_4_s_cnt, %entries_3_s_cnt, %entries_2_s_cnt, %entries_1_s_cnt, %entries_0_s_cnt : i10
    %14 = hw.array_get %13[%4] : !hw.array<16xi10>, i4
    %15 = comb.icmp bin eq %io_update_idx, %io_f2_req_idx {sv.namehint = "_T_3"} : i37
    %16 = comb.and bin %io_update_repair, %15 {sv.namehint = "_T_2"} : i1
    %17 = comb.and bin %io_update_mispredict, %15 {sv.namehint = "_T_4"} : i1
    %18 = comb.mux bin %17, %c0_i10, %14 : i10
    %19 = comb.mux bin %16, %io_update_meta_s_cnt, %18 {sv.namehint = "f2_entry_s_cnt"} : i10
    %f3_entry_tag = seq.firreg %6 clock %clock : i10
    %f3_entry_conf = seq.firreg %8 clock %clock : i3
    %f3_entry_age = seq.firreg %10 clock %clock : i3
    %f3_entry_p_cnt = seq.firreg %12 clock %clock : i10
    %f3_entry_s_cnt = seq.firreg %19 clock %clock : i10
    %f3_scnt_REG = seq.firreg %io_f2_req_idx clock %clock : i37
    %20 = comb.icmp bin eq %io_update_idx, %f3_scnt_REG {sv.namehint = "_f3_scnt_T"} : i37
    %21 = comb.and bin %io_update_repair, %20 {sv.namehint = "_f3_scnt_T_1"} : i1
    %22 = comb.mux bin %21, %io_update_meta_s_cnt, %f3_entry_s_cnt {sv.namehint = "f3_scnt"} : i10
    %23 = comb.extract %io_f2_req_idx from 4 {sv.namehint = "_f3_tag_T"} : (i37) -> i10
    %f3_tag = seq.firreg %23 clock %clock : i10
    %24 = comb.icmp bin eq %f3_entry_tag, %f3_tag {sv.namehint = "_T_5"} : i10
    %25 = comb.icmp bin eq %22, %f3_entry_p_cnt {sv.namehint = "_T_6"} : i10
    %26 = comb.icmp bin eq %f3_entry_conf, %c-1_i3 {sv.namehint = "_T_7"} : i3
    %27 = comb.and bin %24, %25, %26 : i1
    %28 = comb.xor %27, %io_f3_pred_in : i1
    %f4_fire = seq.firreg %io_f3_req_fire clock %clock : i1
    %f4_entry_tag = seq.firreg %f3_entry_tag clock %clock : i10
    %f4_entry_conf = seq.firreg %f3_entry_conf clock %clock : i3
    %f4_entry_age = seq.firreg %f3_entry_age clock %clock : i3
    %f4_entry_p_cnt = seq.firreg %f3_entry_p_cnt clock %clock : i10
    %f4_tag = seq.firreg %f3_tag clock %clock : i10
    %f4_scnt = seq.firreg %22 clock %clock : i10
    %f4_idx_REG = seq.firreg %io_f2_req_idx clock %clock : i37
    %f4_idx = seq.firreg %f4_idx_REG clock %clock : i37
    %29 = comb.icmp bin eq %f4_entry_tag, %f4_tag {sv.namehint = "_T_9"} : i10
    %30 = comb.icmp bin eq %f4_scnt, %f4_entry_p_cnt {sv.namehint = "_T_10"} : i10
    %31 = comb.icmp bin eq %f4_entry_conf, %c-1_i3 {sv.namehint = "_T_11"} : i3
    %32 = comb.and bin %30, %31 {sv.namehint = "_T_12"} : i1
    %33 = comb.extract %f4_idx from 0 {sv.namehint = "_T_14"} : (i37) -> i4
    %34 = comb.icmp bin eq %33, %c0_i4 : i4
    %35 = comb.mux bin %34, %c-1_i3, %entries_0_age : i3
    %36 = comb.icmp bin eq %33, %c1_i4 : i4
    %37 = comb.mux bin %36, %c-1_i3, %entries_1_age : i3
    %38 = comb.icmp bin eq %33, %c2_i4 : i4
    %39 = comb.mux bin %38, %c-1_i3, %entries_2_age : i3
    %40 = comb.icmp bin eq %33, %c3_i4 : i4
    %41 = comb.mux bin %40, %c-1_i3, %entries_3_age : i3
    %42 = comb.icmp bin eq %33, %c4_i4 : i4
    %43 = comb.mux bin %42, %c-1_i3, %entries_4_age : i3
    %44 = comb.icmp bin eq %33, %c5_i4 : i4
    %45 = comb.mux bin %44, %c-1_i3, %entries_5_age : i3
    %46 = comb.icmp bin eq %33, %c6_i4 : i4
    %47 = comb.mux bin %46, %c-1_i3, %entries_6_age : i3
    %48 = comb.icmp bin eq %33, %c7_i4 : i4
    %49 = comb.mux bin %48, %c-1_i3, %entries_7_age : i3
    %50 = comb.icmp bin eq %33, %c-8_i4 : i4
    %51 = comb.mux bin %50, %c-1_i3, %entries_8_age : i3
    %52 = comb.icmp bin eq %33, %c-7_i4 : i4
    %53 = comb.mux bin %52, %c-1_i3, %entries_9_age : i3
    %54 = comb.icmp bin eq %33, %c-6_i4 : i4
    %55 = comb.mux bin %54, %c-1_i3, %entries_10_age : i3
    %56 = comb.icmp bin eq %33, %c-5_i4 : i4
    %57 = comb.mux bin %56, %c-1_i3, %entries_11_age : i3
    %58 = comb.icmp bin eq %33, %c-4_i4 : i4
    %59 = comb.mux bin %58, %c-1_i3, %entries_12_age : i3
    %60 = comb.icmp bin eq %33, %c-3_i4 : i4
    %61 = comb.mux bin %60, %c-1_i3, %entries_13_age : i3
    %62 = comb.icmp bin eq %33, %c-2_i4 : i4
    %63 = comb.mux bin %62, %c-1_i3, %entries_14_age : i3
    %64 = comb.icmp bin eq %33, %c-1_i4 : i4
    %65 = comb.mux bin %64, %c-1_i3, %entries_15_age : i3
    %66 = comb.extract %f4_idx from 0 {sv.namehint = "_T_16"} : (i37) -> i4
    %67 = comb.icmp bin eq %66, %c0_i4 : i4
    %68 = comb.mux bin %67, %c0_i10, %entries_0_s_cnt : i10
    %69 = comb.icmp bin eq %66, %c1_i4 : i4
    %70 = comb.mux bin %69, %c0_i10, %entries_1_s_cnt : i10
    %71 = comb.icmp bin eq %66, %c2_i4 : i4
    %72 = comb.mux bin %71, %c0_i10, %entries_2_s_cnt : i10
    %73 = comb.icmp bin eq %66, %c3_i4 : i4
    %74 = comb.mux bin %73, %c0_i10, %entries_3_s_cnt : i10
    %75 = comb.icmp bin eq %66, %c4_i4 : i4
    %76 = comb.mux bin %75, %c0_i10, %entries_4_s_cnt : i10
    %77 = comb.icmp bin eq %66, %c5_i4 : i4
    %78 = comb.mux bin %77, %c0_i10, %entries_5_s_cnt : i10
    %79 = comb.icmp bin eq %66, %c6_i4 : i4
    %80 = comb.mux bin %79, %c0_i10, %entries_6_s_cnt : i10
    %81 = comb.icmp bin eq %66, %c7_i4 : i4
    %82 = comb.mux bin %81, %c0_i10, %entries_7_s_cnt : i10
    %83 = comb.icmp bin eq %66, %c-8_i4 : i4
    %84 = comb.mux bin %83, %c0_i10, %entries_8_s_cnt : i10
    %85 = comb.icmp bin eq %66, %c-7_i4 : i4
    %86 = comb.mux bin %85, %c0_i10, %entries_9_s_cnt : i10
    %87 = comb.icmp bin eq %66, %c-6_i4 : i4
    %88 = comb.mux bin %87, %c0_i10, %entries_10_s_cnt : i10
    %89 = comb.icmp bin eq %66, %c-5_i4 : i4
    %90 = comb.mux bin %89, %c0_i10, %entries_11_s_cnt : i10
    %91 = comb.icmp bin eq %66, %c-4_i4 : i4
    %92 = comb.mux bin %91, %c0_i10, %entries_12_s_cnt : i10
    %93 = comb.icmp bin eq %66, %c-3_i4 : i4
    %94 = comb.mux bin %93, %c0_i10, %entries_13_s_cnt : i10
    %95 = comb.icmp bin eq %66, %c-2_i4 : i4
    %96 = comb.mux bin %95, %c0_i10, %entries_14_s_cnt : i10
    %97 = comb.icmp bin eq %66, %c-1_i4 : i4
    %98 = comb.mux bin %97, %c0_i10, %entries_15_s_cnt : i10
    %99 = comb.extract %f4_idx from 0 {sv.namehint = "_T_18"} : (i37) -> i4
    %100 = comb.add %f4_scnt, %c1_i10 {sv.namehint = "_entries_s_cnt_T_1"} : i10
    %101 = comb.icmp bin eq %99, %c0_i4 : i4
    %102 = comb.mux bin %101, %100, %entries_0_s_cnt : i10
    %103 = comb.mux bin %32, %68, %102 : i10
    %104 = comb.and bin %f4_fire, %29 : i1
    %105 = comb.mux bin %104, %103, %entries_0_s_cnt : i10
    %106 = comb.icmp bin eq %99, %c1_i4 : i4
    %107 = comb.mux bin %106, %100, %entries_1_s_cnt : i10
    %108 = comb.mux bin %32, %70, %107 : i10
    %109 = comb.mux bin %104, %108, %entries_1_s_cnt : i10
    %110 = comb.icmp bin eq %99, %c2_i4 : i4
    %111 = comb.mux bin %110, %100, %entries_2_s_cnt : i10
    %112 = comb.mux bin %32, %72, %111 : i10
    %113 = comb.mux bin %104, %112, %entries_2_s_cnt : i10
    %114 = comb.icmp bin eq %99, %c3_i4 : i4
    %115 = comb.mux bin %114, %100, %entries_3_s_cnt : i10
    %116 = comb.mux bin %32, %74, %115 : i10
    %117 = comb.mux bin %104, %116, %entries_3_s_cnt : i10
    %118 = comb.icmp bin eq %99, %c4_i4 : i4
    %119 = comb.mux bin %118, %100, %entries_4_s_cnt : i10
    %120 = comb.mux bin %32, %76, %119 : i10
    %121 = comb.mux bin %104, %120, %entries_4_s_cnt : i10
    %122 = comb.icmp bin eq %99, %c5_i4 : i4
    %123 = comb.mux bin %122, %100, %entries_5_s_cnt : i10
    %124 = comb.mux bin %32, %78, %123 : i10
    %125 = comb.mux bin %104, %124, %entries_5_s_cnt : i10
    %126 = comb.icmp bin eq %99, %c6_i4 : i4
    %127 = comb.mux bin %126, %100, %entries_6_s_cnt : i10
    %128 = comb.mux bin %32, %80, %127 : i10
    %129 = comb.mux bin %104, %128, %entries_6_s_cnt : i10
    %130 = comb.icmp bin eq %99, %c7_i4 : i4
    %131 = comb.mux bin %130, %100, %entries_7_s_cnt : i10
    %132 = comb.mux bin %32, %82, %131 : i10
    %133 = comb.mux bin %104, %132, %entries_7_s_cnt : i10
    %134 = comb.icmp bin eq %99, %c-8_i4 : i4
    %135 = comb.mux bin %134, %100, %entries_8_s_cnt : i10
    %136 = comb.mux bin %32, %84, %135 : i10
    %137 = comb.mux bin %104, %136, %entries_8_s_cnt : i10
    %138 = comb.icmp bin eq %99, %c-7_i4 : i4
    %139 = comb.mux bin %138, %100, %entries_9_s_cnt : i10
    %140 = comb.mux bin %32, %86, %139 : i10
    %141 = comb.mux bin %104, %140, %entries_9_s_cnt : i10
    %142 = comb.icmp bin eq %99, %c-6_i4 : i4
    %143 = comb.mux bin %142, %100, %entries_10_s_cnt : i10
    %144 = comb.mux bin %32, %88, %143 : i10
    %145 = comb.mux bin %104, %144, %entries_10_s_cnt : i10
    %146 = comb.icmp bin eq %99, %c-5_i4 : i4
    %147 = comb.mux bin %146, %100, %entries_11_s_cnt : i10
    %148 = comb.mux bin %32, %90, %147 : i10
    %149 = comb.mux bin %104, %148, %entries_11_s_cnt : i10
    %150 = comb.icmp bin eq %99, %c-4_i4 : i4
    %151 = comb.mux bin %150, %100, %entries_12_s_cnt : i10
    %152 = comb.mux bin %32, %92, %151 : i10
    %153 = comb.mux bin %104, %152, %entries_12_s_cnt : i10
    %154 = comb.icmp bin eq %99, %c-3_i4 : i4
    %155 = comb.mux bin %154, %100, %entries_13_s_cnt : i10
    %156 = comb.mux bin %32, %94, %155 : i10
    %157 = comb.mux bin %104, %156, %entries_13_s_cnt : i10
    %158 = comb.icmp bin eq %99, %c-2_i4 : i4
    %159 = comb.mux bin %158, %100, %entries_14_s_cnt : i10
    %160 = comb.mux bin %32, %96, %159 : i10
    %161 = comb.mux bin %104, %160, %entries_14_s_cnt : i10
    %162 = comb.icmp bin eq %99, %c-1_i4 : i4
    %163 = comb.mux bin %162, %100, %entries_15_s_cnt : i10
    %164 = comb.mux bin %32, %98, %163 : i10
    %165 = comb.mux bin %104, %164, %entries_15_s_cnt : i10
    %166 = comb.extract %f4_idx from 0 {sv.namehint = "_T_20"} : (i37) -> i4
    %167 = comb.icmp bin eq %f4_entry_age, %c-1_i3 {sv.namehint = "_entries_age_T"} : i3
    %168 = comb.add %f4_entry_age, %c1_i3 {sv.namehint = "_entries_age_T_2"} : i3
    %169 = comb.mux bin %167, %c-1_i3, %168 {sv.namehint = "_entries_age_T_3"} : i3
    %170 = comb.icmp bin eq %166, %c0_i4 : i4
    %171 = comb.mux bin %170, %169, %entries_0_age : i3
    %172 = comb.mux bin %32, %35, %171 : i3
    %173 = comb.mux bin %104, %172, %entries_0_age : i3
    %174 = comb.icmp bin eq %166, %c1_i4 : i4
    %175 = comb.mux bin %174, %169, %entries_1_age : i3
    %176 = comb.mux bin %32, %37, %175 : i3
    %177 = comb.mux bin %104, %176, %entries_1_age : i3
    %178 = comb.icmp bin eq %166, %c2_i4 : i4
    %179 = comb.mux bin %178, %169, %entries_2_age : i3
    %180 = comb.mux bin %32, %39, %179 : i3
    %181 = comb.mux bin %104, %180, %entries_2_age : i3
    %182 = comb.icmp bin eq %166, %c3_i4 : i4
    %183 = comb.mux bin %182, %169, %entries_3_age : i3
    %184 = comb.mux bin %32, %41, %183 : i3
    %185 = comb.mux bin %104, %184, %entries_3_age : i3
    %186 = comb.icmp bin eq %166, %c4_i4 : i4
    %187 = comb.mux bin %186, %169, %entries_4_age : i3
    %188 = comb.mux bin %32, %43, %187 : i3
    %189 = comb.mux bin %104, %188, %entries_4_age : i3
    %190 = comb.icmp bin eq %166, %c5_i4 : i4
    %191 = comb.mux bin %190, %169, %entries_5_age : i3
    %192 = comb.mux bin %32, %45, %191 : i3
    %193 = comb.mux bin %104, %192, %entries_5_age : i3
    %194 = comb.icmp bin eq %166, %c6_i4 : i4
    %195 = comb.mux bin %194, %169, %entries_6_age : i3
    %196 = comb.mux bin %32, %47, %195 : i3
    %197 = comb.mux bin %104, %196, %entries_6_age : i3
    %198 = comb.icmp bin eq %166, %c7_i4 : i4
    %199 = comb.mux bin %198, %169, %entries_7_age : i3
    %200 = comb.mux bin %32, %49, %199 : i3
    %201 = comb.mux bin %104, %200, %entries_7_age : i3
    %202 = comb.icmp bin eq %166, %c-8_i4 : i4
    %203 = comb.mux bin %202, %169, %entries_8_age : i3
    %204 = comb.mux bin %32, %51, %203 : i3
    %205 = comb.mux bin %104, %204, %entries_8_age : i3
    %206 = comb.icmp bin eq %166, %c-7_i4 : i4
    %207 = comb.mux bin %206, %169, %entries_9_age : i3
    %208 = comb.mux bin %32, %53, %207 : i3
    %209 = comb.mux bin %104, %208, %entries_9_age : i3
    %210 = comb.icmp bin eq %166, %c-6_i4 : i4
    %211 = comb.mux bin %210, %169, %entries_10_age : i3
    %212 = comb.mux bin %32, %55, %211 : i3
    %213 = comb.mux bin %104, %212, %entries_10_age : i3
    %214 = comb.icmp bin eq %166, %c-5_i4 : i4
    %215 = comb.mux bin %214, %169, %entries_11_age : i3
    %216 = comb.mux bin %32, %57, %215 : i3
    %217 = comb.mux bin %104, %216, %entries_11_age : i3
    %218 = comb.icmp bin eq %166, %c-4_i4 : i4
    %219 = comb.mux bin %218, %169, %entries_12_age : i3
    %220 = comb.mux bin %32, %59, %219 : i3
    %221 = comb.mux bin %104, %220, %entries_12_age : i3
    %222 = comb.icmp bin eq %166, %c-3_i4 : i4
    %223 = comb.mux bin %222, %169, %entries_13_age : i3
    %224 = comb.mux bin %32, %61, %223 : i3
    %225 = comb.mux bin %104, %224, %entries_13_age : i3
    %226 = comb.icmp bin eq %166, %c-2_i4 : i4
    %227 = comb.mux bin %226, %169, %entries_14_age : i3
    %228 = comb.mux bin %32, %63, %227 : i3
    %229 = comb.mux bin %104, %228, %entries_14_age : i3
    %230 = comb.icmp bin eq %166, %c-1_i4 : i4
    %231 = comb.mux bin %230, %169, %entries_15_age : i3
    %232 = comb.mux bin %32, %65, %231 : i3
    %233 = comb.mux bin %104, %232, %entries_15_age : i3
    %234 = comb.extract %io_update_idx from 0 {sv.namehint = "_entry_T_1"} : (i37) -> i4
    %235 = comb.extract %io_update_idx from 4 {sv.namehint = "tag"} : (i37) -> i10
    %236 = hw.array_get %5[%234] : !hw.array<16xi10>, i4
    %237 = hw.array_get %7[%234] : !hw.array<16xi3>, i4
    %238 = hw.array_get %9[%234] : !hw.array<16xi3>, i4
    %239 = hw.array_get %11[%234] : !hw.array<16xi10>, i4
    %240 = hw.array_get %13[%234] : !hw.array<16xi10>, i4
    %241 = comb.icmp bin eq %236, %235 {sv.namehint = "tag_match"} : i10
    %242 = comb.icmp bin eq %239, %io_update_meta_s_cnt {sv.namehint = "ctr_match"} : i10
    %243 = comb.xor bin %doing_reset, %true {sv.namehint = "_T_57"} : i1
    %244 = comb.and bin %io_update_mispredict, %243 {sv.namehint = "_T_22"} : i1
    %245 = comb.icmp bin eq %237, %c-1_i3 {sv.namehint = "_T_25"} : i3
    %246 = comb.and bin %245, %241 {sv.namehint = "_T_24"} : i1
    %247 = comb.xor bin %241, %true {sv.namehint = "_T_53"} : i1
    %248 = comb.and bin %245, %247 {sv.namehint = "_T_27"} : i1
    %249 = comb.icmp bin ne %237, %c0_i3 {sv.namehint = "_T_40"} : i3
    %250 = comb.and bin %249, %241, %242 {sv.namehint = "_T_30"} : i1
    %251 = comb.add %237, %c1_i3 {sv.namehint = "_wentry_conf_T_1"} : i3
    %252 = comb.xor bin %242, %true {sv.namehint = "_T_50"} : i1
    %253 = comb.and bin %249, %241, %252 {sv.namehint = "_T_34"} : i1
    %254 = comb.icmp bin eq %238, %c0_i3 {sv.namehint = "_T_38"} : i3
    %255 = comb.and bin %249, %247, %254 {sv.namehint = "_T_39"} : i1
    %256 = comb.icmp bin ne %238, %c0_i3 {sv.namehint = "_T_43"} : i3
    %257 = comb.and bin %249, %247, %256 {sv.namehint = "_T_44"} : i1
    %258 = comb.add %238, %c-1_i3 {sv.namehint = "_wentry_age_T_1"} : i3
    %259 = comb.icmp bin eq %237, %c0_i3 {sv.namehint = "_T_52"} : i3
    %260 = comb.and bin %259, %241, %242 {sv.namehint = "_T_47"} : i1
    %261 = comb.and bin %259, %241, %252 {sv.namehint = "_T_51"} : i1
    %262 = comb.and bin %259, %247 {sv.namehint = "_T_54"} : i1
    %263 = comb.xor %262, %true : i1
    %264 = comb.or %257, %260, %261, %263 : i1
    %265 = comb.xor %264, %true : i1
    %266 = comb.or %255, %265 : i1
    %267 = comb.xor %266, %true : i1
    %268 = comb.xor %244, %true : i1
    %269 = comb.or %268, %246, %248, %250, %253, %267 : i1
    %270 = comb.mux bin %269, %236, %235 {sv.namehint = "wentry_tag"} : i10
    %271 = comb.xor %262, %true : i1
    %272 = comb.or %261, %271 : i1
    %273 = comb.xor %272, %true : i1
    %274 = comb.or %260, %273 : i1
    %275 = comb.xor %274, %true : i1
    %276 = comb.or %257, %275 : i1
    %277 = comb.xor %276, %true : i1
    %278 = comb.or %255, %277 : i1
    %279 = comb.mux bin %278, %c1_i3, %237 : i3
    %280 = comb.mux bin %253, %c0_i3, %279 : i3
    %281 = comb.mux bin %250, %251, %280 : i3
    %282 = comb.mux bin %248, %237, %281 : i3
    %283 = comb.mux bin %246, %c0_i3, %282 : i3
    %284 = comb.mux bin %244, %283, %237 {sv.namehint = "wentry_conf"} : i3
    %285 = comb.or bin %261, %262 : i1
    %286 = comb.or bin %260, %285 : i1
    %287 = comb.mux bin %286, %c-1_i3, %238 : i3
    %288 = comb.mux bin %257, %258, %287 : i3
    %289 = comb.or bin %253, %255 : i1
    %290 = comb.or bin %250, %289 : i1
    %291 = comb.xor %244, %true : i1
    %292 = comb.or %291, %246, %248, %290 : i1
    %293 = comb.mux bin %292, %238, %288 {sv.namehint = "wentry_age"} : i3
    %294 = comb.xor %286, %true : i1
    %295 = comb.or %257, %294 : i1
    %296 = comb.xor %295, %true : i1
    %297 = comb.or %290, %296 : i1
    %298 = comb.xor %297, %true : i1
    %299 = comb.or %248, %298 : i1
    %300 = comb.xor %299, %true : i1
    %301 = comb.or %246, %300 : i1
    %302 = comb.mux bin %301, %c0_i10, %240 : i10
    %303 = comb.xor %285, %true : i1
    %304 = comb.or %257, %260, %303 : i1
    %305 = comb.xor %304, %true : i1
    %306 = comb.or %289, %305 : i1
    %307 = comb.xor %306, %true : i1
    %308 = comb.xor %244, %true : i1
    %309 = comb.or %308, %246, %248, %250, %307 : i1
    %310 = comb.mux bin %309, %239, %io_update_meta_s_cnt {sv.namehint = "wentry_p_cnt"} : i10
    %311 = comb.extract %io_update_idx from 0 {sv.namehint = "_T_56"} : (i37) -> i4
    %312 = comb.icmp bin eq %311, %c0_i4 : i4
    %313 = comb.icmp bin eq %311, %c1_i4 : i4
    %314 = comb.icmp bin eq %311, %c2_i4 : i4
    %315 = comb.icmp bin eq %311, %c3_i4 : i4
    %316 = comb.icmp bin eq %311, %c4_i4 : i4
    %317 = comb.icmp bin eq %311, %c5_i4 : i4
    %318 = comb.icmp bin eq %311, %c6_i4 : i4
    %319 = comb.icmp bin eq %311, %c7_i4 : i4
    %320 = comb.icmp bin eq %311, %c-8_i4 : i4
    %321 = comb.icmp bin eq %311, %c-7_i4 : i4
    %322 = comb.icmp bin eq %311, %c-6_i4 : i4
    %323 = comb.icmp bin eq %311, %c-5_i4 : i4
    %324 = comb.icmp bin eq %311, %c-4_i4 : i4
    %325 = comb.icmp bin eq %311, %c-3_i4 : i4
    %326 = comb.icmp bin eq %311, %c-2_i4 : i4
    %327 = comb.icmp bin eq %311, %c-1_i4 : i4
    %328 = comb.and bin %io_update_repair, %243 {sv.namehint = "_T_58"} : i1
    %329 = comb.icmp bin eq %io_update_idx, %f4_idx {sv.namehint = "_T_59"} : i37
    %330 = comb.and bin %f4_fire, %329 {sv.namehint = "_T_60"} : i1
    %331 = comb.xor bin %330, %true {sv.namehint = "_T_61"} : i1
    %332 = comb.and bin %241, %331 {sv.namehint = "_T_62"} : i1
    %333 = comb.and bin %328, %332 : i1
    %334 = comb.mux bin %333, %io_update_meta_s_cnt, %240 : i10
    %335 = comb.mux bin %244, %302, %334 {sv.namehint = "wentry_s_cnt"} : i10
    %336 = comb.extract %io_update_idx from 0 {sv.namehint = "_T_64"} : (i37) -> i4
    %337 = comb.icmp bin eq %336, %c0_i4 : i4
    %338 = comb.and bin %328, %332, %337 : i1
    %339 = comb.mux %244, %312, %338 : i1
    %340 = comb.mux bin %339, %335, %105 : i10
    %341 = comb.icmp bin eq %336, %c1_i4 : i4
    %342 = comb.and bin %328, %332, %341 : i1
    %343 = comb.mux %244, %313, %342 : i1
    %344 = comb.mux bin %343, %335, %109 : i10
    %345 = comb.icmp bin eq %336, %c2_i4 : i4
    %346 = comb.and bin %328, %332, %345 : i1
    %347 = comb.mux %244, %314, %346 : i1
    %348 = comb.mux bin %347, %335, %113 : i10
    %349 = comb.icmp bin eq %336, %c3_i4 : i4
    %350 = comb.and bin %328, %332, %349 : i1
    %351 = comb.mux %244, %315, %350 : i1
    %352 = comb.mux bin %351, %335, %117 : i10
    %353 = comb.icmp bin eq %336, %c4_i4 : i4
    %354 = comb.and bin %328, %332, %353 : i1
    %355 = comb.mux %244, %316, %354 : i1
    %356 = comb.mux bin %355, %335, %121 : i10
    %357 = comb.icmp bin eq %336, %c5_i4 : i4
    %358 = comb.and bin %328, %332, %357 : i1
    %359 = comb.mux %244, %317, %358 : i1
    %360 = comb.mux bin %359, %335, %125 : i10
    %361 = comb.icmp bin eq %336, %c6_i4 : i4
    %362 = comb.and bin %328, %332, %361 : i1
    %363 = comb.mux %244, %318, %362 : i1
    %364 = comb.mux bin %363, %335, %129 : i10
    %365 = comb.icmp bin eq %336, %c7_i4 : i4
    %366 = comb.and bin %328, %332, %365 : i1
    %367 = comb.mux %244, %319, %366 : i1
    %368 = comb.mux bin %367, %335, %133 : i10
    %369 = comb.icmp bin eq %336, %c-8_i4 : i4
    %370 = comb.and bin %328, %332, %369 : i1
    %371 = comb.mux %244, %320, %370 : i1
    %372 = comb.mux bin %371, %335, %137 : i10
    %373 = comb.icmp bin eq %336, %c-7_i4 : i4
    %374 = comb.and bin %328, %332, %373 : i1
    %375 = comb.mux %244, %321, %374 : i1
    %376 = comb.mux bin %375, %335, %141 : i10
    %377 = comb.icmp bin eq %336, %c-6_i4 : i4
    %378 = comb.and bin %328, %332, %377 : i1
    %379 = comb.mux %244, %322, %378 : i1
    %380 = comb.mux bin %379, %335, %145 : i10
    %381 = comb.icmp bin eq %336, %c-5_i4 : i4
    %382 = comb.and bin %328, %332, %381 : i1
    %383 = comb.mux %244, %323, %382 : i1
    %384 = comb.mux bin %383, %335, %149 : i10
    %385 = comb.icmp bin eq %336, %c-4_i4 : i4
    %386 = comb.and bin %328, %332, %385 : i1
    %387 = comb.mux %244, %324, %386 : i1
    %388 = comb.mux bin %387, %335, %153 : i10
    %389 = comb.icmp bin eq %336, %c-3_i4 : i4
    %390 = comb.and bin %328, %332, %389 : i1
    %391 = comb.mux %244, %325, %390 : i1
    %392 = comb.mux bin %391, %335, %157 : i10
    %393 = comb.icmp bin eq %336, %c-2_i4 : i4
    %394 = comb.and bin %328, %332, %393 : i1
    %395 = comb.mux %244, %326, %394 : i1
    %396 = comb.mux bin %395, %335, %161 : i10
    %397 = comb.icmp bin eq %336, %c-1_i4 : i4
    %398 = comb.and bin %328, %332, %397 : i1
    %399 = comb.mux %244, %327, %398 : i1
    %400 = comb.mux bin %399, %335, %165 : i10
    %401 = comb.mux %244, %312, %338 : i1
    %402 = comb.mux bin %401, %310, %entries_0_p_cnt : i10
    %403 = comb.mux %244, %313, %342 : i1
    %404 = comb.mux bin %403, %310, %entries_1_p_cnt : i10
    %405 = comb.mux %244, %314, %346 : i1
    %406 = comb.mux bin %405, %310, %entries_2_p_cnt : i10
    %407 = comb.mux %244, %315, %350 : i1
    %408 = comb.mux bin %407, %310, %entries_3_p_cnt : i10
    %409 = comb.mux %244, %316, %354 : i1
    %410 = comb.mux bin %409, %310, %entries_4_p_cnt : i10
    %411 = comb.mux %244, %317, %358 : i1
    %412 = comb.mux bin %411, %310, %entries_5_p_cnt : i10
    %413 = comb.mux %244, %318, %362 : i1
    %414 = comb.mux bin %413, %310, %entries_6_p_cnt : i10
    %415 = comb.mux %244, %319, %366 : i1
    %416 = comb.mux bin %415, %310, %entries_7_p_cnt : i10
    %417 = comb.mux %244, %320, %370 : i1
    %418 = comb.mux bin %417, %310, %entries_8_p_cnt : i10
    %419 = comb.mux %244, %321, %374 : i1
    %420 = comb.mux bin %419, %310, %entries_9_p_cnt : i10
    %421 = comb.mux %244, %322, %378 : i1
    %422 = comb.mux bin %421, %310, %entries_10_p_cnt : i10
    %423 = comb.mux %244, %323, %382 : i1
    %424 = comb.mux bin %423, %310, %entries_11_p_cnt : i10
    %425 = comb.mux %244, %324, %386 : i1
    %426 = comb.mux bin %425, %310, %entries_12_p_cnt : i10
    %427 = comb.mux %244, %325, %390 : i1
    %428 = comb.mux bin %427, %310, %entries_13_p_cnt : i10
    %429 = comb.mux %244, %326, %394 : i1
    %430 = comb.mux bin %429, %310, %entries_14_p_cnt : i10
    %431 = comb.mux %244, %327, %398 : i1
    %432 = comb.mux bin %431, %310, %entries_15_p_cnt : i10
    %433 = comb.mux %244, %312, %338 : i1
    %434 = comb.mux bin %433, %293, %173 : i3
    %435 = comb.mux %244, %313, %342 : i1
    %436 = comb.mux bin %435, %293, %177 : i3
    %437 = comb.mux %244, %314, %346 : i1
    %438 = comb.mux bin %437, %293, %181 : i3
    %439 = comb.mux %244, %315, %350 : i1
    %440 = comb.mux bin %439, %293, %185 : i3
    %441 = comb.mux %244, %316, %354 : i1
    %442 = comb.mux bin %441, %293, %189 : i3
    %443 = comb.mux %244, %317, %358 : i1
    %444 = comb.mux bin %443, %293, %193 : i3
    %445 = comb.mux %244, %318, %362 : i1
    %446 = comb.mux bin %445, %293, %197 : i3
    %447 = comb.mux %244, %319, %366 : i1
    %448 = comb.mux bin %447, %293, %201 : i3
    %449 = comb.mux %244, %320, %370 : i1
    %450 = comb.mux bin %449, %293, %205 : i3
    %451 = comb.mux %244, %321, %374 : i1
    %452 = comb.mux bin %451, %293, %209 : i3
    %453 = comb.mux %244, %322, %378 : i1
    %454 = comb.mux bin %453, %293, %213 : i3
    %455 = comb.mux %244, %323, %382 : i1
    %456 = comb.mux bin %455, %293, %217 : i3
    %457 = comb.mux %244, %324, %386 : i1
    %458 = comb.mux bin %457, %293, %221 : i3
    %459 = comb.mux %244, %325, %390 : i1
    %460 = comb.mux bin %459, %293, %225 : i3
    %461 = comb.mux %244, %326, %394 : i1
    %462 = comb.mux bin %461, %293, %229 : i3
    %463 = comb.mux %244, %327, %398 : i1
    %464 = comb.mux bin %463, %293, %233 : i3
    %465 = comb.mux %244, %312, %338 : i1
    %466 = comb.mux bin %465, %284, %entries_0_conf : i3
    %467 = comb.mux %244, %313, %342 : i1
    %468 = comb.mux bin %467, %284, %entries_1_conf : i3
    %469 = comb.mux %244, %314, %346 : i1
    %470 = comb.mux bin %469, %284, %entries_2_conf : i3
    %471 = comb.mux %244, %315, %350 : i1
    %472 = comb.mux bin %471, %284, %entries_3_conf : i3
    %473 = comb.mux %244, %316, %354 : i1
    %474 = comb.mux bin %473, %284, %entries_4_conf : i3
    %475 = comb.mux %244, %317, %358 : i1
    %476 = comb.mux bin %475, %284, %entries_5_conf : i3
    %477 = comb.mux %244, %318, %362 : i1
    %478 = comb.mux bin %477, %284, %entries_6_conf : i3
    %479 = comb.mux %244, %319, %366 : i1
    %480 = comb.mux bin %479, %284, %entries_7_conf : i3
    %481 = comb.mux %244, %320, %370 : i1
    %482 = comb.mux bin %481, %284, %entries_8_conf : i3
    %483 = comb.mux %244, %321, %374 : i1
    %484 = comb.mux bin %483, %284, %entries_9_conf : i3
    %485 = comb.mux %244, %322, %378 : i1
    %486 = comb.mux bin %485, %284, %entries_10_conf : i3
    %487 = comb.mux %244, %323, %382 : i1
    %488 = comb.mux bin %487, %284, %entries_11_conf : i3
    %489 = comb.mux %244, %324, %386 : i1
    %490 = comb.mux bin %489, %284, %entries_12_conf : i3
    %491 = comb.mux %244, %325, %390 : i1
    %492 = comb.mux bin %491, %284, %entries_13_conf : i3
    %493 = comb.mux %244, %326, %394 : i1
    %494 = comb.mux bin %493, %284, %entries_14_conf : i3
    %495 = comb.mux %244, %327, %398 : i1
    %496 = comb.mux bin %495, %284, %entries_15_conf : i3
    %497 = comb.mux %244, %312, %338 : i1
    %498 = comb.mux bin %497, %270, %entries_0_tag : i10
    %499 = comb.mux %244, %313, %342 : i1
    %500 = comb.mux bin %499, %270, %entries_1_tag : i10
    %501 = comb.mux %244, %314, %346 : i1
    %502 = comb.mux bin %501, %270, %entries_2_tag : i10
    %503 = comb.mux %244, %315, %350 : i1
    %504 = comb.mux bin %503, %270, %entries_3_tag : i10
    %505 = comb.mux %244, %316, %354 : i1
    %506 = comb.mux bin %505, %270, %entries_4_tag : i10
    %507 = comb.mux %244, %317, %358 : i1
    %508 = comb.mux bin %507, %270, %entries_5_tag : i10
    %509 = comb.mux %244, %318, %362 : i1
    %510 = comb.mux bin %509, %270, %entries_6_tag : i10
    %511 = comb.mux %244, %319, %366 : i1
    %512 = comb.mux bin %511, %270, %entries_7_tag : i10
    %513 = comb.mux %244, %320, %370 : i1
    %514 = comb.mux bin %513, %270, %entries_8_tag : i10
    %515 = comb.mux %244, %321, %374 : i1
    %516 = comb.mux bin %515, %270, %entries_9_tag : i10
    %517 = comb.mux %244, %322, %378 : i1
    %518 = comb.mux bin %517, %270, %entries_10_tag : i10
    %519 = comb.mux %244, %323, %382 : i1
    %520 = comb.mux bin %519, %270, %entries_11_tag : i10
    %521 = comb.mux %244, %324, %386 : i1
    %522 = comb.mux bin %521, %270, %entries_12_tag : i10
    %523 = comb.mux %244, %325, %390 : i1
    %524 = comb.mux bin %523, %270, %entries_13_tag : i10
    %525 = comb.mux %244, %326, %394 : i1
    %526 = comb.mux bin %525, %270, %entries_14_tag : i10
    %527 = comb.mux %244, %327, %398 : i1
    %528 = comb.mux bin %527, %270, %entries_15_tag : i10
    %529 = comb.icmp bin eq %reset_idx, %c0_i4 : i4
    %530 = comb.and bin %doing_reset, %529 : i1
    %531 = comb.mux bin %530, %c0_i10, %340 : i10
    %532 = comb.icmp bin eq %reset_idx, %c1_i4 : i4
    %533 = comb.and bin %doing_reset, %532 : i1
    %534 = comb.mux bin %533, %c0_i10, %344 : i10
    %535 = comb.icmp bin eq %reset_idx, %c2_i4 : i4
    %536 = comb.and bin %doing_reset, %535 : i1
    %537 = comb.mux bin %536, %c0_i10, %348 : i10
    %538 = comb.icmp bin eq %reset_idx, %c3_i4 : i4
    %539 = comb.and bin %doing_reset, %538 : i1
    %540 = comb.mux bin %539, %c0_i10, %352 : i10
    %541 = comb.icmp bin eq %reset_idx, %c4_i4 : i4
    %542 = comb.and bin %doing_reset, %541 : i1
    %543 = comb.mux bin %542, %c0_i10, %356 : i10
    %544 = comb.icmp bin eq %reset_idx, %c5_i4 : i4
    %545 = comb.and bin %doing_reset, %544 : i1
    %546 = comb.mux bin %545, %c0_i10, %360 : i10
    %547 = comb.icmp bin eq %reset_idx, %c6_i4 : i4
    %548 = comb.and bin %doing_reset, %547 : i1
    %549 = comb.mux bin %548, %c0_i10, %364 : i10
    %550 = comb.icmp bin eq %reset_idx, %c7_i4 : i4
    %551 = comb.and bin %doing_reset, %550 : i1
    %552 = comb.mux bin %551, %c0_i10, %368 : i10
    %553 = comb.icmp bin eq %reset_idx, %c-8_i4 : i4
    %554 = comb.and bin %doing_reset, %553 : i1
    %555 = comb.mux bin %554, %c0_i10, %372 : i10
    %556 = comb.icmp bin eq %reset_idx, %c-7_i4 : i4
    %557 = comb.and bin %doing_reset, %556 : i1
    %558 = comb.mux bin %557, %c0_i10, %376 : i10
    %559 = comb.icmp bin eq %reset_idx, %c-6_i4 : i4
    %560 = comb.and bin %doing_reset, %559 : i1
    %561 = comb.mux bin %560, %c0_i10, %380 : i10
    %562 = comb.icmp bin eq %reset_idx, %c-5_i4 : i4
    %563 = comb.and bin %doing_reset, %562 : i1
    %564 = comb.mux bin %563, %c0_i10, %384 : i10
    %565 = comb.icmp bin eq %reset_idx, %c-4_i4 : i4
    %566 = comb.and bin %doing_reset, %565 : i1
    %567 = comb.mux bin %566, %c0_i10, %388 : i10
    %568 = comb.icmp bin eq %reset_idx, %c-3_i4 : i4
    %569 = comb.and bin %doing_reset, %568 : i1
    %570 = comb.mux bin %569, %c0_i10, %392 : i10
    %571 = comb.icmp bin eq %reset_idx, %c-2_i4 : i4
    %572 = comb.and bin %doing_reset, %571 : i1
    %573 = comb.mux bin %572, %c0_i10, %396 : i10
    %574 = comb.icmp bin eq %reset_idx, %c-1_i4 : i4
    %575 = comb.and bin %doing_reset, %574 : i1
    %576 = comb.mux bin %575, %c0_i10, %400 : i10
    %577 = comb.mux bin %530, %c0_i10, %402 : i10
    %578 = comb.mux bin %533, %c0_i10, %404 : i10
    %579 = comb.mux bin %536, %c0_i10, %406 : i10
    %580 = comb.mux bin %539, %c0_i10, %408 : i10
    %581 = comb.mux bin %542, %c0_i10, %410 : i10
    %582 = comb.mux bin %545, %c0_i10, %412 : i10
    %583 = comb.mux bin %548, %c0_i10, %414 : i10
    %584 = comb.mux bin %551, %c0_i10, %416 : i10
    %585 = comb.mux bin %554, %c0_i10, %418 : i10
    %586 = comb.mux bin %557, %c0_i10, %420 : i10
    %587 = comb.mux bin %560, %c0_i10, %422 : i10
    %588 = comb.mux bin %563, %c0_i10, %424 : i10
    %589 = comb.mux bin %566, %c0_i10, %426 : i10
    %590 = comb.mux bin %569, %c0_i10, %428 : i10
    %591 = comb.mux bin %572, %c0_i10, %430 : i10
    %592 = comb.mux bin %575, %c0_i10, %432 : i10
    %593 = comb.mux bin %530, %c0_i3, %434 : i3
    %594 = comb.mux bin %533, %c0_i3, %436 : i3
    %595 = comb.mux bin %536, %c0_i3, %438 : i3
    %596 = comb.mux bin %539, %c0_i3, %440 : i3
    %597 = comb.mux bin %542, %c0_i3, %442 : i3
    %598 = comb.mux bin %545, %c0_i3, %444 : i3
    %599 = comb.mux bin %548, %c0_i3, %446 : i3
    %600 = comb.mux bin %551, %c0_i3, %448 : i3
    %601 = comb.mux bin %554, %c0_i3, %450 : i3
    %602 = comb.mux bin %557, %c0_i3, %452 : i3
    %603 = comb.mux bin %560, %c0_i3, %454 : i3
    %604 = comb.mux bin %563, %c0_i3, %456 : i3
    %605 = comb.mux bin %566, %c0_i3, %458 : i3
    %606 = comb.mux bin %569, %c0_i3, %460 : i3
    %607 = comb.mux bin %572, %c0_i3, %462 : i3
    %608 = comb.mux bin %575, %c0_i3, %464 : i3
    %609 = comb.mux bin %530, %c0_i3, %466 : i3
    %610 = comb.mux bin %533, %c0_i3, %468 : i3
    %611 = comb.mux bin %536, %c0_i3, %470 : i3
    %612 = comb.mux bin %539, %c0_i3, %472 : i3
    %613 = comb.mux bin %542, %c0_i3, %474 : i3
    %614 = comb.mux bin %545, %c0_i3, %476 : i3
    %615 = comb.mux bin %548, %c0_i3, %478 : i3
    %616 = comb.mux bin %551, %c0_i3, %480 : i3
    %617 = comb.mux bin %554, %c0_i3, %482 : i3
    %618 = comb.mux bin %557, %c0_i3, %484 : i3
    %619 = comb.mux bin %560, %c0_i3, %486 : i3
    %620 = comb.mux bin %563, %c0_i3, %488 : i3
    %621 = comb.mux bin %566, %c0_i3, %490 : i3
    %622 = comb.mux bin %569, %c0_i3, %492 : i3
    %623 = comb.mux bin %572, %c0_i3, %494 : i3
    %624 = comb.mux bin %575, %c0_i3, %496 : i3
    %625 = comb.mux bin %530, %c0_i10, %498 : i10
    %626 = comb.mux bin %533, %c0_i10, %500 : i10
    %627 = comb.mux bin %536, %c0_i10, %502 : i10
    %628 = comb.mux bin %539, %c0_i10, %504 : i10
    %629 = comb.mux bin %542, %c0_i10, %506 : i10
    %630 = comb.mux bin %545, %c0_i10, %508 : i10
    %631 = comb.mux bin %548, %c0_i10, %510 : i10
    %632 = comb.mux bin %551, %c0_i10, %512 : i10
    %633 = comb.mux bin %554, %c0_i10, %514 : i10
    %634 = comb.mux bin %557, %c0_i10, %516 : i10
    %635 = comb.mux bin %560, %c0_i10, %518 : i10
    %636 = comb.mux bin %563, %c0_i10, %520 : i10
    %637 = comb.mux bin %566, %c0_i10, %522 : i10
    %638 = comb.mux bin %569, %c0_i10, %524 : i10
    %639 = comb.mux bin %572, %c0_i10, %526 : i10
    %640 = comb.mux bin %575, %c0_i10, %528 : i10
    hw.output %28, %22 : i1, i10
  }
  hw.module private @LoopBranchPredictorColumn_2(%clock: i1, %reset: i1, %io_f2_req_idx: i37, %io_f3_req_fire: i1, %io_f3_pred_in: i1, %io_update_mispredict: i1, %io_update_repair: i1, %io_update_idx: i37, %io_update_meta_s_cnt: i10) -> (io_f3_pred: i1, io_f3_meta_s_cnt: i10) {
    %true = hw.constant true
    %c-1_i3 = hw.constant -1 : i3
    %c1_i3 = hw.constant 1 : i3
    %c1_i10 = hw.constant 1 : i10
    %c0_i3 = hw.constant 0 : i3
    %c-1_i4 = hw.constant -1 : i4
    %c0_i4 = hw.constant 0 : i4
    %c1_i4 = hw.constant 1 : i4
    %c2_i4 = hw.constant 2 : i4
    %c3_i4 = hw.constant 3 : i4
    %c4_i4 = hw.constant 4 : i4
    %c5_i4 = hw.constant 5 : i4
    %c6_i4 = hw.constant 6 : i4
    %c7_i4 = hw.constant 7 : i4
    %c-8_i4 = hw.constant -8 : i4
    %c-7_i4 = hw.constant -7 : i4
    %c-6_i4 = hw.constant -6 : i4
    %c-5_i4 = hw.constant -5 : i4
    %c-4_i4 = hw.constant -4 : i4
    %c-3_i4 = hw.constant -3 : i4
    %c-2_i4 = hw.constant -2 : i4
    %c0_i10 = hw.constant 0 : i10
    %doing_reset = seq.firreg %3 clock %clock reset sync %reset, %true : i1
    %reset_idx = seq.firreg %1 clock %clock reset sync %reset, %c0_i4 : i4
    %0 = comb.concat %c0_i3, %doing_reset : i3, i1
    %1 = comb.add %reset_idx, %0 {sv.namehint = "_reset_idx_T_1"} : i4
    %2 = comb.icmp bin ne %reset_idx, %c-1_i4 : i4
    %3 = comb.and %2, %doing_reset : i1
    %entries_0_tag = seq.firreg %625 clock %clock : i10
    %entries_0_conf = seq.firreg %609 clock %clock : i3
    %entries_0_age = seq.firreg %593 clock %clock : i3
    %entries_0_p_cnt = seq.firreg %577 clock %clock : i10
    %entries_0_s_cnt = seq.firreg %531 clock %clock : i10
    %entries_1_tag = seq.firreg %626 clock %clock : i10
    %entries_1_conf = seq.firreg %610 clock %clock : i3
    %entries_1_age = seq.firreg %594 clock %clock : i3
    %entries_1_p_cnt = seq.firreg %578 clock %clock : i10
    %entries_1_s_cnt = seq.firreg %534 clock %clock : i10
    %entries_2_tag = seq.firreg %627 clock %clock : i10
    %entries_2_conf = seq.firreg %611 clock %clock : i3
    %entries_2_age = seq.firreg %595 clock %clock : i3
    %entries_2_p_cnt = seq.firreg %579 clock %clock : i10
    %entries_2_s_cnt = seq.firreg %537 clock %clock : i10
    %entries_3_tag = seq.firreg %628 clock %clock : i10
    %entries_3_conf = seq.firreg %612 clock %clock : i3
    %entries_3_age = seq.firreg %596 clock %clock : i3
    %entries_3_p_cnt = seq.firreg %580 clock %clock : i10
    %entries_3_s_cnt = seq.firreg %540 clock %clock : i10
    %entries_4_tag = seq.firreg %629 clock %clock : i10
    %entries_4_conf = seq.firreg %613 clock %clock : i3
    %entries_4_age = seq.firreg %597 clock %clock : i3
    %entries_4_p_cnt = seq.firreg %581 clock %clock : i10
    %entries_4_s_cnt = seq.firreg %543 clock %clock : i10
    %entries_5_tag = seq.firreg %630 clock %clock : i10
    %entries_5_conf = seq.firreg %614 clock %clock : i3
    %entries_5_age = seq.firreg %598 clock %clock : i3
    %entries_5_p_cnt = seq.firreg %582 clock %clock : i10
    %entries_5_s_cnt = seq.firreg %546 clock %clock : i10
    %entries_6_tag = seq.firreg %631 clock %clock : i10
    %entries_6_conf = seq.firreg %615 clock %clock : i3
    %entries_6_age = seq.firreg %599 clock %clock : i3
    %entries_6_p_cnt = seq.firreg %583 clock %clock : i10
    %entries_6_s_cnt = seq.firreg %549 clock %clock : i10
    %entries_7_tag = seq.firreg %632 clock %clock : i10
    %entries_7_conf = seq.firreg %616 clock %clock : i3
    %entries_7_age = seq.firreg %600 clock %clock : i3
    %entries_7_p_cnt = seq.firreg %584 clock %clock : i10
    %entries_7_s_cnt = seq.firreg %552 clock %clock : i10
    %entries_8_tag = seq.firreg %633 clock %clock : i10
    %entries_8_conf = seq.firreg %617 clock %clock : i3
    %entries_8_age = seq.firreg %601 clock %clock : i3
    %entries_8_p_cnt = seq.firreg %585 clock %clock : i10
    %entries_8_s_cnt = seq.firreg %555 clock %clock : i10
    %entries_9_tag = seq.firreg %634 clock %clock : i10
    %entries_9_conf = seq.firreg %618 clock %clock : i3
    %entries_9_age = seq.firreg %602 clock %clock : i3
    %entries_9_p_cnt = seq.firreg %586 clock %clock : i10
    %entries_9_s_cnt = seq.firreg %558 clock %clock : i10
    %entries_10_tag = seq.firreg %635 clock %clock : i10
    %entries_10_conf = seq.firreg %619 clock %clock : i3
    %entries_10_age = seq.firreg %603 clock %clock : i3
    %entries_10_p_cnt = seq.firreg %587 clock %clock : i10
    %entries_10_s_cnt = seq.firreg %561 clock %clock : i10
    %entries_11_tag = seq.firreg %636 clock %clock : i10
    %entries_11_conf = seq.firreg %620 clock %clock : i3
    %entries_11_age = seq.firreg %604 clock %clock : i3
    %entries_11_p_cnt = seq.firreg %588 clock %clock : i10
    %entries_11_s_cnt = seq.firreg %564 clock %clock : i10
    %entries_12_tag = seq.firreg %637 clock %clock : i10
    %entries_12_conf = seq.firreg %621 clock %clock : i3
    %entries_12_age = seq.firreg %605 clock %clock : i3
    %entries_12_p_cnt = seq.firreg %589 clock %clock : i10
    %entries_12_s_cnt = seq.firreg %567 clock %clock : i10
    %entries_13_tag = seq.firreg %638 clock %clock : i10
    %entries_13_conf = seq.firreg %622 clock %clock : i3
    %entries_13_age = seq.firreg %606 clock %clock : i3
    %entries_13_p_cnt = seq.firreg %590 clock %clock : i10
    %entries_13_s_cnt = seq.firreg %570 clock %clock : i10
    %entries_14_tag = seq.firreg %639 clock %clock : i10
    %entries_14_conf = seq.firreg %623 clock %clock : i3
    %entries_14_age = seq.firreg %607 clock %clock : i3
    %entries_14_p_cnt = seq.firreg %591 clock %clock : i10
    %entries_14_s_cnt = seq.firreg %573 clock %clock : i10
    %entries_15_tag = seq.firreg %640 clock %clock : i10
    %entries_15_conf = seq.firreg %624 clock %clock : i3
    %entries_15_age = seq.firreg %608 clock %clock : i3
    %entries_15_p_cnt = seq.firreg %592 clock %clock : i10
    %entries_15_s_cnt = seq.firreg %576 clock %clock : i10
    %4 = comb.extract %io_f2_req_idx from 0 {sv.namehint = "_f2_entry_T_1"} : (i37) -> i4
    %5 = hw.array_create %entries_15_tag, %entries_14_tag, %entries_13_tag, %entries_12_tag, %entries_11_tag, %entries_10_tag, %entries_9_tag, %entries_8_tag, %entries_7_tag, %entries_6_tag, %entries_5_tag, %entries_4_tag, %entries_3_tag, %entries_2_tag, %entries_1_tag, %entries_0_tag : i10
    %6 = hw.array_get %5[%4] {sv.namehint = "f2_entry_tag"} : !hw.array<16xi10>, i4
    %7 = hw.array_create %entries_15_conf, %entries_14_conf, %entries_13_conf, %entries_12_conf, %entries_11_conf, %entries_10_conf, %entries_9_conf, %entries_8_conf, %entries_7_conf, %entries_6_conf, %entries_5_conf, %entries_4_conf, %entries_3_conf, %entries_2_conf, %entries_1_conf, %entries_0_conf : i3
    %8 = hw.array_get %7[%4] {sv.namehint = "f2_entry_conf"} : !hw.array<16xi3>, i4
    %9 = hw.array_create %entries_15_age, %entries_14_age, %entries_13_age, %entries_12_age, %entries_11_age, %entries_10_age, %entries_9_age, %entries_8_age, %entries_7_age, %entries_6_age, %entries_5_age, %entries_4_age, %entries_3_age, %entries_2_age, %entries_1_age, %entries_0_age : i3
    %10 = hw.array_get %9[%4] {sv.namehint = "f2_entry_age"} : !hw.array<16xi3>, i4
    %11 = hw.array_create %entries_15_p_cnt, %entries_14_p_cnt, %entries_13_p_cnt, %entries_12_p_cnt, %entries_11_p_cnt, %entries_10_p_cnt, %entries_9_p_cnt, %entries_8_p_cnt, %entries_7_p_cnt, %entries_6_p_cnt, %entries_5_p_cnt, %entries_4_p_cnt, %entries_3_p_cnt, %entries_2_p_cnt, %entries_1_p_cnt, %entries_0_p_cnt : i10
    %12 = hw.array_get %11[%4] {sv.namehint = "f2_entry_p_cnt"} : !hw.array<16xi10>, i4
    %13 = hw.array_create %entries_15_s_cnt, %entries_14_s_cnt, %entries_13_s_cnt, %entries_12_s_cnt, %entries_11_s_cnt, %entries_10_s_cnt, %entries_9_s_cnt, %entries_8_s_cnt, %entries_7_s_cnt, %entries_6_s_cnt, %entries_5_s_cnt, %entries_4_s_cnt, %entries_3_s_cnt, %entries_2_s_cnt, %entries_1_s_cnt, %entries_0_s_cnt : i10
    %14 = hw.array_get %13[%4] : !hw.array<16xi10>, i4
    %15 = comb.icmp bin eq %io_update_idx, %io_f2_req_idx {sv.namehint = "_T_3"} : i37
    %16 = comb.and bin %io_update_repair, %15 {sv.namehint = "_T_2"} : i1
    %17 = comb.and bin %io_update_mispredict, %15 {sv.namehint = "_T_4"} : i1
    %18 = comb.mux bin %17, %c0_i10, %14 : i10
    %19 = comb.mux bin %16, %io_update_meta_s_cnt, %18 {sv.namehint = "f2_entry_s_cnt"} : i10
    %f3_entry_tag = seq.firreg %6 clock %clock : i10
    %f3_entry_conf = seq.firreg %8 clock %clock : i3
    %f3_entry_age = seq.firreg %10 clock %clock : i3
    %f3_entry_p_cnt = seq.firreg %12 clock %clock : i10
    %f3_entry_s_cnt = seq.firreg %19 clock %clock : i10
    %f3_scnt_REG = seq.firreg %io_f2_req_idx clock %clock : i37
    %20 = comb.icmp bin eq %io_update_idx, %f3_scnt_REG {sv.namehint = "_f3_scnt_T"} : i37
    %21 = comb.and bin %io_update_repair, %20 {sv.namehint = "_f3_scnt_T_1"} : i1
    %22 = comb.mux bin %21, %io_update_meta_s_cnt, %f3_entry_s_cnt {sv.namehint = "f3_scnt"} : i10
    %23 = comb.extract %io_f2_req_idx from 4 {sv.namehint = "_f3_tag_T"} : (i37) -> i10
    %f3_tag = seq.firreg %23 clock %clock : i10
    %24 = comb.icmp bin eq %f3_entry_tag, %f3_tag {sv.namehint = "_T_5"} : i10
    %25 = comb.icmp bin eq %22, %f3_entry_p_cnt {sv.namehint = "_T_6"} : i10
    %26 = comb.icmp bin eq %f3_entry_conf, %c-1_i3 {sv.namehint = "_T_7"} : i3
    %27 = comb.and bin %24, %25, %26 : i1
    %28 = comb.xor %27, %io_f3_pred_in : i1
    %f4_fire = seq.firreg %io_f3_req_fire clock %clock : i1
    %f4_entry_tag = seq.firreg %f3_entry_tag clock %clock : i10
    %f4_entry_conf = seq.firreg %f3_entry_conf clock %clock : i3
    %f4_entry_age = seq.firreg %f3_entry_age clock %clock : i3
    %f4_entry_p_cnt = seq.firreg %f3_entry_p_cnt clock %clock : i10
    %f4_tag = seq.firreg %f3_tag clock %clock : i10
    %f4_scnt = seq.firreg %22 clock %clock : i10
    %f4_idx_REG = seq.firreg %io_f2_req_idx clock %clock : i37
    %f4_idx = seq.firreg %f4_idx_REG clock %clock : i37
    %29 = comb.icmp bin eq %f4_entry_tag, %f4_tag {sv.namehint = "_T_9"} : i10
    %30 = comb.icmp bin eq %f4_scnt, %f4_entry_p_cnt {sv.namehint = "_T_10"} : i10
    %31 = comb.icmp bin eq %f4_entry_conf, %c-1_i3 {sv.namehint = "_T_11"} : i3
    %32 = comb.and bin %30, %31 {sv.namehint = "_T_12"} : i1
    %33 = comb.extract %f4_idx from 0 {sv.namehint = "_T_14"} : (i37) -> i4
    %34 = comb.icmp bin eq %33, %c0_i4 : i4
    %35 = comb.mux bin %34, %c-1_i3, %entries_0_age : i3
    %36 = comb.icmp bin eq %33, %c1_i4 : i4
    %37 = comb.mux bin %36, %c-1_i3, %entries_1_age : i3
    %38 = comb.icmp bin eq %33, %c2_i4 : i4
    %39 = comb.mux bin %38, %c-1_i3, %entries_2_age : i3
    %40 = comb.icmp bin eq %33, %c3_i4 : i4
    %41 = comb.mux bin %40, %c-1_i3, %entries_3_age : i3
    %42 = comb.icmp bin eq %33, %c4_i4 : i4
    %43 = comb.mux bin %42, %c-1_i3, %entries_4_age : i3
    %44 = comb.icmp bin eq %33, %c5_i4 : i4
    %45 = comb.mux bin %44, %c-1_i3, %entries_5_age : i3
    %46 = comb.icmp bin eq %33, %c6_i4 : i4
    %47 = comb.mux bin %46, %c-1_i3, %entries_6_age : i3
    %48 = comb.icmp bin eq %33, %c7_i4 : i4
    %49 = comb.mux bin %48, %c-1_i3, %entries_7_age : i3
    %50 = comb.icmp bin eq %33, %c-8_i4 : i4
    %51 = comb.mux bin %50, %c-1_i3, %entries_8_age : i3
    %52 = comb.icmp bin eq %33, %c-7_i4 : i4
    %53 = comb.mux bin %52, %c-1_i3, %entries_9_age : i3
    %54 = comb.icmp bin eq %33, %c-6_i4 : i4
    %55 = comb.mux bin %54, %c-1_i3, %entries_10_age : i3
    %56 = comb.icmp bin eq %33, %c-5_i4 : i4
    %57 = comb.mux bin %56, %c-1_i3, %entries_11_age : i3
    %58 = comb.icmp bin eq %33, %c-4_i4 : i4
    %59 = comb.mux bin %58, %c-1_i3, %entries_12_age : i3
    %60 = comb.icmp bin eq %33, %c-3_i4 : i4
    %61 = comb.mux bin %60, %c-1_i3, %entries_13_age : i3
    %62 = comb.icmp bin eq %33, %c-2_i4 : i4
    %63 = comb.mux bin %62, %c-1_i3, %entries_14_age : i3
    %64 = comb.icmp bin eq %33, %c-1_i4 : i4
    %65 = comb.mux bin %64, %c-1_i3, %entries_15_age : i3
    %66 = comb.extract %f4_idx from 0 {sv.namehint = "_T_16"} : (i37) -> i4
    %67 = comb.icmp bin eq %66, %c0_i4 : i4
    %68 = comb.mux bin %67, %c0_i10, %entries_0_s_cnt : i10
    %69 = comb.icmp bin eq %66, %c1_i4 : i4
    %70 = comb.mux bin %69, %c0_i10, %entries_1_s_cnt : i10
    %71 = comb.icmp bin eq %66, %c2_i4 : i4
    %72 = comb.mux bin %71, %c0_i10, %entries_2_s_cnt : i10
    %73 = comb.icmp bin eq %66, %c3_i4 : i4
    %74 = comb.mux bin %73, %c0_i10, %entries_3_s_cnt : i10
    %75 = comb.icmp bin eq %66, %c4_i4 : i4
    %76 = comb.mux bin %75, %c0_i10, %entries_4_s_cnt : i10
    %77 = comb.icmp bin eq %66, %c5_i4 : i4
    %78 = comb.mux bin %77, %c0_i10, %entries_5_s_cnt : i10
    %79 = comb.icmp bin eq %66, %c6_i4 : i4
    %80 = comb.mux bin %79, %c0_i10, %entries_6_s_cnt : i10
    %81 = comb.icmp bin eq %66, %c7_i4 : i4
    %82 = comb.mux bin %81, %c0_i10, %entries_7_s_cnt : i10
    %83 = comb.icmp bin eq %66, %c-8_i4 : i4
    %84 = comb.mux bin %83, %c0_i10, %entries_8_s_cnt : i10
    %85 = comb.icmp bin eq %66, %c-7_i4 : i4
    %86 = comb.mux bin %85, %c0_i10, %entries_9_s_cnt : i10
    %87 = comb.icmp bin eq %66, %c-6_i4 : i4
    %88 = comb.mux bin %87, %c0_i10, %entries_10_s_cnt : i10
    %89 = comb.icmp bin eq %66, %c-5_i4 : i4
    %90 = comb.mux bin %89, %c0_i10, %entries_11_s_cnt : i10
    %91 = comb.icmp bin eq %66, %c-4_i4 : i4
    %92 = comb.mux bin %91, %c0_i10, %entries_12_s_cnt : i10
    %93 = comb.icmp bin eq %66, %c-3_i4 : i4
    %94 = comb.mux bin %93, %c0_i10, %entries_13_s_cnt : i10
    %95 = comb.icmp bin eq %66, %c-2_i4 : i4
    %96 = comb.mux bin %95, %c0_i10, %entries_14_s_cnt : i10
    %97 = comb.icmp bin eq %66, %c-1_i4 : i4
    %98 = comb.mux bin %97, %c0_i10, %entries_15_s_cnt : i10
    %99 = comb.extract %f4_idx from 0 {sv.namehint = "_T_18"} : (i37) -> i4
    %100 = comb.add %f4_scnt, %c1_i10 {sv.namehint = "_entries_s_cnt_T_1"} : i10
    %101 = comb.icmp bin eq %99, %c0_i4 : i4
    %102 = comb.mux bin %101, %100, %entries_0_s_cnt : i10
    %103 = comb.mux bin %32, %68, %102 : i10
    %104 = comb.and bin %f4_fire, %29 : i1
    %105 = comb.mux bin %104, %103, %entries_0_s_cnt : i10
    %106 = comb.icmp bin eq %99, %c1_i4 : i4
    %107 = comb.mux bin %106, %100, %entries_1_s_cnt : i10
    %108 = comb.mux bin %32, %70, %107 : i10
    %109 = comb.mux bin %104, %108, %entries_1_s_cnt : i10
    %110 = comb.icmp bin eq %99, %c2_i4 : i4
    %111 = comb.mux bin %110, %100, %entries_2_s_cnt : i10
    %112 = comb.mux bin %32, %72, %111 : i10
    %113 = comb.mux bin %104, %112, %entries_2_s_cnt : i10
    %114 = comb.icmp bin eq %99, %c3_i4 : i4
    %115 = comb.mux bin %114, %100, %entries_3_s_cnt : i10
    %116 = comb.mux bin %32, %74, %115 : i10
    %117 = comb.mux bin %104, %116, %entries_3_s_cnt : i10
    %118 = comb.icmp bin eq %99, %c4_i4 : i4
    %119 = comb.mux bin %118, %100, %entries_4_s_cnt : i10
    %120 = comb.mux bin %32, %76, %119 : i10
    %121 = comb.mux bin %104, %120, %entries_4_s_cnt : i10
    %122 = comb.icmp bin eq %99, %c5_i4 : i4
    %123 = comb.mux bin %122, %100, %entries_5_s_cnt : i10
    %124 = comb.mux bin %32, %78, %123 : i10
    %125 = comb.mux bin %104, %124, %entries_5_s_cnt : i10
    %126 = comb.icmp bin eq %99, %c6_i4 : i4
    %127 = comb.mux bin %126, %100, %entries_6_s_cnt : i10
    %128 = comb.mux bin %32, %80, %127 : i10
    %129 = comb.mux bin %104, %128, %entries_6_s_cnt : i10
    %130 = comb.icmp bin eq %99, %c7_i4 : i4
    %131 = comb.mux bin %130, %100, %entries_7_s_cnt : i10
    %132 = comb.mux bin %32, %82, %131 : i10
    %133 = comb.mux bin %104, %132, %entries_7_s_cnt : i10
    %134 = comb.icmp bin eq %99, %c-8_i4 : i4
    %135 = comb.mux bin %134, %100, %entries_8_s_cnt : i10
    %136 = comb.mux bin %32, %84, %135 : i10
    %137 = comb.mux bin %104, %136, %entries_8_s_cnt : i10
    %138 = comb.icmp bin eq %99, %c-7_i4 : i4
    %139 = comb.mux bin %138, %100, %entries_9_s_cnt : i10
    %140 = comb.mux bin %32, %86, %139 : i10
    %141 = comb.mux bin %104, %140, %entries_9_s_cnt : i10
    %142 = comb.icmp bin eq %99, %c-6_i4 : i4
    %143 = comb.mux bin %142, %100, %entries_10_s_cnt : i10
    %144 = comb.mux bin %32, %88, %143 : i10
    %145 = comb.mux bin %104, %144, %entries_10_s_cnt : i10
    %146 = comb.icmp bin eq %99, %c-5_i4 : i4
    %147 = comb.mux bin %146, %100, %entries_11_s_cnt : i10
    %148 = comb.mux bin %32, %90, %147 : i10
    %149 = comb.mux bin %104, %148, %entries_11_s_cnt : i10
    %150 = comb.icmp bin eq %99, %c-4_i4 : i4
    %151 = comb.mux bin %150, %100, %entries_12_s_cnt : i10
    %152 = comb.mux bin %32, %92, %151 : i10
    %153 = comb.mux bin %104, %152, %entries_12_s_cnt : i10
    %154 = comb.icmp bin eq %99, %c-3_i4 : i4
    %155 = comb.mux bin %154, %100, %entries_13_s_cnt : i10
    %156 = comb.mux bin %32, %94, %155 : i10
    %157 = comb.mux bin %104, %156, %entries_13_s_cnt : i10
    %158 = comb.icmp bin eq %99, %c-2_i4 : i4
    %159 = comb.mux bin %158, %100, %entries_14_s_cnt : i10
    %160 = comb.mux bin %32, %96, %159 : i10
    %161 = comb.mux bin %104, %160, %entries_14_s_cnt : i10
    %162 = comb.icmp bin eq %99, %c-1_i4 : i4
    %163 = comb.mux bin %162, %100, %entries_15_s_cnt : i10
    %164 = comb.mux bin %32, %98, %163 : i10
    %165 = comb.mux bin %104, %164, %entries_15_s_cnt : i10
    %166 = comb.extract %f4_idx from 0 {sv.namehint = "_T_20"} : (i37) -> i4
    %167 = comb.icmp bin eq %f4_entry_age, %c-1_i3 {sv.namehint = "_entries_age_T"} : i3
    %168 = comb.add %f4_entry_age, %c1_i3 {sv.namehint = "_entries_age_T_2"} : i3
    %169 = comb.mux bin %167, %c-1_i3, %168 {sv.namehint = "_entries_age_T_3"} : i3
    %170 = comb.icmp bin eq %166, %c0_i4 : i4
    %171 = comb.mux bin %170, %169, %entries_0_age : i3
    %172 = comb.mux bin %32, %35, %171 : i3
    %173 = comb.mux bin %104, %172, %entries_0_age : i3
    %174 = comb.icmp bin eq %166, %c1_i4 : i4
    %175 = comb.mux bin %174, %169, %entries_1_age : i3
    %176 = comb.mux bin %32, %37, %175 : i3
    %177 = comb.mux bin %104, %176, %entries_1_age : i3
    %178 = comb.icmp bin eq %166, %c2_i4 : i4
    %179 = comb.mux bin %178, %169, %entries_2_age : i3
    %180 = comb.mux bin %32, %39, %179 : i3
    %181 = comb.mux bin %104, %180, %entries_2_age : i3
    %182 = comb.icmp bin eq %166, %c3_i4 : i4
    %183 = comb.mux bin %182, %169, %entries_3_age : i3
    %184 = comb.mux bin %32, %41, %183 : i3
    %185 = comb.mux bin %104, %184, %entries_3_age : i3
    %186 = comb.icmp bin eq %166, %c4_i4 : i4
    %187 = comb.mux bin %186, %169, %entries_4_age : i3
    %188 = comb.mux bin %32, %43, %187 : i3
    %189 = comb.mux bin %104, %188, %entries_4_age : i3
    %190 = comb.icmp bin eq %166, %c5_i4 : i4
    %191 = comb.mux bin %190, %169, %entries_5_age : i3
    %192 = comb.mux bin %32, %45, %191 : i3
    %193 = comb.mux bin %104, %192, %entries_5_age : i3
    %194 = comb.icmp bin eq %166, %c6_i4 : i4
    %195 = comb.mux bin %194, %169, %entries_6_age : i3
    %196 = comb.mux bin %32, %47, %195 : i3
    %197 = comb.mux bin %104, %196, %entries_6_age : i3
    %198 = comb.icmp bin eq %166, %c7_i4 : i4
    %199 = comb.mux bin %198, %169, %entries_7_age : i3
    %200 = comb.mux bin %32, %49, %199 : i3
    %201 = comb.mux bin %104, %200, %entries_7_age : i3
    %202 = comb.icmp bin eq %166, %c-8_i4 : i4
    %203 = comb.mux bin %202, %169, %entries_8_age : i3
    %204 = comb.mux bin %32, %51, %203 : i3
    %205 = comb.mux bin %104, %204, %entries_8_age : i3
    %206 = comb.icmp bin eq %166, %c-7_i4 : i4
    %207 = comb.mux bin %206, %169, %entries_9_age : i3
    %208 = comb.mux bin %32, %53, %207 : i3
    %209 = comb.mux bin %104, %208, %entries_9_age : i3
    %210 = comb.icmp bin eq %166, %c-6_i4 : i4
    %211 = comb.mux bin %210, %169, %entries_10_age : i3
    %212 = comb.mux bin %32, %55, %211 : i3
    %213 = comb.mux bin %104, %212, %entries_10_age : i3
    %214 = comb.icmp bin eq %166, %c-5_i4 : i4
    %215 = comb.mux bin %214, %169, %entries_11_age : i3
    %216 = comb.mux bin %32, %57, %215 : i3
    %217 = comb.mux bin %104, %216, %entries_11_age : i3
    %218 = comb.icmp bin eq %166, %c-4_i4 : i4
    %219 = comb.mux bin %218, %169, %entries_12_age : i3
    %220 = comb.mux bin %32, %59, %219 : i3
    %221 = comb.mux bin %104, %220, %entries_12_age : i3
    %222 = comb.icmp bin eq %166, %c-3_i4 : i4
    %223 = comb.mux bin %222, %169, %entries_13_age : i3
    %224 = comb.mux bin %32, %61, %223 : i3
    %225 = comb.mux bin %104, %224, %entries_13_age : i3
    %226 = comb.icmp bin eq %166, %c-2_i4 : i4
    %227 = comb.mux bin %226, %169, %entries_14_age : i3
    %228 = comb.mux bin %32, %63, %227 : i3
    %229 = comb.mux bin %104, %228, %entries_14_age : i3
    %230 = comb.icmp bin eq %166, %c-1_i4 : i4
    %231 = comb.mux bin %230, %169, %entries_15_age : i3
    %232 = comb.mux bin %32, %65, %231 : i3
    %233 = comb.mux bin %104, %232, %entries_15_age : i3
    %234 = comb.extract %io_update_idx from 0 {sv.namehint = "_entry_T_1"} : (i37) -> i4
    %235 = comb.extract %io_update_idx from 4 {sv.namehint = "tag"} : (i37) -> i10
    %236 = hw.array_get %5[%234] : !hw.array<16xi10>, i4
    %237 = hw.array_get %7[%234] : !hw.array<16xi3>, i4
    %238 = hw.array_get %9[%234] : !hw.array<16xi3>, i4
    %239 = hw.array_get %11[%234] : !hw.array<16xi10>, i4
    %240 = hw.array_get %13[%234] : !hw.array<16xi10>, i4
    %241 = comb.icmp bin eq %236, %235 {sv.namehint = "tag_match"} : i10
    %242 = comb.icmp bin eq %239, %io_update_meta_s_cnt {sv.namehint = "ctr_match"} : i10
    %243 = comb.xor bin %doing_reset, %true {sv.namehint = "_T_57"} : i1
    %244 = comb.and bin %io_update_mispredict, %243 {sv.namehint = "_T_22"} : i1
    %245 = comb.icmp bin eq %237, %c-1_i3 {sv.namehint = "_T_25"} : i3
    %246 = comb.and bin %245, %241 {sv.namehint = "_T_24"} : i1
    %247 = comb.xor bin %241, %true {sv.namehint = "_T_53"} : i1
    %248 = comb.and bin %245, %247 {sv.namehint = "_T_27"} : i1
    %249 = comb.icmp bin ne %237, %c0_i3 {sv.namehint = "_T_40"} : i3
    %250 = comb.and bin %249, %241, %242 {sv.namehint = "_T_30"} : i1
    %251 = comb.add %237, %c1_i3 {sv.namehint = "_wentry_conf_T_1"} : i3
    %252 = comb.xor bin %242, %true {sv.namehint = "_T_50"} : i1
    %253 = comb.and bin %249, %241, %252 {sv.namehint = "_T_34"} : i1
    %254 = comb.icmp bin eq %238, %c0_i3 {sv.namehint = "_T_38"} : i3
    %255 = comb.and bin %249, %247, %254 {sv.namehint = "_T_39"} : i1
    %256 = comb.icmp bin ne %238, %c0_i3 {sv.namehint = "_T_43"} : i3
    %257 = comb.and bin %249, %247, %256 {sv.namehint = "_T_44"} : i1
    %258 = comb.add %238, %c-1_i3 {sv.namehint = "_wentry_age_T_1"} : i3
    %259 = comb.icmp bin eq %237, %c0_i3 {sv.namehint = "_T_52"} : i3
    %260 = comb.and bin %259, %241, %242 {sv.namehint = "_T_47"} : i1
    %261 = comb.and bin %259, %241, %252 {sv.namehint = "_T_51"} : i1
    %262 = comb.and bin %259, %247 {sv.namehint = "_T_54"} : i1
    %263 = comb.xor %262, %true : i1
    %264 = comb.or %257, %260, %261, %263 : i1
    %265 = comb.xor %264, %true : i1
    %266 = comb.or %255, %265 : i1
    %267 = comb.xor %266, %true : i1
    %268 = comb.xor %244, %true : i1
    %269 = comb.or %268, %246, %248, %250, %253, %267 : i1
    %270 = comb.mux bin %269, %236, %235 {sv.namehint = "wentry_tag"} : i10
    %271 = comb.xor %262, %true : i1
    %272 = comb.or %261, %271 : i1
    %273 = comb.xor %272, %true : i1
    %274 = comb.or %260, %273 : i1
    %275 = comb.xor %274, %true : i1
    %276 = comb.or %257, %275 : i1
    %277 = comb.xor %276, %true : i1
    %278 = comb.or %255, %277 : i1
    %279 = comb.mux bin %278, %c1_i3, %237 : i3
    %280 = comb.mux bin %253, %c0_i3, %279 : i3
    %281 = comb.mux bin %250, %251, %280 : i3
    %282 = comb.mux bin %248, %237, %281 : i3
    %283 = comb.mux bin %246, %c0_i3, %282 : i3
    %284 = comb.mux bin %244, %283, %237 {sv.namehint = "wentry_conf"} : i3
    %285 = comb.or bin %261, %262 : i1
    %286 = comb.or bin %260, %285 : i1
    %287 = comb.mux bin %286, %c-1_i3, %238 : i3
    %288 = comb.mux bin %257, %258, %287 : i3
    %289 = comb.or bin %253, %255 : i1
    %290 = comb.or bin %250, %289 : i1
    %291 = comb.xor %244, %true : i1
    %292 = comb.or %291, %246, %248, %290 : i1
    %293 = comb.mux bin %292, %238, %288 {sv.namehint = "wentry_age"} : i3
    %294 = comb.xor %286, %true : i1
    %295 = comb.or %257, %294 : i1
    %296 = comb.xor %295, %true : i1
    %297 = comb.or %290, %296 : i1
    %298 = comb.xor %297, %true : i1
    %299 = comb.or %248, %298 : i1
    %300 = comb.xor %299, %true : i1
    %301 = comb.or %246, %300 : i1
    %302 = comb.mux bin %301, %c0_i10, %240 : i10
    %303 = comb.xor %285, %true : i1
    %304 = comb.or %257, %260, %303 : i1
    %305 = comb.xor %304, %true : i1
    %306 = comb.or %289, %305 : i1
    %307 = comb.xor %306, %true : i1
    %308 = comb.xor %244, %true : i1
    %309 = comb.or %308, %246, %248, %250, %307 : i1
    %310 = comb.mux bin %309, %239, %io_update_meta_s_cnt {sv.namehint = "wentry_p_cnt"} : i10
    %311 = comb.extract %io_update_idx from 0 {sv.namehint = "_T_56"} : (i37) -> i4
    %312 = comb.icmp bin eq %311, %c0_i4 : i4
    %313 = comb.icmp bin eq %311, %c1_i4 : i4
    %314 = comb.icmp bin eq %311, %c2_i4 : i4
    %315 = comb.icmp bin eq %311, %c3_i4 : i4
    %316 = comb.icmp bin eq %311, %c4_i4 : i4
    %317 = comb.icmp bin eq %311, %c5_i4 : i4
    %318 = comb.icmp bin eq %311, %c6_i4 : i4
    %319 = comb.icmp bin eq %311, %c7_i4 : i4
    %320 = comb.icmp bin eq %311, %c-8_i4 : i4
    %321 = comb.icmp bin eq %311, %c-7_i4 : i4
    %322 = comb.icmp bin eq %311, %c-6_i4 : i4
    %323 = comb.icmp bin eq %311, %c-5_i4 : i4
    %324 = comb.icmp bin eq %311, %c-4_i4 : i4
    %325 = comb.icmp bin eq %311, %c-3_i4 : i4
    %326 = comb.icmp bin eq %311, %c-2_i4 : i4
    %327 = comb.icmp bin eq %311, %c-1_i4 : i4
    %328 = comb.and bin %io_update_repair, %243 {sv.namehint = "_T_58"} : i1
    %329 = comb.icmp bin eq %io_update_idx, %f4_idx {sv.namehint = "_T_59"} : i37
    %330 = comb.and bin %f4_fire, %329 {sv.namehint = "_T_60"} : i1
    %331 = comb.xor bin %330, %true {sv.namehint = "_T_61"} : i1
    %332 = comb.and bin %241, %331 {sv.namehint = "_T_62"} : i1
    %333 = comb.and bin %328, %332 : i1
    %334 = comb.mux bin %333, %io_update_meta_s_cnt, %240 : i10
    %335 = comb.mux bin %244, %302, %334 {sv.namehint = "wentry_s_cnt"} : i10
    %336 = comb.extract %io_update_idx from 0 {sv.namehint = "_T_64"} : (i37) -> i4
    %337 = comb.icmp bin eq %336, %c0_i4 : i4
    %338 = comb.and bin %328, %332, %337 : i1
    %339 = comb.mux %244, %312, %338 : i1
    %340 = comb.mux bin %339, %335, %105 : i10
    %341 = comb.icmp bin eq %336, %c1_i4 : i4
    %342 = comb.and bin %328, %332, %341 : i1
    %343 = comb.mux %244, %313, %342 : i1
    %344 = comb.mux bin %343, %335, %109 : i10
    %345 = comb.icmp bin eq %336, %c2_i4 : i4
    %346 = comb.and bin %328, %332, %345 : i1
    %347 = comb.mux %244, %314, %346 : i1
    %348 = comb.mux bin %347, %335, %113 : i10
    %349 = comb.icmp bin eq %336, %c3_i4 : i4
    %350 = comb.and bin %328, %332, %349 : i1
    %351 = comb.mux %244, %315, %350 : i1
    %352 = comb.mux bin %351, %335, %117 : i10
    %353 = comb.icmp bin eq %336, %c4_i4 : i4
    %354 = comb.and bin %328, %332, %353 : i1
    %355 = comb.mux %244, %316, %354 : i1
    %356 = comb.mux bin %355, %335, %121 : i10
    %357 = comb.icmp bin eq %336, %c5_i4 : i4
    %358 = comb.and bin %328, %332, %357 : i1
    %359 = comb.mux %244, %317, %358 : i1
    %360 = comb.mux bin %359, %335, %125 : i10
    %361 = comb.icmp bin eq %336, %c6_i4 : i4
    %362 = comb.and bin %328, %332, %361 : i1
    %363 = comb.mux %244, %318, %362 : i1
    %364 = comb.mux bin %363, %335, %129 : i10
    %365 = comb.icmp bin eq %336, %c7_i4 : i4
    %366 = comb.and bin %328, %332, %365 : i1
    %367 = comb.mux %244, %319, %366 : i1
    %368 = comb.mux bin %367, %335, %133 : i10
    %369 = comb.icmp bin eq %336, %c-8_i4 : i4
    %370 = comb.and bin %328, %332, %369 : i1
    %371 = comb.mux %244, %320, %370 : i1
    %372 = comb.mux bin %371, %335, %137 : i10
    %373 = comb.icmp bin eq %336, %c-7_i4 : i4
    %374 = comb.and bin %328, %332, %373 : i1
    %375 = comb.mux %244, %321, %374 : i1
    %376 = comb.mux bin %375, %335, %141 : i10
    %377 = comb.icmp bin eq %336, %c-6_i4 : i4
    %378 = comb.and bin %328, %332, %377 : i1
    %379 = comb.mux %244, %322, %378 : i1
    %380 = comb.mux bin %379, %335, %145 : i10
    %381 = comb.icmp bin eq %336, %c-5_i4 : i4
    %382 = comb.and bin %328, %332, %381 : i1
    %383 = comb.mux %244, %323, %382 : i1
    %384 = comb.mux bin %383, %335, %149 : i10
    %385 = comb.icmp bin eq %336, %c-4_i4 : i4
    %386 = comb.and bin %328, %332, %385 : i1
    %387 = comb.mux %244, %324, %386 : i1
    %388 = comb.mux bin %387, %335, %153 : i10
    %389 = comb.icmp bin eq %336, %c-3_i4 : i4
    %390 = comb.and bin %328, %332, %389 : i1
    %391 = comb.mux %244, %325, %390 : i1
    %392 = comb.mux bin %391, %335, %157 : i10
    %393 = comb.icmp bin eq %336, %c-2_i4 : i4
    %394 = comb.and bin %328, %332, %393 : i1
    %395 = comb.mux %244, %326, %394 : i1
    %396 = comb.mux bin %395, %335, %161 : i10
    %397 = comb.icmp bin eq %336, %c-1_i4 : i4
    %398 = comb.and bin %328, %332, %397 : i1
    %399 = comb.mux %244, %327, %398 : i1
    %400 = comb.mux bin %399, %335, %165 : i10
    %401 = comb.mux %244, %312, %338 : i1
    %402 = comb.mux bin %401, %310, %entries_0_p_cnt : i10
    %403 = comb.mux %244, %313, %342 : i1
    %404 = comb.mux bin %403, %310, %entries_1_p_cnt : i10
    %405 = comb.mux %244, %314, %346 : i1
    %406 = comb.mux bin %405, %310, %entries_2_p_cnt : i10
    %407 = comb.mux %244, %315, %350 : i1
    %408 = comb.mux bin %407, %310, %entries_3_p_cnt : i10
    %409 = comb.mux %244, %316, %354 : i1
    %410 = comb.mux bin %409, %310, %entries_4_p_cnt : i10
    %411 = comb.mux %244, %317, %358 : i1
    %412 = comb.mux bin %411, %310, %entries_5_p_cnt : i10
    %413 = comb.mux %244, %318, %362 : i1
    %414 = comb.mux bin %413, %310, %entries_6_p_cnt : i10
    %415 = comb.mux %244, %319, %366 : i1
    %416 = comb.mux bin %415, %310, %entries_7_p_cnt : i10
    %417 = comb.mux %244, %320, %370 : i1
    %418 = comb.mux bin %417, %310, %entries_8_p_cnt : i10
    %419 = comb.mux %244, %321, %374 : i1
    %420 = comb.mux bin %419, %310, %entries_9_p_cnt : i10
    %421 = comb.mux %244, %322, %378 : i1
    %422 = comb.mux bin %421, %310, %entries_10_p_cnt : i10
    %423 = comb.mux %244, %323, %382 : i1
    %424 = comb.mux bin %423, %310, %entries_11_p_cnt : i10
    %425 = comb.mux %244, %324, %386 : i1
    %426 = comb.mux bin %425, %310, %entries_12_p_cnt : i10
    %427 = comb.mux %244, %325, %390 : i1
    %428 = comb.mux bin %427, %310, %entries_13_p_cnt : i10
    %429 = comb.mux %244, %326, %394 : i1
    %430 = comb.mux bin %429, %310, %entries_14_p_cnt : i10
    %431 = comb.mux %244, %327, %398 : i1
    %432 = comb.mux bin %431, %310, %entries_15_p_cnt : i10
    %433 = comb.mux %244, %312, %338 : i1
    %434 = comb.mux bin %433, %293, %173 : i3
    %435 = comb.mux %244, %313, %342 : i1
    %436 = comb.mux bin %435, %293, %177 : i3
    %437 = comb.mux %244, %314, %346 : i1
    %438 = comb.mux bin %437, %293, %181 : i3
    %439 = comb.mux %244, %315, %350 : i1
    %440 = comb.mux bin %439, %293, %185 : i3
    %441 = comb.mux %244, %316, %354 : i1
    %442 = comb.mux bin %441, %293, %189 : i3
    %443 = comb.mux %244, %317, %358 : i1
    %444 = comb.mux bin %443, %293, %193 : i3
    %445 = comb.mux %244, %318, %362 : i1
    %446 = comb.mux bin %445, %293, %197 : i3
    %447 = comb.mux %244, %319, %366 : i1
    %448 = comb.mux bin %447, %293, %201 : i3
    %449 = comb.mux %244, %320, %370 : i1
    %450 = comb.mux bin %449, %293, %205 : i3
    %451 = comb.mux %244, %321, %374 : i1
    %452 = comb.mux bin %451, %293, %209 : i3
    %453 = comb.mux %244, %322, %378 : i1
    %454 = comb.mux bin %453, %293, %213 : i3
    %455 = comb.mux %244, %323, %382 : i1
    %456 = comb.mux bin %455, %293, %217 : i3
    %457 = comb.mux %244, %324, %386 : i1
    %458 = comb.mux bin %457, %293, %221 : i3
    %459 = comb.mux %244, %325, %390 : i1
    %460 = comb.mux bin %459, %293, %225 : i3
    %461 = comb.mux %244, %326, %394 : i1
    %462 = comb.mux bin %461, %293, %229 : i3
    %463 = comb.mux %244, %327, %398 : i1
    %464 = comb.mux bin %463, %293, %233 : i3
    %465 = comb.mux %244, %312, %338 : i1
    %466 = comb.mux bin %465, %284, %entries_0_conf : i3
    %467 = comb.mux %244, %313, %342 : i1
    %468 = comb.mux bin %467, %284, %entries_1_conf : i3
    %469 = comb.mux %244, %314, %346 : i1
    %470 = comb.mux bin %469, %284, %entries_2_conf : i3
    %471 = comb.mux %244, %315, %350 : i1
    %472 = comb.mux bin %471, %284, %entries_3_conf : i3
    %473 = comb.mux %244, %316, %354 : i1
    %474 = comb.mux bin %473, %284, %entries_4_conf : i3
    %475 = comb.mux %244, %317, %358 : i1
    %476 = comb.mux bin %475, %284, %entries_5_conf : i3
    %477 = comb.mux %244, %318, %362 : i1
    %478 = comb.mux bin %477, %284, %entries_6_conf : i3
    %479 = comb.mux %244, %319, %366 : i1
    %480 = comb.mux bin %479, %284, %entries_7_conf : i3
    %481 = comb.mux %244, %320, %370 : i1
    %482 = comb.mux bin %481, %284, %entries_8_conf : i3
    %483 = comb.mux %244, %321, %374 : i1
    %484 = comb.mux bin %483, %284, %entries_9_conf : i3
    %485 = comb.mux %244, %322, %378 : i1
    %486 = comb.mux bin %485, %284, %entries_10_conf : i3
    %487 = comb.mux %244, %323, %382 : i1
    %488 = comb.mux bin %487, %284, %entries_11_conf : i3
    %489 = comb.mux %244, %324, %386 : i1
    %490 = comb.mux bin %489, %284, %entries_12_conf : i3
    %491 = comb.mux %244, %325, %390 : i1
    %492 = comb.mux bin %491, %284, %entries_13_conf : i3
    %493 = comb.mux %244, %326, %394 : i1
    %494 = comb.mux bin %493, %284, %entries_14_conf : i3
    %495 = comb.mux %244, %327, %398 : i1
    %496 = comb.mux bin %495, %284, %entries_15_conf : i3
    %497 = comb.mux %244, %312, %338 : i1
    %498 = comb.mux bin %497, %270, %entries_0_tag : i10
    %499 = comb.mux %244, %313, %342 : i1
    %500 = comb.mux bin %499, %270, %entries_1_tag : i10
    %501 = comb.mux %244, %314, %346 : i1
    %502 = comb.mux bin %501, %270, %entries_2_tag : i10
    %503 = comb.mux %244, %315, %350 : i1
    %504 = comb.mux bin %503, %270, %entries_3_tag : i10
    %505 = comb.mux %244, %316, %354 : i1
    %506 = comb.mux bin %505, %270, %entries_4_tag : i10
    %507 = comb.mux %244, %317, %358 : i1
    %508 = comb.mux bin %507, %270, %entries_5_tag : i10
    %509 = comb.mux %244, %318, %362 : i1
    %510 = comb.mux bin %509, %270, %entries_6_tag : i10
    %511 = comb.mux %244, %319, %366 : i1
    %512 = comb.mux bin %511, %270, %entries_7_tag : i10
    %513 = comb.mux %244, %320, %370 : i1
    %514 = comb.mux bin %513, %270, %entries_8_tag : i10
    %515 = comb.mux %244, %321, %374 : i1
    %516 = comb.mux bin %515, %270, %entries_9_tag : i10
    %517 = comb.mux %244, %322, %378 : i1
    %518 = comb.mux bin %517, %270, %entries_10_tag : i10
    %519 = comb.mux %244, %323, %382 : i1
    %520 = comb.mux bin %519, %270, %entries_11_tag : i10
    %521 = comb.mux %244, %324, %386 : i1
    %522 = comb.mux bin %521, %270, %entries_12_tag : i10
    %523 = comb.mux %244, %325, %390 : i1
    %524 = comb.mux bin %523, %270, %entries_13_tag : i10
    %525 = comb.mux %244, %326, %394 : i1
    %526 = comb.mux bin %525, %270, %entries_14_tag : i10
    %527 = comb.mux %244, %327, %398 : i1
    %528 = comb.mux bin %527, %270, %entries_15_tag : i10
    %529 = comb.icmp bin eq %reset_idx, %c0_i4 : i4
    %530 = comb.and bin %doing_reset, %529 : i1
    %531 = comb.mux bin %530, %c0_i10, %340 : i10
    %532 = comb.icmp bin eq %reset_idx, %c1_i4 : i4
    %533 = comb.and bin %doing_reset, %532 : i1
    %534 = comb.mux bin %533, %c0_i10, %344 : i10
    %535 = comb.icmp bin eq %reset_idx, %c2_i4 : i4
    %536 = comb.and bin %doing_reset, %535 : i1
    %537 = comb.mux bin %536, %c0_i10, %348 : i10
    %538 = comb.icmp bin eq %reset_idx, %c3_i4 : i4
    %539 = comb.and bin %doing_reset, %538 : i1
    %540 = comb.mux bin %539, %c0_i10, %352 : i10
    %541 = comb.icmp bin eq %reset_idx, %c4_i4 : i4
    %542 = comb.and bin %doing_reset, %541 : i1
    %543 = comb.mux bin %542, %c0_i10, %356 : i10
    %544 = comb.icmp bin eq %reset_idx, %c5_i4 : i4
    %545 = comb.and bin %doing_reset, %544 : i1
    %546 = comb.mux bin %545, %c0_i10, %360 : i10
    %547 = comb.icmp bin eq %reset_idx, %c6_i4 : i4
    %548 = comb.and bin %doing_reset, %547 : i1
    %549 = comb.mux bin %548, %c0_i10, %364 : i10
    %550 = comb.icmp bin eq %reset_idx, %c7_i4 : i4
    %551 = comb.and bin %doing_reset, %550 : i1
    %552 = comb.mux bin %551, %c0_i10, %368 : i10
    %553 = comb.icmp bin eq %reset_idx, %c-8_i4 : i4
    %554 = comb.and bin %doing_reset, %553 : i1
    %555 = comb.mux bin %554, %c0_i10, %372 : i10
    %556 = comb.icmp bin eq %reset_idx, %c-7_i4 : i4
    %557 = comb.and bin %doing_reset, %556 : i1
    %558 = comb.mux bin %557, %c0_i10, %376 : i10
    %559 = comb.icmp bin eq %reset_idx, %c-6_i4 : i4
    %560 = comb.and bin %doing_reset, %559 : i1
    %561 = comb.mux bin %560, %c0_i10, %380 : i10
    %562 = comb.icmp bin eq %reset_idx, %c-5_i4 : i4
    %563 = comb.and bin %doing_reset, %562 : i1
    %564 = comb.mux bin %563, %c0_i10, %384 : i10
    %565 = comb.icmp bin eq %reset_idx, %c-4_i4 : i4
    %566 = comb.and bin %doing_reset, %565 : i1
    %567 = comb.mux bin %566, %c0_i10, %388 : i10
    %568 = comb.icmp bin eq %reset_idx, %c-3_i4 : i4
    %569 = comb.and bin %doing_reset, %568 : i1
    %570 = comb.mux bin %569, %c0_i10, %392 : i10
    %571 = comb.icmp bin eq %reset_idx, %c-2_i4 : i4
    %572 = comb.and bin %doing_reset, %571 : i1
    %573 = comb.mux bin %572, %c0_i10, %396 : i10
    %574 = comb.icmp bin eq %reset_idx, %c-1_i4 : i4
    %575 = comb.and bin %doing_reset, %574 : i1
    %576 = comb.mux bin %575, %c0_i10, %400 : i10
    %577 = comb.mux bin %530, %c0_i10, %402 : i10
    %578 = comb.mux bin %533, %c0_i10, %404 : i10
    %579 = comb.mux bin %536, %c0_i10, %406 : i10
    %580 = comb.mux bin %539, %c0_i10, %408 : i10
    %581 = comb.mux bin %542, %c0_i10, %410 : i10
    %582 = comb.mux bin %545, %c0_i10, %412 : i10
    %583 = comb.mux bin %548, %c0_i10, %414 : i10
    %584 = comb.mux bin %551, %c0_i10, %416 : i10
    %585 = comb.mux bin %554, %c0_i10, %418 : i10
    %586 = comb.mux bin %557, %c0_i10, %420 : i10
    %587 = comb.mux bin %560, %c0_i10, %422 : i10
    %588 = comb.mux bin %563, %c0_i10, %424 : i10
    %589 = comb.mux bin %566, %c0_i10, %426 : i10
    %590 = comb.mux bin %569, %c0_i10, %428 : i10
    %591 = comb.mux bin %572, %c0_i10, %430 : i10
    %592 = comb.mux bin %575, %c0_i10, %432 : i10
    %593 = comb.mux bin %530, %c0_i3, %434 : i3
    %594 = comb.mux bin %533, %c0_i3, %436 : i3
    %595 = comb.mux bin %536, %c0_i3, %438 : i3
    %596 = comb.mux bin %539, %c0_i3, %440 : i3
    %597 = comb.mux bin %542, %c0_i3, %442 : i3
    %598 = comb.mux bin %545, %c0_i3, %444 : i3
    %599 = comb.mux bin %548, %c0_i3, %446 : i3
    %600 = comb.mux bin %551, %c0_i3, %448 : i3
    %601 = comb.mux bin %554, %c0_i3, %450 : i3
    %602 = comb.mux bin %557, %c0_i3, %452 : i3
    %603 = comb.mux bin %560, %c0_i3, %454 : i3
    %604 = comb.mux bin %563, %c0_i3, %456 : i3
    %605 = comb.mux bin %566, %c0_i3, %458 : i3
    %606 = comb.mux bin %569, %c0_i3, %460 : i3
    %607 = comb.mux bin %572, %c0_i3, %462 : i3
    %608 = comb.mux bin %575, %c0_i3, %464 : i3
    %609 = comb.mux bin %530, %c0_i3, %466 : i3
    %610 = comb.mux bin %533, %c0_i3, %468 : i3
    %611 = comb.mux bin %536, %c0_i3, %470 : i3
    %612 = comb.mux bin %539, %c0_i3, %472 : i3
    %613 = comb.mux bin %542, %c0_i3, %474 : i3
    %614 = comb.mux bin %545, %c0_i3, %476 : i3
    %615 = comb.mux bin %548, %c0_i3, %478 : i3
    %616 = comb.mux bin %551, %c0_i3, %480 : i3
    %617 = comb.mux bin %554, %c0_i3, %482 : i3
    %618 = comb.mux bin %557, %c0_i3, %484 : i3
    %619 = comb.mux bin %560, %c0_i3, %486 : i3
    %620 = comb.mux bin %563, %c0_i3, %488 : i3
    %621 = comb.mux bin %566, %c0_i3, %490 : i3
    %622 = comb.mux bin %569, %c0_i3, %492 : i3
    %623 = comb.mux bin %572, %c0_i3, %494 : i3
    %624 = comb.mux bin %575, %c0_i3, %496 : i3
    %625 = comb.mux bin %530, %c0_i10, %498 : i10
    %626 = comb.mux bin %533, %c0_i10, %500 : i10
    %627 = comb.mux bin %536, %c0_i10, %502 : i10
    %628 = comb.mux bin %539, %c0_i10, %504 : i10
    %629 = comb.mux bin %542, %c0_i10, %506 : i10
    %630 = comb.mux bin %545, %c0_i10, %508 : i10
    %631 = comb.mux bin %548, %c0_i10, %510 : i10
    %632 = comb.mux bin %551, %c0_i10, %512 : i10
    %633 = comb.mux bin %554, %c0_i10, %514 : i10
    %634 = comb.mux bin %557, %c0_i10, %516 : i10
    %635 = comb.mux bin %560, %c0_i10, %518 : i10
    %636 = comb.mux bin %563, %c0_i10, %520 : i10
    %637 = comb.mux bin %566, %c0_i10, %522 : i10
    %638 = comb.mux bin %569, %c0_i10, %524 : i10
    %639 = comb.mux bin %572, %c0_i10, %526 : i10
    %640 = comb.mux bin %575, %c0_i10, %528 : i10
    hw.output %28, %22 : i1, i10
  }
  hw.module private @LoopBranchPredictorColumn_3(%clock: i1, %reset: i1, %io_f2_req_idx: i37, %io_f3_req_fire: i1, %io_f3_pred_in: i1, %io_update_mispredict: i1, %io_update_repair: i1, %io_update_idx: i37, %io_update_meta_s_cnt: i10) -> (io_f3_pred: i1, io_f3_meta_s_cnt: i10) {
    %true = hw.constant true
    %c-1_i3 = hw.constant -1 : i3
    %c1_i3 = hw.constant 1 : i3
    %c1_i10 = hw.constant 1 : i10
    %c0_i3 = hw.constant 0 : i3
    %c-1_i4 = hw.constant -1 : i4
    %c0_i4 = hw.constant 0 : i4
    %c1_i4 = hw.constant 1 : i4
    %c2_i4 = hw.constant 2 : i4
    %c3_i4 = hw.constant 3 : i4
    %c4_i4 = hw.constant 4 : i4
    %c5_i4 = hw.constant 5 : i4
    %c6_i4 = hw.constant 6 : i4
    %c7_i4 = hw.constant 7 : i4
    %c-8_i4 = hw.constant -8 : i4
    %c-7_i4 = hw.constant -7 : i4
    %c-6_i4 = hw.constant -6 : i4
    %c-5_i4 = hw.constant -5 : i4
    %c-4_i4 = hw.constant -4 : i4
    %c-3_i4 = hw.constant -3 : i4
    %c-2_i4 = hw.constant -2 : i4
    %c0_i10 = hw.constant 0 : i10
    %doing_reset = seq.firreg %3 clock %clock reset sync %reset, %true : i1
    %reset_idx = seq.firreg %1 clock %clock reset sync %reset, %c0_i4 : i4
    %0 = comb.concat %c0_i3, %doing_reset : i3, i1
    %1 = comb.add %reset_idx, %0 {sv.namehint = "_reset_idx_T_1"} : i4
    %2 = comb.icmp bin ne %reset_idx, %c-1_i4 : i4
    %3 = comb.and %2, %doing_reset : i1
    %entries_0_tag = seq.firreg %625 clock %clock : i10
    %entries_0_conf = seq.firreg %609 clock %clock : i3
    %entries_0_age = seq.firreg %593 clock %clock : i3
    %entries_0_p_cnt = seq.firreg %577 clock %clock : i10
    %entries_0_s_cnt = seq.firreg %531 clock %clock : i10
    %entries_1_tag = seq.firreg %626 clock %clock : i10
    %entries_1_conf = seq.firreg %610 clock %clock : i3
    %entries_1_age = seq.firreg %594 clock %clock : i3
    %entries_1_p_cnt = seq.firreg %578 clock %clock : i10
    %entries_1_s_cnt = seq.firreg %534 clock %clock : i10
    %entries_2_tag = seq.firreg %627 clock %clock : i10
    %entries_2_conf = seq.firreg %611 clock %clock : i3
    %entries_2_age = seq.firreg %595 clock %clock : i3
    %entries_2_p_cnt = seq.firreg %579 clock %clock : i10
    %entries_2_s_cnt = seq.firreg %537 clock %clock : i10
    %entries_3_tag = seq.firreg %628 clock %clock : i10
    %entries_3_conf = seq.firreg %612 clock %clock : i3
    %entries_3_age = seq.firreg %596 clock %clock : i3
    %entries_3_p_cnt = seq.firreg %580 clock %clock : i10
    %entries_3_s_cnt = seq.firreg %540 clock %clock : i10
    %entries_4_tag = seq.firreg %629 clock %clock : i10
    %entries_4_conf = seq.firreg %613 clock %clock : i3
    %entries_4_age = seq.firreg %597 clock %clock : i3
    %entries_4_p_cnt = seq.firreg %581 clock %clock : i10
    %entries_4_s_cnt = seq.firreg %543 clock %clock : i10
    %entries_5_tag = seq.firreg %630 clock %clock : i10
    %entries_5_conf = seq.firreg %614 clock %clock : i3
    %entries_5_age = seq.firreg %598 clock %clock : i3
    %entries_5_p_cnt = seq.firreg %582 clock %clock : i10
    %entries_5_s_cnt = seq.firreg %546 clock %clock : i10
    %entries_6_tag = seq.firreg %631 clock %clock : i10
    %entries_6_conf = seq.firreg %615 clock %clock : i3
    %entries_6_age = seq.firreg %599 clock %clock : i3
    %entries_6_p_cnt = seq.firreg %583 clock %clock : i10
    %entries_6_s_cnt = seq.firreg %549 clock %clock : i10
    %entries_7_tag = seq.firreg %632 clock %clock : i10
    %entries_7_conf = seq.firreg %616 clock %clock : i3
    %entries_7_age = seq.firreg %600 clock %clock : i3
    %entries_7_p_cnt = seq.firreg %584 clock %clock : i10
    %entries_7_s_cnt = seq.firreg %552 clock %clock : i10
    %entries_8_tag = seq.firreg %633 clock %clock : i10
    %entries_8_conf = seq.firreg %617 clock %clock : i3
    %entries_8_age = seq.firreg %601 clock %clock : i3
    %entries_8_p_cnt = seq.firreg %585 clock %clock : i10
    %entries_8_s_cnt = seq.firreg %555 clock %clock : i10
    %entries_9_tag = seq.firreg %634 clock %clock : i10
    %entries_9_conf = seq.firreg %618 clock %clock : i3
    %entries_9_age = seq.firreg %602 clock %clock : i3
    %entries_9_p_cnt = seq.firreg %586 clock %clock : i10
    %entries_9_s_cnt = seq.firreg %558 clock %clock : i10
    %entries_10_tag = seq.firreg %635 clock %clock : i10
    %entries_10_conf = seq.firreg %619 clock %clock : i3
    %entries_10_age = seq.firreg %603 clock %clock : i3
    %entries_10_p_cnt = seq.firreg %587 clock %clock : i10
    %entries_10_s_cnt = seq.firreg %561 clock %clock : i10
    %entries_11_tag = seq.firreg %636 clock %clock : i10
    %entries_11_conf = seq.firreg %620 clock %clock : i3
    %entries_11_age = seq.firreg %604 clock %clock : i3
    %entries_11_p_cnt = seq.firreg %588 clock %clock : i10
    %entries_11_s_cnt = seq.firreg %564 clock %clock : i10
    %entries_12_tag = seq.firreg %637 clock %clock : i10
    %entries_12_conf = seq.firreg %621 clock %clock : i3
    %entries_12_age = seq.firreg %605 clock %clock : i3
    %entries_12_p_cnt = seq.firreg %589 clock %clock : i10
    %entries_12_s_cnt = seq.firreg %567 clock %clock : i10
    %entries_13_tag = seq.firreg %638 clock %clock : i10
    %entries_13_conf = seq.firreg %622 clock %clock : i3
    %entries_13_age = seq.firreg %606 clock %clock : i3
    %entries_13_p_cnt = seq.firreg %590 clock %clock : i10
    %entries_13_s_cnt = seq.firreg %570 clock %clock : i10
    %entries_14_tag = seq.firreg %639 clock %clock : i10
    %entries_14_conf = seq.firreg %623 clock %clock : i3
    %entries_14_age = seq.firreg %607 clock %clock : i3
    %entries_14_p_cnt = seq.firreg %591 clock %clock : i10
    %entries_14_s_cnt = seq.firreg %573 clock %clock : i10
    %entries_15_tag = seq.firreg %640 clock %clock : i10
    %entries_15_conf = seq.firreg %624 clock %clock : i3
    %entries_15_age = seq.firreg %608 clock %clock : i3
    %entries_15_p_cnt = seq.firreg %592 clock %clock : i10
    %entries_15_s_cnt = seq.firreg %576 clock %clock : i10
    %4 = comb.extract %io_f2_req_idx from 0 {sv.namehint = "_f2_entry_T_1"} : (i37) -> i4
    %5 = hw.array_create %entries_15_tag, %entries_14_tag, %entries_13_tag, %entries_12_tag, %entries_11_tag, %entries_10_tag, %entries_9_tag, %entries_8_tag, %entries_7_tag, %entries_6_tag, %entries_5_tag, %entries_4_tag, %entries_3_tag, %entries_2_tag, %entries_1_tag, %entries_0_tag : i10
    %6 = hw.array_get %5[%4] {sv.namehint = "f2_entry_tag"} : !hw.array<16xi10>, i4
    %7 = hw.array_create %entries_15_conf, %entries_14_conf, %entries_13_conf, %entries_12_conf, %entries_11_conf, %entries_10_conf, %entries_9_conf, %entries_8_conf, %entries_7_conf, %entries_6_conf, %entries_5_conf, %entries_4_conf, %entries_3_conf, %entries_2_conf, %entries_1_conf, %entries_0_conf : i3
    %8 = hw.array_get %7[%4] {sv.namehint = "f2_entry_conf"} : !hw.array<16xi3>, i4
    %9 = hw.array_create %entries_15_age, %entries_14_age, %entries_13_age, %entries_12_age, %entries_11_age, %entries_10_age, %entries_9_age, %entries_8_age, %entries_7_age, %entries_6_age, %entries_5_age, %entries_4_age, %entries_3_age, %entries_2_age, %entries_1_age, %entries_0_age : i3
    %10 = hw.array_get %9[%4] {sv.namehint = "f2_entry_age"} : !hw.array<16xi3>, i4
    %11 = hw.array_create %entries_15_p_cnt, %entries_14_p_cnt, %entries_13_p_cnt, %entries_12_p_cnt, %entries_11_p_cnt, %entries_10_p_cnt, %entries_9_p_cnt, %entries_8_p_cnt, %entries_7_p_cnt, %entries_6_p_cnt, %entries_5_p_cnt, %entries_4_p_cnt, %entries_3_p_cnt, %entries_2_p_cnt, %entries_1_p_cnt, %entries_0_p_cnt : i10
    %12 = hw.array_get %11[%4] {sv.namehint = "f2_entry_p_cnt"} : !hw.array<16xi10>, i4
    %13 = hw.array_create %entries_15_s_cnt, %entries_14_s_cnt, %entries_13_s_cnt, %entries_12_s_cnt, %entries_11_s_cnt, %entries_10_s_cnt, %entries_9_s_cnt, %entries_8_s_cnt, %entries_7_s_cnt, %entries_6_s_cnt, %entries_5_s_cnt, %entries_4_s_cnt, %entries_3_s_cnt, %entries_2_s_cnt, %entries_1_s_cnt, %entries_0_s_cnt : i10
    %14 = hw.array_get %13[%4] : !hw.array<16xi10>, i4
    %15 = comb.icmp bin eq %io_update_idx, %io_f2_req_idx {sv.namehint = "_T_3"} : i37
    %16 = comb.and bin %io_update_repair, %15 {sv.namehint = "_T_2"} : i1
    %17 = comb.and bin %io_update_mispredict, %15 {sv.namehint = "_T_4"} : i1
    %18 = comb.mux bin %17, %c0_i10, %14 : i10
    %19 = comb.mux bin %16, %io_update_meta_s_cnt, %18 {sv.namehint = "f2_entry_s_cnt"} : i10
    %f3_entry_tag = seq.firreg %6 clock %clock : i10
    %f3_entry_conf = seq.firreg %8 clock %clock : i3
    %f3_entry_age = seq.firreg %10 clock %clock : i3
    %f3_entry_p_cnt = seq.firreg %12 clock %clock : i10
    %f3_entry_s_cnt = seq.firreg %19 clock %clock : i10
    %f3_scnt_REG = seq.firreg %io_f2_req_idx clock %clock : i37
    %20 = comb.icmp bin eq %io_update_idx, %f3_scnt_REG {sv.namehint = "_f3_scnt_T"} : i37
    %21 = comb.and bin %io_update_repair, %20 {sv.namehint = "_f3_scnt_T_1"} : i1
    %22 = comb.mux bin %21, %io_update_meta_s_cnt, %f3_entry_s_cnt {sv.namehint = "f3_scnt"} : i10
    %23 = comb.extract %io_f2_req_idx from 4 {sv.namehint = "_f3_tag_T"} : (i37) -> i10
    %f3_tag = seq.firreg %23 clock %clock : i10
    %24 = comb.icmp bin eq %f3_entry_tag, %f3_tag {sv.namehint = "_T_5"} : i10
    %25 = comb.icmp bin eq %22, %f3_entry_p_cnt {sv.namehint = "_T_6"} : i10
    %26 = comb.icmp bin eq %f3_entry_conf, %c-1_i3 {sv.namehint = "_T_7"} : i3
    %27 = comb.and bin %24, %25, %26 : i1
    %28 = comb.xor %27, %io_f3_pred_in : i1
    %f4_fire = seq.firreg %io_f3_req_fire clock %clock : i1
    %f4_entry_tag = seq.firreg %f3_entry_tag clock %clock : i10
    %f4_entry_conf = seq.firreg %f3_entry_conf clock %clock : i3
    %f4_entry_age = seq.firreg %f3_entry_age clock %clock : i3
    %f4_entry_p_cnt = seq.firreg %f3_entry_p_cnt clock %clock : i10
    %f4_tag = seq.firreg %f3_tag clock %clock : i10
    %f4_scnt = seq.firreg %22 clock %clock : i10
    %f4_idx_REG = seq.firreg %io_f2_req_idx clock %clock : i37
    %f4_idx = seq.firreg %f4_idx_REG clock %clock : i37
    %29 = comb.icmp bin eq %f4_entry_tag, %f4_tag {sv.namehint = "_T_9"} : i10
    %30 = comb.icmp bin eq %f4_scnt, %f4_entry_p_cnt {sv.namehint = "_T_10"} : i10
    %31 = comb.icmp bin eq %f4_entry_conf, %c-1_i3 {sv.namehint = "_T_11"} : i3
    %32 = comb.and bin %30, %31 {sv.namehint = "_T_12"} : i1
    %33 = comb.extract %f4_idx from 0 {sv.namehint = "_T_14"} : (i37) -> i4
    %34 = comb.icmp bin eq %33, %c0_i4 : i4
    %35 = comb.mux bin %34, %c-1_i3, %entries_0_age : i3
    %36 = comb.icmp bin eq %33, %c1_i4 : i4
    %37 = comb.mux bin %36, %c-1_i3, %entries_1_age : i3
    %38 = comb.icmp bin eq %33, %c2_i4 : i4
    %39 = comb.mux bin %38, %c-1_i3, %entries_2_age : i3
    %40 = comb.icmp bin eq %33, %c3_i4 : i4
    %41 = comb.mux bin %40, %c-1_i3, %entries_3_age : i3
    %42 = comb.icmp bin eq %33, %c4_i4 : i4
    %43 = comb.mux bin %42, %c-1_i3, %entries_4_age : i3
    %44 = comb.icmp bin eq %33, %c5_i4 : i4
    %45 = comb.mux bin %44, %c-1_i3, %entries_5_age : i3
    %46 = comb.icmp bin eq %33, %c6_i4 : i4
    %47 = comb.mux bin %46, %c-1_i3, %entries_6_age : i3
    %48 = comb.icmp bin eq %33, %c7_i4 : i4
    %49 = comb.mux bin %48, %c-1_i3, %entries_7_age : i3
    %50 = comb.icmp bin eq %33, %c-8_i4 : i4
    %51 = comb.mux bin %50, %c-1_i3, %entries_8_age : i3
    %52 = comb.icmp bin eq %33, %c-7_i4 : i4
    %53 = comb.mux bin %52, %c-1_i3, %entries_9_age : i3
    %54 = comb.icmp bin eq %33, %c-6_i4 : i4
    %55 = comb.mux bin %54, %c-1_i3, %entries_10_age : i3
    %56 = comb.icmp bin eq %33, %c-5_i4 : i4
    %57 = comb.mux bin %56, %c-1_i3, %entries_11_age : i3
    %58 = comb.icmp bin eq %33, %c-4_i4 : i4
    %59 = comb.mux bin %58, %c-1_i3, %entries_12_age : i3
    %60 = comb.icmp bin eq %33, %c-3_i4 : i4
    %61 = comb.mux bin %60, %c-1_i3, %entries_13_age : i3
    %62 = comb.icmp bin eq %33, %c-2_i4 : i4
    %63 = comb.mux bin %62, %c-1_i3, %entries_14_age : i3
    %64 = comb.icmp bin eq %33, %c-1_i4 : i4
    %65 = comb.mux bin %64, %c-1_i3, %entries_15_age : i3
    %66 = comb.extract %f4_idx from 0 {sv.namehint = "_T_16"} : (i37) -> i4
    %67 = comb.icmp bin eq %66, %c0_i4 : i4
    %68 = comb.mux bin %67, %c0_i10, %entries_0_s_cnt : i10
    %69 = comb.icmp bin eq %66, %c1_i4 : i4
    %70 = comb.mux bin %69, %c0_i10, %entries_1_s_cnt : i10
    %71 = comb.icmp bin eq %66, %c2_i4 : i4
    %72 = comb.mux bin %71, %c0_i10, %entries_2_s_cnt : i10
    %73 = comb.icmp bin eq %66, %c3_i4 : i4
    %74 = comb.mux bin %73, %c0_i10, %entries_3_s_cnt : i10
    %75 = comb.icmp bin eq %66, %c4_i4 : i4
    %76 = comb.mux bin %75, %c0_i10, %entries_4_s_cnt : i10
    %77 = comb.icmp bin eq %66, %c5_i4 : i4
    %78 = comb.mux bin %77, %c0_i10, %entries_5_s_cnt : i10
    %79 = comb.icmp bin eq %66, %c6_i4 : i4
    %80 = comb.mux bin %79, %c0_i10, %entries_6_s_cnt : i10
    %81 = comb.icmp bin eq %66, %c7_i4 : i4
    %82 = comb.mux bin %81, %c0_i10, %entries_7_s_cnt : i10
    %83 = comb.icmp bin eq %66, %c-8_i4 : i4
    %84 = comb.mux bin %83, %c0_i10, %entries_8_s_cnt : i10
    %85 = comb.icmp bin eq %66, %c-7_i4 : i4
    %86 = comb.mux bin %85, %c0_i10, %entries_9_s_cnt : i10
    %87 = comb.icmp bin eq %66, %c-6_i4 : i4
    %88 = comb.mux bin %87, %c0_i10, %entries_10_s_cnt : i10
    %89 = comb.icmp bin eq %66, %c-5_i4 : i4
    %90 = comb.mux bin %89, %c0_i10, %entries_11_s_cnt : i10
    %91 = comb.icmp bin eq %66, %c-4_i4 : i4
    %92 = comb.mux bin %91, %c0_i10, %entries_12_s_cnt : i10
    %93 = comb.icmp bin eq %66, %c-3_i4 : i4
    %94 = comb.mux bin %93, %c0_i10, %entries_13_s_cnt : i10
    %95 = comb.icmp bin eq %66, %c-2_i4 : i4
    %96 = comb.mux bin %95, %c0_i10, %entries_14_s_cnt : i10
    %97 = comb.icmp bin eq %66, %c-1_i4 : i4
    %98 = comb.mux bin %97, %c0_i10, %entries_15_s_cnt : i10
    %99 = comb.extract %f4_idx from 0 {sv.namehint = "_T_18"} : (i37) -> i4
    %100 = comb.add %f4_scnt, %c1_i10 {sv.namehint = "_entries_s_cnt_T_1"} : i10
    %101 = comb.icmp bin eq %99, %c0_i4 : i4
    %102 = comb.mux bin %101, %100, %entries_0_s_cnt : i10
    %103 = comb.mux bin %32, %68, %102 : i10
    %104 = comb.and bin %f4_fire, %29 : i1
    %105 = comb.mux bin %104, %103, %entries_0_s_cnt : i10
    %106 = comb.icmp bin eq %99, %c1_i4 : i4
    %107 = comb.mux bin %106, %100, %entries_1_s_cnt : i10
    %108 = comb.mux bin %32, %70, %107 : i10
    %109 = comb.mux bin %104, %108, %entries_1_s_cnt : i10
    %110 = comb.icmp bin eq %99, %c2_i4 : i4
    %111 = comb.mux bin %110, %100, %entries_2_s_cnt : i10
    %112 = comb.mux bin %32, %72, %111 : i10
    %113 = comb.mux bin %104, %112, %entries_2_s_cnt : i10
    %114 = comb.icmp bin eq %99, %c3_i4 : i4
    %115 = comb.mux bin %114, %100, %entries_3_s_cnt : i10
    %116 = comb.mux bin %32, %74, %115 : i10
    %117 = comb.mux bin %104, %116, %entries_3_s_cnt : i10
    %118 = comb.icmp bin eq %99, %c4_i4 : i4
    %119 = comb.mux bin %118, %100, %entries_4_s_cnt : i10
    %120 = comb.mux bin %32, %76, %119 : i10
    %121 = comb.mux bin %104, %120, %entries_4_s_cnt : i10
    %122 = comb.icmp bin eq %99, %c5_i4 : i4
    %123 = comb.mux bin %122, %100, %entries_5_s_cnt : i10
    %124 = comb.mux bin %32, %78, %123 : i10
    %125 = comb.mux bin %104, %124, %entries_5_s_cnt : i10
    %126 = comb.icmp bin eq %99, %c6_i4 : i4
    %127 = comb.mux bin %126, %100, %entries_6_s_cnt : i10
    %128 = comb.mux bin %32, %80, %127 : i10
    %129 = comb.mux bin %104, %128, %entries_6_s_cnt : i10
    %130 = comb.icmp bin eq %99, %c7_i4 : i4
    %131 = comb.mux bin %130, %100, %entries_7_s_cnt : i10
    %132 = comb.mux bin %32, %82, %131 : i10
    %133 = comb.mux bin %104, %132, %entries_7_s_cnt : i10
    %134 = comb.icmp bin eq %99, %c-8_i4 : i4
    %135 = comb.mux bin %134, %100, %entries_8_s_cnt : i10
    %136 = comb.mux bin %32, %84, %135 : i10
    %137 = comb.mux bin %104, %136, %entries_8_s_cnt : i10
    %138 = comb.icmp bin eq %99, %c-7_i4 : i4
    %139 = comb.mux bin %138, %100, %entries_9_s_cnt : i10
    %140 = comb.mux bin %32, %86, %139 : i10
    %141 = comb.mux bin %104, %140, %entries_9_s_cnt : i10
    %142 = comb.icmp bin eq %99, %c-6_i4 : i4
    %143 = comb.mux bin %142, %100, %entries_10_s_cnt : i10
    %144 = comb.mux bin %32, %88, %143 : i10
    %145 = comb.mux bin %104, %144, %entries_10_s_cnt : i10
    %146 = comb.icmp bin eq %99, %c-5_i4 : i4
    %147 = comb.mux bin %146, %100, %entries_11_s_cnt : i10
    %148 = comb.mux bin %32, %90, %147 : i10
    %149 = comb.mux bin %104, %148, %entries_11_s_cnt : i10
    %150 = comb.icmp bin eq %99, %c-4_i4 : i4
    %151 = comb.mux bin %150, %100, %entries_12_s_cnt : i10
    %152 = comb.mux bin %32, %92, %151 : i10
    %153 = comb.mux bin %104, %152, %entries_12_s_cnt : i10
    %154 = comb.icmp bin eq %99, %c-3_i4 : i4
    %155 = comb.mux bin %154, %100, %entries_13_s_cnt : i10
    %156 = comb.mux bin %32, %94, %155 : i10
    %157 = comb.mux bin %104, %156, %entries_13_s_cnt : i10
    %158 = comb.icmp bin eq %99, %c-2_i4 : i4
    %159 = comb.mux bin %158, %100, %entries_14_s_cnt : i10
    %160 = comb.mux bin %32, %96, %159 : i10
    %161 = comb.mux bin %104, %160, %entries_14_s_cnt : i10
    %162 = comb.icmp bin eq %99, %c-1_i4 : i4
    %163 = comb.mux bin %162, %100, %entries_15_s_cnt : i10
    %164 = comb.mux bin %32, %98, %163 : i10
    %165 = comb.mux bin %104, %164, %entries_15_s_cnt : i10
    %166 = comb.extract %f4_idx from 0 {sv.namehint = "_T_20"} : (i37) -> i4
    %167 = comb.icmp bin eq %f4_entry_age, %c-1_i3 {sv.namehint = "_entries_age_T"} : i3
    %168 = comb.add %f4_entry_age, %c1_i3 {sv.namehint = "_entries_age_T_2"} : i3
    %169 = comb.mux bin %167, %c-1_i3, %168 {sv.namehint = "_entries_age_T_3"} : i3
    %170 = comb.icmp bin eq %166, %c0_i4 : i4
    %171 = comb.mux bin %170, %169, %entries_0_age : i3
    %172 = comb.mux bin %32, %35, %171 : i3
    %173 = comb.mux bin %104, %172, %entries_0_age : i3
    %174 = comb.icmp bin eq %166, %c1_i4 : i4
    %175 = comb.mux bin %174, %169, %entries_1_age : i3
    %176 = comb.mux bin %32, %37, %175 : i3
    %177 = comb.mux bin %104, %176, %entries_1_age : i3
    %178 = comb.icmp bin eq %166, %c2_i4 : i4
    %179 = comb.mux bin %178, %169, %entries_2_age : i3
    %180 = comb.mux bin %32, %39, %179 : i3
    %181 = comb.mux bin %104, %180, %entries_2_age : i3
    %182 = comb.icmp bin eq %166, %c3_i4 : i4
    %183 = comb.mux bin %182, %169, %entries_3_age : i3
    %184 = comb.mux bin %32, %41, %183 : i3
    %185 = comb.mux bin %104, %184, %entries_3_age : i3
    %186 = comb.icmp bin eq %166, %c4_i4 : i4
    %187 = comb.mux bin %186, %169, %entries_4_age : i3
    %188 = comb.mux bin %32, %43, %187 : i3
    %189 = comb.mux bin %104, %188, %entries_4_age : i3
    %190 = comb.icmp bin eq %166, %c5_i4 : i4
    %191 = comb.mux bin %190, %169, %entries_5_age : i3
    %192 = comb.mux bin %32, %45, %191 : i3
    %193 = comb.mux bin %104, %192, %entries_5_age : i3
    %194 = comb.icmp bin eq %166, %c6_i4 : i4
    %195 = comb.mux bin %194, %169, %entries_6_age : i3
    %196 = comb.mux bin %32, %47, %195 : i3
    %197 = comb.mux bin %104, %196, %entries_6_age : i3
    %198 = comb.icmp bin eq %166, %c7_i4 : i4
    %199 = comb.mux bin %198, %169, %entries_7_age : i3
    %200 = comb.mux bin %32, %49, %199 : i3
    %201 = comb.mux bin %104, %200, %entries_7_age : i3
    %202 = comb.icmp bin eq %166, %c-8_i4 : i4
    %203 = comb.mux bin %202, %169, %entries_8_age : i3
    %204 = comb.mux bin %32, %51, %203 : i3
    %205 = comb.mux bin %104, %204, %entries_8_age : i3
    %206 = comb.icmp bin eq %166, %c-7_i4 : i4
    %207 = comb.mux bin %206, %169, %entries_9_age : i3
    %208 = comb.mux bin %32, %53, %207 : i3
    %209 = comb.mux bin %104, %208, %entries_9_age : i3
    %210 = comb.icmp bin eq %166, %c-6_i4 : i4
    %211 = comb.mux bin %210, %169, %entries_10_age : i3
    %212 = comb.mux bin %32, %55, %211 : i3
    %213 = comb.mux bin %104, %212, %entries_10_age : i3
    %214 = comb.icmp bin eq %166, %c-5_i4 : i4
    %215 = comb.mux bin %214, %169, %entries_11_age : i3
    %216 = comb.mux bin %32, %57, %215 : i3
    %217 = comb.mux bin %104, %216, %entries_11_age : i3
    %218 = comb.icmp bin eq %166, %c-4_i4 : i4
    %219 = comb.mux bin %218, %169, %entries_12_age : i3
    %220 = comb.mux bin %32, %59, %219 : i3
    %221 = comb.mux bin %104, %220, %entries_12_age : i3
    %222 = comb.icmp bin eq %166, %c-3_i4 : i4
    %223 = comb.mux bin %222, %169, %entries_13_age : i3
    %224 = comb.mux bin %32, %61, %223 : i3
    %225 = comb.mux bin %104, %224, %entries_13_age : i3
    %226 = comb.icmp bin eq %166, %c-2_i4 : i4
    %227 = comb.mux bin %226, %169, %entries_14_age : i3
    %228 = comb.mux bin %32, %63, %227 : i3
    %229 = comb.mux bin %104, %228, %entries_14_age : i3
    %230 = comb.icmp bin eq %166, %c-1_i4 : i4
    %231 = comb.mux bin %230, %169, %entries_15_age : i3
    %232 = comb.mux bin %32, %65, %231 : i3
    %233 = comb.mux bin %104, %232, %entries_15_age : i3
    %234 = comb.extract %io_update_idx from 0 {sv.namehint = "_entry_T_1"} : (i37) -> i4
    %235 = comb.extract %io_update_idx from 4 {sv.namehint = "tag"} : (i37) -> i10
    %236 = hw.array_get %5[%234] : !hw.array<16xi10>, i4
    %237 = hw.array_get %7[%234] : !hw.array<16xi3>, i4
    %238 = hw.array_get %9[%234] : !hw.array<16xi3>, i4
    %239 = hw.array_get %11[%234] : !hw.array<16xi10>, i4
    %240 = hw.array_get %13[%234] : !hw.array<16xi10>, i4
    %241 = comb.icmp bin eq %236, %235 {sv.namehint = "tag_match"} : i10
    %242 = comb.icmp bin eq %239, %io_update_meta_s_cnt {sv.namehint = "ctr_match"} : i10
    %243 = comb.xor bin %doing_reset, %true {sv.namehint = "_T_57"} : i1
    %244 = comb.and bin %io_update_mispredict, %243 {sv.namehint = "_T_22"} : i1
    %245 = comb.icmp bin eq %237, %c-1_i3 {sv.namehint = "_T_25"} : i3
    %246 = comb.and bin %245, %241 {sv.namehint = "_T_24"} : i1
    %247 = comb.xor bin %241, %true {sv.namehint = "_T_53"} : i1
    %248 = comb.and bin %245, %247 {sv.namehint = "_T_27"} : i1
    %249 = comb.icmp bin ne %237, %c0_i3 {sv.namehint = "_T_40"} : i3
    %250 = comb.and bin %249, %241, %242 {sv.namehint = "_T_30"} : i1
    %251 = comb.add %237, %c1_i3 {sv.namehint = "_wentry_conf_T_1"} : i3
    %252 = comb.xor bin %242, %true {sv.namehint = "_T_50"} : i1
    %253 = comb.and bin %249, %241, %252 {sv.namehint = "_T_34"} : i1
    %254 = comb.icmp bin eq %238, %c0_i3 {sv.namehint = "_T_38"} : i3
    %255 = comb.and bin %249, %247, %254 {sv.namehint = "_T_39"} : i1
    %256 = comb.icmp bin ne %238, %c0_i3 {sv.namehint = "_T_43"} : i3
    %257 = comb.and bin %249, %247, %256 {sv.namehint = "_T_44"} : i1
    %258 = comb.add %238, %c-1_i3 {sv.namehint = "_wentry_age_T_1"} : i3
    %259 = comb.icmp bin eq %237, %c0_i3 {sv.namehint = "_T_52"} : i3
    %260 = comb.and bin %259, %241, %242 {sv.namehint = "_T_47"} : i1
    %261 = comb.and bin %259, %241, %252 {sv.namehint = "_T_51"} : i1
    %262 = comb.and bin %259, %247 {sv.namehint = "_T_54"} : i1
    %263 = comb.xor %262, %true : i1
    %264 = comb.or %257, %260, %261, %263 : i1
    %265 = comb.xor %264, %true : i1
    %266 = comb.or %255, %265 : i1
    %267 = comb.xor %266, %true : i1
    %268 = comb.xor %244, %true : i1
    %269 = comb.or %268, %246, %248, %250, %253, %267 : i1
    %270 = comb.mux bin %269, %236, %235 {sv.namehint = "wentry_tag"} : i10
    %271 = comb.xor %262, %true : i1
    %272 = comb.or %261, %271 : i1
    %273 = comb.xor %272, %true : i1
    %274 = comb.or %260, %273 : i1
    %275 = comb.xor %274, %true : i1
    %276 = comb.or %257, %275 : i1
    %277 = comb.xor %276, %true : i1
    %278 = comb.or %255, %277 : i1
    %279 = comb.mux bin %278, %c1_i3, %237 : i3
    %280 = comb.mux bin %253, %c0_i3, %279 : i3
    %281 = comb.mux bin %250, %251, %280 : i3
    %282 = comb.mux bin %248, %237, %281 : i3
    %283 = comb.mux bin %246, %c0_i3, %282 : i3
    %284 = comb.mux bin %244, %283, %237 {sv.namehint = "wentry_conf"} : i3
    %285 = comb.or bin %261, %262 : i1
    %286 = comb.or bin %260, %285 : i1
    %287 = comb.mux bin %286, %c-1_i3, %238 : i3
    %288 = comb.mux bin %257, %258, %287 : i3
    %289 = comb.or bin %253, %255 : i1
    %290 = comb.or bin %250, %289 : i1
    %291 = comb.xor %244, %true : i1
    %292 = comb.or %291, %246, %248, %290 : i1
    %293 = comb.mux bin %292, %238, %288 {sv.namehint = "wentry_age"} : i3
    %294 = comb.xor %286, %true : i1
    %295 = comb.or %257, %294 : i1
    %296 = comb.xor %295, %true : i1
    %297 = comb.or %290, %296 : i1
    %298 = comb.xor %297, %true : i1
    %299 = comb.or %248, %298 : i1
    %300 = comb.xor %299, %true : i1
    %301 = comb.or %246, %300 : i1
    %302 = comb.mux bin %301, %c0_i10, %240 : i10
    %303 = comb.xor %285, %true : i1
    %304 = comb.or %257, %260, %303 : i1
    %305 = comb.xor %304, %true : i1
    %306 = comb.or %289, %305 : i1
    %307 = comb.xor %306, %true : i1
    %308 = comb.xor %244, %true : i1
    %309 = comb.or %308, %246, %248, %250, %307 : i1
    %310 = comb.mux bin %309, %239, %io_update_meta_s_cnt {sv.namehint = "wentry_p_cnt"} : i10
    %311 = comb.extract %io_update_idx from 0 {sv.namehint = "_T_56"} : (i37) -> i4
    %312 = comb.icmp bin eq %311, %c0_i4 : i4
    %313 = comb.icmp bin eq %311, %c1_i4 : i4
    %314 = comb.icmp bin eq %311, %c2_i4 : i4
    %315 = comb.icmp bin eq %311, %c3_i4 : i4
    %316 = comb.icmp bin eq %311, %c4_i4 : i4
    %317 = comb.icmp bin eq %311, %c5_i4 : i4
    %318 = comb.icmp bin eq %311, %c6_i4 : i4
    %319 = comb.icmp bin eq %311, %c7_i4 : i4
    %320 = comb.icmp bin eq %311, %c-8_i4 : i4
    %321 = comb.icmp bin eq %311, %c-7_i4 : i4
    %322 = comb.icmp bin eq %311, %c-6_i4 : i4
    %323 = comb.icmp bin eq %311, %c-5_i4 : i4
    %324 = comb.icmp bin eq %311, %c-4_i4 : i4
    %325 = comb.icmp bin eq %311, %c-3_i4 : i4
    %326 = comb.icmp bin eq %311, %c-2_i4 : i4
    %327 = comb.icmp bin eq %311, %c-1_i4 : i4
    %328 = comb.and bin %io_update_repair, %243 {sv.namehint = "_T_58"} : i1
    %329 = comb.icmp bin eq %io_update_idx, %f4_idx {sv.namehint = "_T_59"} : i37
    %330 = comb.and bin %f4_fire, %329 {sv.namehint = "_T_60"} : i1
    %331 = comb.xor bin %330, %true {sv.namehint = "_T_61"} : i1
    %332 = comb.and bin %241, %331 {sv.namehint = "_T_62"} : i1
    %333 = comb.and bin %328, %332 : i1
    %334 = comb.mux bin %333, %io_update_meta_s_cnt, %240 : i10
    %335 = comb.mux bin %244, %302, %334 {sv.namehint = "wentry_s_cnt"} : i10
    %336 = comb.extract %io_update_idx from 0 {sv.namehint = "_T_64"} : (i37) -> i4
    %337 = comb.icmp bin eq %336, %c0_i4 : i4
    %338 = comb.and bin %328, %332, %337 : i1
    %339 = comb.mux %244, %312, %338 : i1
    %340 = comb.mux bin %339, %335, %105 : i10
    %341 = comb.icmp bin eq %336, %c1_i4 : i4
    %342 = comb.and bin %328, %332, %341 : i1
    %343 = comb.mux %244, %313, %342 : i1
    %344 = comb.mux bin %343, %335, %109 : i10
    %345 = comb.icmp bin eq %336, %c2_i4 : i4
    %346 = comb.and bin %328, %332, %345 : i1
    %347 = comb.mux %244, %314, %346 : i1
    %348 = comb.mux bin %347, %335, %113 : i10
    %349 = comb.icmp bin eq %336, %c3_i4 : i4
    %350 = comb.and bin %328, %332, %349 : i1
    %351 = comb.mux %244, %315, %350 : i1
    %352 = comb.mux bin %351, %335, %117 : i10
    %353 = comb.icmp bin eq %336, %c4_i4 : i4
    %354 = comb.and bin %328, %332, %353 : i1
    %355 = comb.mux %244, %316, %354 : i1
    %356 = comb.mux bin %355, %335, %121 : i10
    %357 = comb.icmp bin eq %336, %c5_i4 : i4
    %358 = comb.and bin %328, %332, %357 : i1
    %359 = comb.mux %244, %317, %358 : i1
    %360 = comb.mux bin %359, %335, %125 : i10
    %361 = comb.icmp bin eq %336, %c6_i4 : i4
    %362 = comb.and bin %328, %332, %361 : i1
    %363 = comb.mux %244, %318, %362 : i1
    %364 = comb.mux bin %363, %335, %129 : i10
    %365 = comb.icmp bin eq %336, %c7_i4 : i4
    %366 = comb.and bin %328, %332, %365 : i1
    %367 = comb.mux %244, %319, %366 : i1
    %368 = comb.mux bin %367, %335, %133 : i10
    %369 = comb.icmp bin eq %336, %c-8_i4 : i4
    %370 = comb.and bin %328, %332, %369 : i1
    %371 = comb.mux %244, %320, %370 : i1
    %372 = comb.mux bin %371, %335, %137 : i10
    %373 = comb.icmp bin eq %336, %c-7_i4 : i4
    %374 = comb.and bin %328, %332, %373 : i1
    %375 = comb.mux %244, %321, %374 : i1
    %376 = comb.mux bin %375, %335, %141 : i10
    %377 = comb.icmp bin eq %336, %c-6_i4 : i4
    %378 = comb.and bin %328, %332, %377 : i1
    %379 = comb.mux %244, %322, %378 : i1
    %380 = comb.mux bin %379, %335, %145 : i10
    %381 = comb.icmp bin eq %336, %c-5_i4 : i4
    %382 = comb.and bin %328, %332, %381 : i1
    %383 = comb.mux %244, %323, %382 : i1
    %384 = comb.mux bin %383, %335, %149 : i10
    %385 = comb.icmp bin eq %336, %c-4_i4 : i4
    %386 = comb.and bin %328, %332, %385 : i1
    %387 = comb.mux %244, %324, %386 : i1
    %388 = comb.mux bin %387, %335, %153 : i10
    %389 = comb.icmp bin eq %336, %c-3_i4 : i4
    %390 = comb.and bin %328, %332, %389 : i1
    %391 = comb.mux %244, %325, %390 : i1
    %392 = comb.mux bin %391, %335, %157 : i10
    %393 = comb.icmp bin eq %336, %c-2_i4 : i4
    %394 = comb.and bin %328, %332, %393 : i1
    %395 = comb.mux %244, %326, %394 : i1
    %396 = comb.mux bin %395, %335, %161 : i10
    %397 = comb.icmp bin eq %336, %c-1_i4 : i4
    %398 = comb.and bin %328, %332, %397 : i1
    %399 = comb.mux %244, %327, %398 : i1
    %400 = comb.mux bin %399, %335, %165 : i10
    %401 = comb.mux %244, %312, %338 : i1
    %402 = comb.mux bin %401, %310, %entries_0_p_cnt : i10
    %403 = comb.mux %244, %313, %342 : i1
    %404 = comb.mux bin %403, %310, %entries_1_p_cnt : i10
    %405 = comb.mux %244, %314, %346 : i1
    %406 = comb.mux bin %405, %310, %entries_2_p_cnt : i10
    %407 = comb.mux %244, %315, %350 : i1
    %408 = comb.mux bin %407, %310, %entries_3_p_cnt : i10
    %409 = comb.mux %244, %316, %354 : i1
    %410 = comb.mux bin %409, %310, %entries_4_p_cnt : i10
    %411 = comb.mux %244, %317, %358 : i1
    %412 = comb.mux bin %411, %310, %entries_5_p_cnt : i10
    %413 = comb.mux %244, %318, %362 : i1
    %414 = comb.mux bin %413, %310, %entries_6_p_cnt : i10
    %415 = comb.mux %244, %319, %366 : i1
    %416 = comb.mux bin %415, %310, %entries_7_p_cnt : i10
    %417 = comb.mux %244, %320, %370 : i1
    %418 = comb.mux bin %417, %310, %entries_8_p_cnt : i10
    %419 = comb.mux %244, %321, %374 : i1
    %420 = comb.mux bin %419, %310, %entries_9_p_cnt : i10
    %421 = comb.mux %244, %322, %378 : i1
    %422 = comb.mux bin %421, %310, %entries_10_p_cnt : i10
    %423 = comb.mux %244, %323, %382 : i1
    %424 = comb.mux bin %423, %310, %entries_11_p_cnt : i10
    %425 = comb.mux %244, %324, %386 : i1
    %426 = comb.mux bin %425, %310, %entries_12_p_cnt : i10
    %427 = comb.mux %244, %325, %390 : i1
    %428 = comb.mux bin %427, %310, %entries_13_p_cnt : i10
    %429 = comb.mux %244, %326, %394 : i1
    %430 = comb.mux bin %429, %310, %entries_14_p_cnt : i10
    %431 = comb.mux %244, %327, %398 : i1
    %432 = comb.mux bin %431, %310, %entries_15_p_cnt : i10
    %433 = comb.mux %244, %312, %338 : i1
    %434 = comb.mux bin %433, %293, %173 : i3
    %435 = comb.mux %244, %313, %342 : i1
    %436 = comb.mux bin %435, %293, %177 : i3
    %437 = comb.mux %244, %314, %346 : i1
    %438 = comb.mux bin %437, %293, %181 : i3
    %439 = comb.mux %244, %315, %350 : i1
    %440 = comb.mux bin %439, %293, %185 : i3
    %441 = comb.mux %244, %316, %354 : i1
    %442 = comb.mux bin %441, %293, %189 : i3
    %443 = comb.mux %244, %317, %358 : i1
    %444 = comb.mux bin %443, %293, %193 : i3
    %445 = comb.mux %244, %318, %362 : i1
    %446 = comb.mux bin %445, %293, %197 : i3
    %447 = comb.mux %244, %319, %366 : i1
    %448 = comb.mux bin %447, %293, %201 : i3
    %449 = comb.mux %244, %320, %370 : i1
    %450 = comb.mux bin %449, %293, %205 : i3
    %451 = comb.mux %244, %321, %374 : i1
    %452 = comb.mux bin %451, %293, %209 : i3
    %453 = comb.mux %244, %322, %378 : i1
    %454 = comb.mux bin %453, %293, %213 : i3
    %455 = comb.mux %244, %323, %382 : i1
    %456 = comb.mux bin %455, %293, %217 : i3
    %457 = comb.mux %244, %324, %386 : i1
    %458 = comb.mux bin %457, %293, %221 : i3
    %459 = comb.mux %244, %325, %390 : i1
    %460 = comb.mux bin %459, %293, %225 : i3
    %461 = comb.mux %244, %326, %394 : i1
    %462 = comb.mux bin %461, %293, %229 : i3
    %463 = comb.mux %244, %327, %398 : i1
    %464 = comb.mux bin %463, %293, %233 : i3
    %465 = comb.mux %244, %312, %338 : i1
    %466 = comb.mux bin %465, %284, %entries_0_conf : i3
    %467 = comb.mux %244, %313, %342 : i1
    %468 = comb.mux bin %467, %284, %entries_1_conf : i3
    %469 = comb.mux %244, %314, %346 : i1
    %470 = comb.mux bin %469, %284, %entries_2_conf : i3
    %471 = comb.mux %244, %315, %350 : i1
    %472 = comb.mux bin %471, %284, %entries_3_conf : i3
    %473 = comb.mux %244, %316, %354 : i1
    %474 = comb.mux bin %473, %284, %entries_4_conf : i3
    %475 = comb.mux %244, %317, %358 : i1
    %476 = comb.mux bin %475, %284, %entries_5_conf : i3
    %477 = comb.mux %244, %318, %362 : i1
    %478 = comb.mux bin %477, %284, %entries_6_conf : i3
    %479 = comb.mux %244, %319, %366 : i1
    %480 = comb.mux bin %479, %284, %entries_7_conf : i3
    %481 = comb.mux %244, %320, %370 : i1
    %482 = comb.mux bin %481, %284, %entries_8_conf : i3
    %483 = comb.mux %244, %321, %374 : i1
    %484 = comb.mux bin %483, %284, %entries_9_conf : i3
    %485 = comb.mux %244, %322, %378 : i1
    %486 = comb.mux bin %485, %284, %entries_10_conf : i3
    %487 = comb.mux %244, %323, %382 : i1
    %488 = comb.mux bin %487, %284, %entries_11_conf : i3
    %489 = comb.mux %244, %324, %386 : i1
    %490 = comb.mux bin %489, %284, %entries_12_conf : i3
    %491 = comb.mux %244, %325, %390 : i1
    %492 = comb.mux bin %491, %284, %entries_13_conf : i3
    %493 = comb.mux %244, %326, %394 : i1
    %494 = comb.mux bin %493, %284, %entries_14_conf : i3
    %495 = comb.mux %244, %327, %398 : i1
    %496 = comb.mux bin %495, %284, %entries_15_conf : i3
    %497 = comb.mux %244, %312, %338 : i1
    %498 = comb.mux bin %497, %270, %entries_0_tag : i10
    %499 = comb.mux %244, %313, %342 : i1
    %500 = comb.mux bin %499, %270, %entries_1_tag : i10
    %501 = comb.mux %244, %314, %346 : i1
    %502 = comb.mux bin %501, %270, %entries_2_tag : i10
    %503 = comb.mux %244, %315, %350 : i1
    %504 = comb.mux bin %503, %270, %entries_3_tag : i10
    %505 = comb.mux %244, %316, %354 : i1
    %506 = comb.mux bin %505, %270, %entries_4_tag : i10
    %507 = comb.mux %244, %317, %358 : i1
    %508 = comb.mux bin %507, %270, %entries_5_tag : i10
    %509 = comb.mux %244, %318, %362 : i1
    %510 = comb.mux bin %509, %270, %entries_6_tag : i10
    %511 = comb.mux %244, %319, %366 : i1
    %512 = comb.mux bin %511, %270, %entries_7_tag : i10
    %513 = comb.mux %244, %320, %370 : i1
    %514 = comb.mux bin %513, %270, %entries_8_tag : i10
    %515 = comb.mux %244, %321, %374 : i1
    %516 = comb.mux bin %515, %270, %entries_9_tag : i10
    %517 = comb.mux %244, %322, %378 : i1
    %518 = comb.mux bin %517, %270, %entries_10_tag : i10
    %519 = comb.mux %244, %323, %382 : i1
    %520 = comb.mux bin %519, %270, %entries_11_tag : i10
    %521 = comb.mux %244, %324, %386 : i1
    %522 = comb.mux bin %521, %270, %entries_12_tag : i10
    %523 = comb.mux %244, %325, %390 : i1
    %524 = comb.mux bin %523, %270, %entries_13_tag : i10
    %525 = comb.mux %244, %326, %394 : i1
    %526 = comb.mux bin %525, %270, %entries_14_tag : i10
    %527 = comb.mux %244, %327, %398 : i1
    %528 = comb.mux bin %527, %270, %entries_15_tag : i10
    %529 = comb.icmp bin eq %reset_idx, %c0_i4 : i4
    %530 = comb.and bin %doing_reset, %529 : i1
    %531 = comb.mux bin %530, %c0_i10, %340 : i10
    %532 = comb.icmp bin eq %reset_idx, %c1_i4 : i4
    %533 = comb.and bin %doing_reset, %532 : i1
    %534 = comb.mux bin %533, %c0_i10, %344 : i10
    %535 = comb.icmp bin eq %reset_idx, %c2_i4 : i4
    %536 = comb.and bin %doing_reset, %535 : i1
    %537 = comb.mux bin %536, %c0_i10, %348 : i10
    %538 = comb.icmp bin eq %reset_idx, %c3_i4 : i4
    %539 = comb.and bin %doing_reset, %538 : i1
    %540 = comb.mux bin %539, %c0_i10, %352 : i10
    %541 = comb.icmp bin eq %reset_idx, %c4_i4 : i4
    %542 = comb.and bin %doing_reset, %541 : i1
    %543 = comb.mux bin %542, %c0_i10, %356 : i10
    %544 = comb.icmp bin eq %reset_idx, %c5_i4 : i4
    %545 = comb.and bin %doing_reset, %544 : i1
    %546 = comb.mux bin %545, %c0_i10, %360 : i10
    %547 = comb.icmp bin eq %reset_idx, %c6_i4 : i4
    %548 = comb.and bin %doing_reset, %547 : i1
    %549 = comb.mux bin %548, %c0_i10, %364 : i10
    %550 = comb.icmp bin eq %reset_idx, %c7_i4 : i4
    %551 = comb.and bin %doing_reset, %550 : i1
    %552 = comb.mux bin %551, %c0_i10, %368 : i10
    %553 = comb.icmp bin eq %reset_idx, %c-8_i4 : i4
    %554 = comb.and bin %doing_reset, %553 : i1
    %555 = comb.mux bin %554, %c0_i10, %372 : i10
    %556 = comb.icmp bin eq %reset_idx, %c-7_i4 : i4
    %557 = comb.and bin %doing_reset, %556 : i1
    %558 = comb.mux bin %557, %c0_i10, %376 : i10
    %559 = comb.icmp bin eq %reset_idx, %c-6_i4 : i4
    %560 = comb.and bin %doing_reset, %559 : i1
    %561 = comb.mux bin %560, %c0_i10, %380 : i10
    %562 = comb.icmp bin eq %reset_idx, %c-5_i4 : i4
    %563 = comb.and bin %doing_reset, %562 : i1
    %564 = comb.mux bin %563, %c0_i10, %384 : i10
    %565 = comb.icmp bin eq %reset_idx, %c-4_i4 : i4
    %566 = comb.and bin %doing_reset, %565 : i1
    %567 = comb.mux bin %566, %c0_i10, %388 : i10
    %568 = comb.icmp bin eq %reset_idx, %c-3_i4 : i4
    %569 = comb.and bin %doing_reset, %568 : i1
    %570 = comb.mux bin %569, %c0_i10, %392 : i10
    %571 = comb.icmp bin eq %reset_idx, %c-2_i4 : i4
    %572 = comb.and bin %doing_reset, %571 : i1
    %573 = comb.mux bin %572, %c0_i10, %396 : i10
    %574 = comb.icmp bin eq %reset_idx, %c-1_i4 : i4
    %575 = comb.and bin %doing_reset, %574 : i1
    %576 = comb.mux bin %575, %c0_i10, %400 : i10
    %577 = comb.mux bin %530, %c0_i10, %402 : i10
    %578 = comb.mux bin %533, %c0_i10, %404 : i10
    %579 = comb.mux bin %536, %c0_i10, %406 : i10
    %580 = comb.mux bin %539, %c0_i10, %408 : i10
    %581 = comb.mux bin %542, %c0_i10, %410 : i10
    %582 = comb.mux bin %545, %c0_i10, %412 : i10
    %583 = comb.mux bin %548, %c0_i10, %414 : i10
    %584 = comb.mux bin %551, %c0_i10, %416 : i10
    %585 = comb.mux bin %554, %c0_i10, %418 : i10
    %586 = comb.mux bin %557, %c0_i10, %420 : i10
    %587 = comb.mux bin %560, %c0_i10, %422 : i10
    %588 = comb.mux bin %563, %c0_i10, %424 : i10
    %589 = comb.mux bin %566, %c0_i10, %426 : i10
    %590 = comb.mux bin %569, %c0_i10, %428 : i10
    %591 = comb.mux bin %572, %c0_i10, %430 : i10
    %592 = comb.mux bin %575, %c0_i10, %432 : i10
    %593 = comb.mux bin %530, %c0_i3, %434 : i3
    %594 = comb.mux bin %533, %c0_i3, %436 : i3
    %595 = comb.mux bin %536, %c0_i3, %438 : i3
    %596 = comb.mux bin %539, %c0_i3, %440 : i3
    %597 = comb.mux bin %542, %c0_i3, %442 : i3
    %598 = comb.mux bin %545, %c0_i3, %444 : i3
    %599 = comb.mux bin %548, %c0_i3, %446 : i3
    %600 = comb.mux bin %551, %c0_i3, %448 : i3
    %601 = comb.mux bin %554, %c0_i3, %450 : i3
    %602 = comb.mux bin %557, %c0_i3, %452 : i3
    %603 = comb.mux bin %560, %c0_i3, %454 : i3
    %604 = comb.mux bin %563, %c0_i3, %456 : i3
    %605 = comb.mux bin %566, %c0_i3, %458 : i3
    %606 = comb.mux bin %569, %c0_i3, %460 : i3
    %607 = comb.mux bin %572, %c0_i3, %462 : i3
    %608 = comb.mux bin %575, %c0_i3, %464 : i3
    %609 = comb.mux bin %530, %c0_i3, %466 : i3
    %610 = comb.mux bin %533, %c0_i3, %468 : i3
    %611 = comb.mux bin %536, %c0_i3, %470 : i3
    %612 = comb.mux bin %539, %c0_i3, %472 : i3
    %613 = comb.mux bin %542, %c0_i3, %474 : i3
    %614 = comb.mux bin %545, %c0_i3, %476 : i3
    %615 = comb.mux bin %548, %c0_i3, %478 : i3
    %616 = comb.mux bin %551, %c0_i3, %480 : i3
    %617 = comb.mux bin %554, %c0_i3, %482 : i3
    %618 = comb.mux bin %557, %c0_i3, %484 : i3
    %619 = comb.mux bin %560, %c0_i3, %486 : i3
    %620 = comb.mux bin %563, %c0_i3, %488 : i3
    %621 = comb.mux bin %566, %c0_i3, %490 : i3
    %622 = comb.mux bin %569, %c0_i3, %492 : i3
    %623 = comb.mux bin %572, %c0_i3, %494 : i3
    %624 = comb.mux bin %575, %c0_i3, %496 : i3
    %625 = comb.mux bin %530, %c0_i10, %498 : i10
    %626 = comb.mux bin %533, %c0_i10, %500 : i10
    %627 = comb.mux bin %536, %c0_i10, %502 : i10
    %628 = comb.mux bin %539, %c0_i10, %504 : i10
    %629 = comb.mux bin %542, %c0_i10, %506 : i10
    %630 = comb.mux bin %545, %c0_i10, %508 : i10
    %631 = comb.mux bin %548, %c0_i10, %510 : i10
    %632 = comb.mux bin %551, %c0_i10, %512 : i10
    %633 = comb.mux bin %554, %c0_i10, %514 : i10
    %634 = comb.mux bin %557, %c0_i10, %516 : i10
    %635 = comb.mux bin %560, %c0_i10, %518 : i10
    %636 = comb.mux bin %563, %c0_i10, %520 : i10
    %637 = comb.mux bin %566, %c0_i10, %522 : i10
    %638 = comb.mux bin %569, %c0_i10, %524 : i10
    %639 = comb.mux bin %572, %c0_i10, %526 : i10
    %640 = comb.mux bin %575, %c0_i10, %528 : i10
    hw.output %28, %22 : i1, i10
  }
  hw.module @LoopBranchPredictorBank(%clock: i1, %reset: i1, %io_f0_valid: i1, %io_f0_pc: i40, %io_f0_mask: i4, %io_resp_in_0_f1_0_taken: i1, %io_resp_in_0_f1_0_is_br: i1, %io_resp_in_0_f1_0_is_jal: i1, %io_resp_in_0_f1_0_predicted_pc_valid: i1, %io_resp_in_0_f1_0_predicted_pc_bits: i40, %io_resp_in_0_f1_1_taken: i1, %io_resp_in_0_f1_1_is_br: i1, %io_resp_in_0_f1_1_is_jal: i1, %io_resp_in_0_f1_1_predicted_pc_valid: i1, %io_resp_in_0_f1_1_predicted_pc_bits: i40, %io_resp_in_0_f1_2_taken: i1, %io_resp_in_0_f1_2_is_br: i1, %io_resp_in_0_f1_2_is_jal: i1, %io_resp_in_0_f1_2_predicted_pc_valid: i1, %io_resp_in_0_f1_2_predicted_pc_bits: i40, %io_resp_in_0_f1_3_taken: i1, %io_resp_in_0_f1_3_is_br: i1, %io_resp_in_0_f1_3_is_jal: i1, %io_resp_in_0_f1_3_predicted_pc_valid: i1, %io_resp_in_0_f1_3_predicted_pc_bits: i40, %io_resp_in_0_f2_0_taken: i1, %io_resp_in_0_f2_0_is_br: i1, %io_resp_in_0_f2_0_is_jal: i1, %io_resp_in_0_f2_0_predicted_pc_valid: i1, %io_resp_in_0_f2_0_predicted_pc_bits: i40, %io_resp_in_0_f2_1_taken: i1, %io_resp_in_0_f2_1_is_br: i1, %io_resp_in_0_f2_1_is_jal: i1, %io_resp_in_0_f2_1_predicted_pc_valid: i1, %io_resp_in_0_f2_1_predicted_pc_bits: i40, %io_resp_in_0_f2_2_taken: i1, %io_resp_in_0_f2_2_is_br: i1, %io_resp_in_0_f2_2_is_jal: i1, %io_resp_in_0_f2_2_predicted_pc_valid: i1, %io_resp_in_0_f2_2_predicted_pc_bits: i40, %io_resp_in_0_f2_3_taken: i1, %io_resp_in_0_f2_3_is_br: i1, %io_resp_in_0_f2_3_is_jal: i1, %io_resp_in_0_f2_3_predicted_pc_valid: i1, %io_resp_in_0_f2_3_predicted_pc_bits: i40, %io_resp_in_0_f3_0_taken: i1, %io_resp_in_0_f3_0_is_br: i1, %io_resp_in_0_f3_0_is_jal: i1, %io_resp_in_0_f3_0_predicted_pc_valid: i1, %io_resp_in_0_f3_0_predicted_pc_bits: i40, %io_resp_in_0_f3_1_taken: i1, %io_resp_in_0_f3_1_is_br: i1, %io_resp_in_0_f3_1_is_jal: i1, %io_resp_in_0_f3_1_predicted_pc_valid: i1, %io_resp_in_0_f3_1_predicted_pc_bits: i40, %io_resp_in_0_f3_2_taken: i1, %io_resp_in_0_f3_2_is_br: i1, %io_resp_in_0_f3_2_is_jal: i1, %io_resp_in_0_f3_2_predicted_pc_valid: i1, %io_resp_in_0_f3_2_predicted_pc_bits: i40, %io_resp_in_0_f3_3_taken: i1, %io_resp_in_0_f3_3_is_br: i1, %io_resp_in_0_f3_3_is_jal: i1, %io_resp_in_0_f3_3_predicted_pc_valid: i1, %io_resp_in_0_f3_3_predicted_pc_bits: i40, %io_f3_fire: i1, %io_update_valid: i1, %io_update_bits_is_mispredict_update: i1, %io_update_bits_is_repair_update: i1, %io_update_bits_pc: i40, %io_update_bits_br_mask: i4, %io_update_bits_cfi_mispredicted: i1, %io_update_bits_meta: i120) -> (io_resp_f1_0_taken: i1, io_resp_f1_0_is_br: i1, io_resp_f1_0_is_jal: i1, io_resp_f1_0_predicted_pc_valid: i1, io_resp_f1_0_predicted_pc_bits: i40, io_resp_f1_1_taken: i1, io_resp_f1_1_is_br: i1, io_resp_f1_1_is_jal: i1, io_resp_f1_1_predicted_pc_valid: i1, io_resp_f1_1_predicted_pc_bits: i40, io_resp_f1_2_taken: i1, io_resp_f1_2_is_br: i1, io_resp_f1_2_is_jal: i1, io_resp_f1_2_predicted_pc_valid: i1, io_resp_f1_2_predicted_pc_bits: i40, io_resp_f1_3_taken: i1, io_resp_f1_3_is_br: i1, io_resp_f1_3_is_jal: i1, io_resp_f1_3_predicted_pc_valid: i1, io_resp_f1_3_predicted_pc_bits: i40, io_resp_f2_0_taken: i1, io_resp_f2_0_is_br: i1, io_resp_f2_0_is_jal: i1, io_resp_f2_0_predicted_pc_valid: i1, io_resp_f2_0_predicted_pc_bits: i40, io_resp_f2_1_taken: i1, io_resp_f2_1_is_br: i1, io_resp_f2_1_is_jal: i1, io_resp_f2_1_predicted_pc_valid: i1, io_resp_f2_1_predicted_pc_bits: i40, io_resp_f2_2_taken: i1, io_resp_f2_2_is_br: i1, io_resp_f2_2_is_jal: i1, io_resp_f2_2_predicted_pc_valid: i1, io_resp_f2_2_predicted_pc_bits: i40, io_resp_f2_3_taken: i1, io_resp_f2_3_is_br: i1, io_resp_f2_3_is_jal: i1, io_resp_f2_3_predicted_pc_valid: i1, io_resp_f2_3_predicted_pc_bits: i40, io_resp_f3_0_taken: i1, io_resp_f3_0_is_br: i1, io_resp_f3_0_is_jal: i1, io_resp_f3_0_predicted_pc_valid: i1, io_resp_f3_0_predicted_pc_bits: i40, io_resp_f3_1_taken: i1, io_resp_f3_1_is_br: i1, io_resp_f3_1_is_jal: i1, io_resp_f3_1_predicted_pc_valid: i1, io_resp_f3_1_predicted_pc_bits: i40, io_resp_f3_2_taken: i1, io_resp_f3_2_is_br: i1, io_resp_f3_2_is_jal: i1, io_resp_f3_2_predicted_pc_valid: i1, io_resp_f3_2_predicted_pc_bits: i40, io_resp_f3_3_taken: i1, io_resp_f3_3_is_br: i1, io_resp_f3_3_is_jal: i1, io_resp_f3_3_predicted_pc_valid: i1, io_resp_f3_3_predicted_pc_bits: i40, io_f3_meta: i120) {
    %c0_i80 = hw.constant 0 : i80
    %0 = comb.extract %io_f0_pc from 3 {sv.namehint = "s0_idx"} : (i40) -> i37
    %s1_idx = seq.firreg %0 clock %clock : i37
    %s2_idx = seq.firreg %s1_idx clock %clock : i37
    %s1_valid = seq.firreg %io_f0_valid clock %clock : i1
    %s2_valid = seq.firreg %s1_valid clock %clock : i1
    %s3_valid = seq.firreg %s2_valid clock %clock : i1
    %s1_mask = seq.firreg %io_f0_mask clock %clock : i4
    %s2_mask = seq.firreg %s1_mask clock %clock : i4
    %s3_mask = seq.firreg %s2_mask clock %clock : i4
    %1 = comb.extract %io_update_bits_pc from 3 {sv.namehint = "s0_update_idx"} : (i40) -> i37
    %s1_update_valid = seq.firreg %io_update_valid clock %clock : i1
    %s1_update_bits_is_mispredict_update = seq.firreg %io_update_bits_is_mispredict_update clock %clock : i1
    %s1_update_bits_is_repair_update = seq.firreg %io_update_bits_is_repair_update clock %clock : i1
    %s1_update_bits_br_mask = seq.firreg %io_update_bits_br_mask clock %clock : i4
    %s1_update_bits_cfi_mispredicted = seq.firreg %io_update_bits_cfi_mispredicted clock %clock : i1
    %s1_update_bits_meta = seq.firreg %io_update_bits_meta clock %clock : i120
    %s1_update_idx = seq.firreg %1 clock %clock : i37
    %columns_0.io_f3_pred, %columns_0.io_f3_meta_s_cnt = hw.instance "columns_0" @LoopBranchPredictorColumn(clock: %clock: i1, reset: %reset: i1, io_f2_req_idx: %s2_idx: i37, io_f3_req_fire: %8: i1, io_f3_pred_in: %io_resp_in_0_f3_0_taken: i1, io_update_mispredict: %10: i1, io_update_repair: %11: i1, io_update_idx: %s1_update_idx: i37, io_update_meta_s_cnt: %2: i10) -> (io_f3_pred: i1, io_f3_meta_s_cnt: i10) {sv.namehint = "f3_meta_0_s_cnt"}
    %columns_1.io_f3_pred, %columns_1.io_f3_meta_s_cnt = hw.instance "columns_1" @LoopBranchPredictorColumn_1(clock: %clock: i1, reset: %reset: i1, io_f2_req_idx: %s2_idx: i37, io_f3_req_fire: %14: i1, io_f3_pred_in: %io_resp_in_0_f3_1_taken: i1, io_update_mispredict: %16: i1, io_update_repair: %17: i1, io_update_idx: %s1_update_idx: i37, io_update_meta_s_cnt: %3: i10) -> (io_f3_pred: i1, io_f3_meta_s_cnt: i10) {sv.namehint = "f3_meta_1_s_cnt"}
    %columns_2.io_f3_pred, %columns_2.io_f3_meta_s_cnt = hw.instance "columns_2" @LoopBranchPredictorColumn_2(clock: %clock: i1, reset: %reset: i1, io_f2_req_idx: %s2_idx: i37, io_f3_req_fire: %20: i1, io_f3_pred_in: %io_resp_in_0_f3_2_taken: i1, io_update_mispredict: %22: i1, io_update_repair: %23: i1, io_update_idx: %s1_update_idx: i37, io_update_meta_s_cnt: %4: i10) -> (io_f3_pred: i1, io_f3_meta_s_cnt: i10) {sv.namehint = "f3_meta_2_s_cnt"}
    %columns_3.io_f3_pred, %columns_3.io_f3_meta_s_cnt = hw.instance "columns_3" @LoopBranchPredictorColumn_3(clock: %clock: i1, reset: %reset: i1, io_f2_req_idx: %s2_idx: i37, io_f3_req_fire: %26: i1, io_f3_pred_in: %io_resp_in_0_f3_3_taken: i1, io_update_mispredict: %28: i1, io_update_repair: %29: i1, io_update_idx: %s1_update_idx: i37, io_update_meta_s_cnt: %5: i10) -> (io_f3_pred: i1, io_f3_meta_s_cnt: i10) {sv.namehint = "f3_meta_3_s_cnt"}
    %2 = comb.extract %s1_update_bits_meta from 0 {sv.namehint = "update_meta_0_s_cnt"} : (i120) -> i10
    %3 = comb.extract %s1_update_bits_meta from 10 {sv.namehint = "update_meta_1_s_cnt"} : (i120) -> i10
    %4 = comb.extract %s1_update_bits_meta from 20 {sv.namehint = "update_meta_2_s_cnt"} : (i120) -> i10
    %5 = comb.extract %s1_update_bits_meta from 30 {sv.namehint = "update_meta_3_s_cnt"} : (i120) -> i10
    %6 = comb.extract %s3_mask from 0 {sv.namehint = "_columns_0_io_f3_req_fire_T"} : (i4) -> i1
    %7 = comb.and bin %io_resp_in_0_f2_0_predicted_pc_valid, %io_resp_in_0_f2_0_is_br {sv.namehint = "_columns_0_io_f3_req_fire_T_3"} : i1
    %columns_0_io_f3_req_fire_REG = seq.firreg %7 clock %clock : i1
    %8 = comb.and bin %s3_valid, %6, %io_f3_fire, %columns_0_io_f3_req_fire_REG {sv.namehint = "_columns_0_io_f3_req_fire_T_4"} : i1
    %9 = comb.extract %s1_update_bits_br_mask from 0 {sv.namehint = "_columns_0_io_update_repair_T"} : (i4) -> i1
    %10 = comb.and bin %s1_update_valid, %9, %s1_update_bits_is_mispredict_update, %s1_update_bits_cfi_mispredicted {sv.namehint = "_columns_0_io_update_mispredict_T_3"} : i1
    %11 = comb.and bin %s1_update_valid, %9, %s1_update_bits_is_repair_update {sv.namehint = "_columns_0_io_update_repair_T_2"} : i1
    %12 = comb.extract %s3_mask from 1 {sv.namehint = "_columns_1_io_f3_req_fire_T"} : (i4) -> i1
    %13 = comb.and bin %io_resp_in_0_f2_1_predicted_pc_valid, %io_resp_in_0_f2_1_is_br {sv.namehint = "_columns_1_io_f3_req_fire_T_3"} : i1
    %columns_1_io_f3_req_fire_REG = seq.firreg %13 clock %clock : i1
    %14 = comb.and bin %s3_valid, %12, %io_f3_fire, %columns_1_io_f3_req_fire_REG {sv.namehint = "_columns_1_io_f3_req_fire_T_4"} : i1
    %15 = comb.extract %s1_update_bits_br_mask from 1 {sv.namehint = "_columns_1_io_update_repair_T"} : (i4) -> i1
    %16 = comb.and bin %s1_update_valid, %15, %s1_update_bits_is_mispredict_update, %s1_update_bits_cfi_mispredicted {sv.namehint = "_columns_1_io_update_mispredict_T_3"} : i1
    %17 = comb.and bin %s1_update_valid, %15, %s1_update_bits_is_repair_update {sv.namehint = "_columns_1_io_update_repair_T_2"} : i1
    %18 = comb.extract %s3_mask from 2 {sv.namehint = "_columns_2_io_f3_req_fire_T"} : (i4) -> i1
    %19 = comb.and bin %io_resp_in_0_f2_2_predicted_pc_valid, %io_resp_in_0_f2_2_is_br {sv.namehint = "_columns_2_io_f3_req_fire_T_3"} : i1
    %columns_2_io_f3_req_fire_REG = seq.firreg %19 clock %clock : i1
    %20 = comb.and bin %s3_valid, %18, %io_f3_fire, %columns_2_io_f3_req_fire_REG {sv.namehint = "_columns_2_io_f3_req_fire_T_4"} : i1
    %21 = comb.extract %s1_update_bits_br_mask from 2 {sv.namehint = "_columns_2_io_update_repair_T"} : (i4) -> i1
    %22 = comb.and bin %s1_update_valid, %21, %s1_update_bits_is_mispredict_update, %s1_update_bits_cfi_mispredicted {sv.namehint = "_columns_2_io_update_mispredict_T_3"} : i1
    %23 = comb.and bin %s1_update_valid, %21, %s1_update_bits_is_repair_update {sv.namehint = "_columns_2_io_update_repair_T_2"} : i1
    %24 = comb.extract %s3_mask from 3 {sv.namehint = "_columns_3_io_f3_req_fire_T"} : (i4) -> i1
    %25 = comb.and bin %io_resp_in_0_f2_3_predicted_pc_valid, %io_resp_in_0_f2_3_is_br {sv.namehint = "_columns_3_io_f3_req_fire_T_3"} : i1
    %columns_3_io_f3_req_fire_REG = seq.firreg %25 clock %clock : i1
    %26 = comb.and bin %s3_valid, %24, %io_f3_fire, %columns_3_io_f3_req_fire_REG {sv.namehint = "_columns_3_io_f3_req_fire_T_4"} : i1
    %27 = comb.extract %s1_update_bits_br_mask from 3 {sv.namehint = "_columns_3_io_update_repair_T"} : (i4) -> i1
    %28 = comb.and bin %s1_update_valid, %27, %s1_update_bits_is_mispredict_update, %s1_update_bits_cfi_mispredicted {sv.namehint = "_columns_3_io_update_mispredict_T_3"} : i1
    %29 = comb.and bin %s1_update_valid, %27, %s1_update_bits_is_repair_update {sv.namehint = "_columns_3_io_update_repair_T_2"} : i1
    %30 = comb.concat %c0_i80, %columns_3.io_f3_meta_s_cnt, %columns_2.io_f3_meta_s_cnt, %columns_1.io_f3_meta_s_cnt, %columns_0.io_f3_meta_s_cnt : i80, i10, i10, i10, i10
    hw.output %io_resp_in_0_f1_0_taken, %io_resp_in_0_f1_0_is_br, %io_resp_in_0_f1_0_is_jal, %io_resp_in_0_f1_0_predicted_pc_valid, %io_resp_in_0_f1_0_predicted_pc_bits, %io_resp_in_0_f1_1_taken, %io_resp_in_0_f1_1_is_br, %io_resp_in_0_f1_1_is_jal, %io_resp_in_0_f1_1_predicted_pc_valid, %io_resp_in_0_f1_1_predicted_pc_bits, %io_resp_in_0_f1_2_taken, %io_resp_in_0_f1_2_is_br, %io_resp_in_0_f1_2_is_jal, %io_resp_in_0_f1_2_predicted_pc_valid, %io_resp_in_0_f1_2_predicted_pc_bits, %io_resp_in_0_f1_3_taken, %io_resp_in_0_f1_3_is_br, %io_resp_in_0_f1_3_is_jal, %io_resp_in_0_f1_3_predicted_pc_valid, %io_resp_in_0_f1_3_predicted_pc_bits, %io_resp_in_0_f2_0_taken, %io_resp_in_0_f2_0_is_br, %io_resp_in_0_f2_0_is_jal, %io_resp_in_0_f2_0_predicted_pc_valid, %io_resp_in_0_f2_0_predicted_pc_bits, %io_resp_in_0_f2_1_taken, %io_resp_in_0_f2_1_is_br, %io_resp_in_0_f2_1_is_jal, %io_resp_in_0_f2_1_predicted_pc_valid, %io_resp_in_0_f2_1_predicted_pc_bits, %io_resp_in_0_f2_2_taken, %io_resp_in_0_f2_2_is_br, %io_resp_in_0_f2_2_is_jal, %io_resp_in_0_f2_2_predicted_pc_valid, %io_resp_in_0_f2_2_predicted_pc_bits, %io_resp_in_0_f2_3_taken, %io_resp_in_0_f2_3_is_br, %io_resp_in_0_f2_3_is_jal, %io_resp_in_0_f2_3_predicted_pc_valid, %io_resp_in_0_f2_3_predicted_pc_bits, %columns_0.io_f3_pred, %io_resp_in_0_f3_0_is_br, %io_resp_in_0_f3_0_is_jal, %io_resp_in_0_f3_0_predicted_pc_valid, %io_resp_in_0_f3_0_predicted_pc_bits, %columns_1.io_f3_pred, %io_resp_in_0_f3_1_is_br, %io_resp_in_0_f3_1_is_jal, %io_resp_in_0_f3_1_predicted_pc_valid, %io_resp_in_0_f3_1_predicted_pc_bits, %columns_2.io_f3_pred, %io_resp_in_0_f3_2_is_br, %io_resp_in_0_f3_2_is_jal, %io_resp_in_0_f3_2_predicted_pc_valid, %io_resp_in_0_f3_2_predicted_pc_bits, %columns_3.io_f3_pred, %io_resp_in_0_f3_3_is_br, %io_resp_in_0_f3_3_is_jal, %io_resp_in_0_f3_3_predicted_pc_valid, %io_resp_in_0_f3_3_predicted_pc_bits, %30 : i1, i1, i1, i1, i40, i1, i1, i1, i1, i40, i1, i1, i1, i1, i40, i1, i1, i1, i1, i40, i1, i1, i1, i1, i40, i1, i1, i1, i1, i40, i1, i1, i1, i1, i40, i1, i1, i1, i1, i40, i1, i1, i1, i1, i40, i1, i1, i1, i1, i40, i1, i1, i1, i1, i40, i1, i1, i1, i1, i40, i120
  }
}
