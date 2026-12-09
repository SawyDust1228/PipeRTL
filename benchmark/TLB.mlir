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
  hw.module private @DelayN_19(%clock: i1, %io_in_valid: i1, %io_in_bits_rs1: i1, %io_in_bits_rs2: i1, %io_in_bits_addr: i39, %io_in_bits_asid: i16, %io_in_bits_flushPipe: i1) -> (io_out_valid: i1, io_out_bits_rs1: i1, io_out_bits_rs2: i1, io_out_bits_addr: i39, io_out_bits_asid: i16, io_out_bits_flushPipe: i1) {
    %REG_valid = seq.firreg %io_in_valid clock %clock : i1
    %REG_bits_rs1 = seq.firreg %io_in_bits_rs1 clock %clock : i1
    %REG_bits_rs2 = seq.firreg %io_in_bits_rs2 clock %clock : i1
    %REG_bits_addr = seq.firreg %io_in_bits_addr clock %clock : i39
    %REG_bits_asid = seq.firreg %io_in_bits_asid clock %clock : i16
    %REG_bits_flushPipe = seq.firreg %io_in_bits_flushPipe clock %clock : i1
    %REG_1_valid = seq.firreg %REG_valid clock %clock : i1
    %REG_1_bits_rs1 = seq.firreg %REG_bits_rs1 clock %clock : i1
    %REG_1_bits_rs2 = seq.firreg %REG_bits_rs2 clock %clock : i1
    %REG_1_bits_addr = seq.firreg %REG_bits_addr clock %clock : i39
    %REG_1_bits_asid = seq.firreg %REG_bits_asid clock %clock : i16
    %REG_1_bits_flushPipe = seq.firreg %REG_bits_flushPipe clock %clock : i1
    hw.output %REG_1_valid, %REG_1_bits_rs1, %REG_1_bits_rs2, %REG_1_bits_addr, %REG_1_bits_asid, %REG_1_bits_flushPipe : i1, i1, i1, i39, i16, i1
  }
  hw.module private @DelayN_20(%clock: i1, %io_in_mode: i4, %io_in_asid: i16) -> (io_out_mode: i4, io_out_asid: i16) {
    %REG_mode = seq.firreg %io_in_mode clock %clock : i4
    %REG_asid = seq.firreg %io_in_asid clock %clock : i16
    %REG_1_mode = seq.firreg %REG_mode clock %clock : i4
    %REG_1_asid = seq.firreg %REG_asid clock %clock : i16
    hw.output %REG_1_mode, %REG_1_asid : i4, i16
  }
  hw.module private @DelayN_21(%clock: i1, %io_in: i1) -> (io_out: i1) {
    %REG = seq.firreg %io_in clock %clock : i1
    %REG_1 = seq.firreg %REG clock %clock : i1
    hw.output %REG_1 : i1
  }
  hw.module private @DelayN_22(%clock: i1, %io_in: i1) -> (io_out: i1) {
    %REG = seq.firreg %io_in clock %clock : i1
    %REG_1 = seq.firreg %REG clock %clock : i1
    hw.output %REG_1 : i1
  }
  hw.module private @TLBFA(%clock: i1, %reset: i1, %io_sfence_valid: i1, %io_sfence_bits_rs1: i1, %io_sfence_bits_rs2: i1, %io_sfence_bits_addr: i39, %io_sfence_bits_asid: i16, %io_csr_satp_asid: i16, %io_r_req_0_valid: i1, %io_r_req_0_bits_vpn: i27, %io_r_req_1_valid: i1, %io_r_req_1_bits_vpn: i27, %io_r_req_2_valid: i1, %io_r_req_2_bits_vpn: i27, %io_r_req_3_valid: i1, %io_r_req_3_bits_vpn: i27, %io_w_valid: i1, %io_w_bits_wayIdx: i2, %io_w_bits_data_entry_tag: i24, %io_w_bits_data_entry_perm_d: i1, %io_w_bits_data_entry_perm_a: i1, %io_w_bits_data_entry_perm_g: i1, %io_w_bits_data_entry_perm_u: i1, %io_w_bits_data_entry_perm_x: i1, %io_w_bits_data_entry_perm_w: i1, %io_w_bits_data_entry_perm_r: i1, %io_w_bits_data_entry_level: i2, %io_w_bits_data_entry_ppn: i21, %io_w_bits_data_ppn_low_0: i3, %io_w_bits_data_ppn_low_1: i3, %io_w_bits_data_ppn_low_2: i3, %io_w_bits_data_ppn_low_3: i3, %io_w_bits_data_ppn_low_4: i3, %io_w_bits_data_ppn_low_5: i3, %io_w_bits_data_ppn_low_6: i3, %io_w_bits_data_ppn_low_7: i3, %io_w_bits_data_valididx_0: i1, %io_w_bits_data_valididx_1: i1, %io_w_bits_data_valididx_2: i1, %io_w_bits_data_valididx_3: i1, %io_w_bits_data_valididx_4: i1, %io_w_bits_data_valididx_5: i1, %io_w_bits_data_valididx_6: i1, %io_w_bits_data_valididx_7: i1, %io_w_bits_data_pf: i1, %io_w_bits_data_af: i1) -> (io_r_resp_0_bits_hit: i1, io_r_resp_0_bits_ppn_0: i24, io_r_resp_0_bits_perm_0_pf: i1, io_r_resp_0_bits_perm_0_af: i1, io_r_resp_0_bits_perm_0_a: i1, io_r_resp_0_bits_perm_0_u: i1, io_r_resp_0_bits_perm_0_x: i1, io_r_resp_1_bits_hit: i1, io_r_resp_1_bits_ppn_0: i24, io_r_resp_1_bits_perm_0_pf: i1, io_r_resp_1_bits_perm_0_af: i1, io_r_resp_1_bits_perm_0_a: i1, io_r_resp_1_bits_perm_0_u: i1, io_r_resp_1_bits_perm_0_x: i1, io_r_resp_2_bits_hit: i1, io_r_resp_2_bits_ppn_0: i24, io_r_resp_2_bits_perm_0_pf: i1, io_r_resp_2_bits_perm_0_af: i1, io_r_resp_2_bits_perm_0_a: i1, io_r_resp_2_bits_perm_0_u: i1, io_r_resp_2_bits_perm_0_x: i1, io_r_resp_3_bits_hit: i1, io_r_resp_3_bits_ppn_0: i24, io_r_resp_3_bits_perm_0_pf: i1, io_r_resp_3_bits_perm_0_af: i1, io_r_resp_3_bits_perm_0_a: i1, io_r_resp_3_bits_perm_0_u: i1, io_r_resp_3_bits_perm_0_x: i1, io_access_0_touch_ways_valid: i1, io_access_0_touch_ways_bits: i2, io_access_1_touch_ways_valid: i1, io_access_1_touch_ways_bits: i2, io_access_2_touch_ways_valid: i1, io_access_2_touch_ways_bits: i2, io_access_3_touch_ways_valid: i1, io_access_3_touch_ways_bits: i2) {
    %true = hw.constant true
    %false = hw.constant false
    %c0_i2 = hw.constant 0 : i2
    %c1_i4 = hw.constant 1 : i4
    %c0_i4 = hw.constant 0 : i4
    %c-1_i2 = hw.constant -1 : i2
    %c-2_i2 = hw.constant -2 : i2
    %c0_i24 = hw.constant 0 : i24
    %c1_i2 = hw.constant 1 : i2
    %v_0 = seq.firreg %770 clock %clock reset async %reset, %false : i1
    %v_1 = seq.firreg %777 clock %clock reset async %reset, %false : i1
    %v_2 = seq.firreg %784 clock %clock reset async %reset, %false : i1
    %v_3 = seq.firreg %791 clock %clock reset async %reset, %false : i1
    %entries_0_tag = seq.firreg %554 clock %clock : i24
    %entries_0_asid = seq.firreg %558 clock %clock : i16
    %entries_0_level = seq.firreg %568 clock %clock : i2
    %entries_0_ppn = seq.firreg %572 clock %clock : i21
    %entries_0_perm_pf = seq.firreg %576 clock %clock : i1
    %entries_0_perm_af = seq.firreg %580 clock %clock : i1
    %entries_0_perm_d = seq.firreg %584 clock %clock : i1
    %entries_0_perm_a = seq.firreg %588 clock %clock : i1
    %entries_0_perm_g = seq.firreg %592 clock %clock : i1
    %entries_0_perm_u = seq.firreg %596 clock %clock : i1
    %entries_0_perm_x = seq.firreg %600 clock %clock : i1
    %entries_0_perm_w = seq.firreg %604 clock %clock : i1
    %entries_0_perm_r = seq.firreg %608 clock %clock : i1
    %entries_0_valididx_0 = seq.firreg %644 clock %clock : i1
    %entries_0_valididx_1 = seq.firreg %645 clock %clock : i1
    %entries_0_valididx_2 = seq.firreg %646 clock %clock : i1
    %entries_0_valididx_3 = seq.firreg %647 clock %clock : i1
    %entries_0_valididx_4 = seq.firreg %648 clock %clock : i1
    %entries_0_valididx_5 = seq.firreg %649 clock %clock : i1
    %entries_0_valididx_6 = seq.firreg %650 clock %clock : i1
    %entries_0_valididx_7 = seq.firreg %651 clock %clock : i1
    %entries_0_ppn_low_0 = seq.firreg %612 clock %clock : i3
    %entries_0_ppn_low_1 = seq.firreg %613 clock %clock : i3
    %entries_0_ppn_low_2 = seq.firreg %614 clock %clock : i3
    %entries_0_ppn_low_3 = seq.firreg %615 clock %clock : i3
    %entries_0_ppn_low_4 = seq.firreg %616 clock %clock : i3
    %entries_0_ppn_low_5 = seq.firreg %617 clock %clock : i3
    %entries_0_ppn_low_6 = seq.firreg %618 clock %clock : i3
    %entries_0_ppn_low_7 = seq.firreg %619 clock %clock : i3
    %entries_1_tag = seq.firreg %555 clock %clock : i24
    %entries_1_asid = seq.firreg %559 clock %clock : i16
    %entries_1_level = seq.firreg %569 clock %clock : i2
    %entries_1_ppn = seq.firreg %573 clock %clock : i21
    %entries_1_perm_pf = seq.firreg %577 clock %clock : i1
    %entries_1_perm_af = seq.firreg %581 clock %clock : i1
    %entries_1_perm_d = seq.firreg %585 clock %clock : i1
    %entries_1_perm_a = seq.firreg %589 clock %clock : i1
    %entries_1_perm_g = seq.firreg %593 clock %clock : i1
    %entries_1_perm_u = seq.firreg %597 clock %clock : i1
    %entries_1_perm_x = seq.firreg %601 clock %clock : i1
    %entries_1_perm_w = seq.firreg %605 clock %clock : i1
    %entries_1_perm_r = seq.firreg %609 clock %clock : i1
    %entries_1_valididx_0 = seq.firreg %652 clock %clock : i1
    %entries_1_valididx_1 = seq.firreg %653 clock %clock : i1
    %entries_1_valididx_2 = seq.firreg %654 clock %clock : i1
    %entries_1_valididx_3 = seq.firreg %655 clock %clock : i1
    %entries_1_valididx_4 = seq.firreg %656 clock %clock : i1
    %entries_1_valididx_5 = seq.firreg %657 clock %clock : i1
    %entries_1_valididx_6 = seq.firreg %658 clock %clock : i1
    %entries_1_valididx_7 = seq.firreg %659 clock %clock : i1
    %entries_1_ppn_low_0 = seq.firreg %620 clock %clock : i3
    %entries_1_ppn_low_1 = seq.firreg %621 clock %clock : i3
    %entries_1_ppn_low_2 = seq.firreg %622 clock %clock : i3
    %entries_1_ppn_low_3 = seq.firreg %623 clock %clock : i3
    %entries_1_ppn_low_4 = seq.firreg %624 clock %clock : i3
    %entries_1_ppn_low_5 = seq.firreg %625 clock %clock : i3
    %entries_1_ppn_low_6 = seq.firreg %626 clock %clock : i3
    %entries_1_ppn_low_7 = seq.firreg %627 clock %clock : i3
    %entries_2_tag = seq.firreg %556 clock %clock : i24
    %entries_2_asid = seq.firreg %560 clock %clock : i16
    %entries_2_level = seq.firreg %570 clock %clock : i2
    %entries_2_ppn = seq.firreg %574 clock %clock : i21
    %entries_2_perm_pf = seq.firreg %578 clock %clock : i1
    %entries_2_perm_af = seq.firreg %582 clock %clock : i1
    %entries_2_perm_d = seq.firreg %586 clock %clock : i1
    %entries_2_perm_a = seq.firreg %590 clock %clock : i1
    %entries_2_perm_g = seq.firreg %594 clock %clock : i1
    %entries_2_perm_u = seq.firreg %598 clock %clock : i1
    %entries_2_perm_x = seq.firreg %602 clock %clock : i1
    %entries_2_perm_w = seq.firreg %606 clock %clock : i1
    %entries_2_perm_r = seq.firreg %610 clock %clock : i1
    %entries_2_valididx_0 = seq.firreg %660 clock %clock : i1
    %entries_2_valididx_1 = seq.firreg %661 clock %clock : i1
    %entries_2_valididx_2 = seq.firreg %662 clock %clock : i1
    %entries_2_valididx_3 = seq.firreg %663 clock %clock : i1
    %entries_2_valididx_4 = seq.firreg %664 clock %clock : i1
    %entries_2_valididx_5 = seq.firreg %665 clock %clock : i1
    %entries_2_valididx_6 = seq.firreg %666 clock %clock : i1
    %entries_2_valididx_7 = seq.firreg %667 clock %clock : i1
    %entries_2_ppn_low_0 = seq.firreg %628 clock %clock : i3
    %entries_2_ppn_low_1 = seq.firreg %629 clock %clock : i3
    %entries_2_ppn_low_2 = seq.firreg %630 clock %clock : i3
    %entries_2_ppn_low_3 = seq.firreg %631 clock %clock : i3
    %entries_2_ppn_low_4 = seq.firreg %632 clock %clock : i3
    %entries_2_ppn_low_5 = seq.firreg %633 clock %clock : i3
    %entries_2_ppn_low_6 = seq.firreg %634 clock %clock : i3
    %entries_2_ppn_low_7 = seq.firreg %635 clock %clock : i3
    %entries_3_tag = seq.firreg %557 clock %clock : i24
    %entries_3_asid = seq.firreg %561 clock %clock : i16
    %entries_3_level = seq.firreg %571 clock %clock : i2
    %entries_3_ppn = seq.firreg %575 clock %clock : i21
    %entries_3_perm_pf = seq.firreg %579 clock %clock : i1
    %entries_3_perm_af = seq.firreg %583 clock %clock : i1
    %entries_3_perm_d = seq.firreg %587 clock %clock : i1
    %entries_3_perm_a = seq.firreg %591 clock %clock : i1
    %entries_3_perm_g = seq.firreg %595 clock %clock : i1
    %entries_3_perm_u = seq.firreg %599 clock %clock : i1
    %entries_3_perm_x = seq.firreg %603 clock %clock : i1
    %entries_3_perm_w = seq.firreg %607 clock %clock : i1
    %entries_3_perm_r = seq.firreg %611 clock %clock : i1
    %entries_3_valididx_0 = seq.firreg %668 clock %clock : i1
    %entries_3_valididx_1 = seq.firreg %669 clock %clock : i1
    %entries_3_valididx_2 = seq.firreg %670 clock %clock : i1
    %entries_3_valididx_3 = seq.firreg %671 clock %clock : i1
    %entries_3_valididx_4 = seq.firreg %672 clock %clock : i1
    %entries_3_valididx_5 = seq.firreg %673 clock %clock : i1
    %entries_3_valididx_6 = seq.firreg %674 clock %clock : i1
    %entries_3_valididx_7 = seq.firreg %675 clock %clock : i1
    %entries_3_ppn_low_0 = seq.firreg %636 clock %clock : i3
    %entries_3_ppn_low_1 = seq.firreg %637 clock %clock : i3
    %entries_3_ppn_low_2 = seq.firreg %638 clock %clock : i3
    %entries_3_ppn_low_3 = seq.firreg %639 clock %clock : i3
    %entries_3_ppn_low_4 = seq.firreg %640 clock %clock : i3
    %entries_3_ppn_low_5 = seq.firreg %641 clock %clock : i3
    %entries_3_ppn_low_6 = seq.firreg %642 clock %clock : i3
    %entries_3_ppn_low_7 = seq.firreg %643 clock %clock : i3
    %0 = comb.concat %c0_i2, %io_w_bits_wayIdx : i2, i2
    %1 = comb.shl bin %c1_i4, %0 {sv.namehint = "_refill_mask_T_3"} : i4
    %2 = comb.mux bin %io_w_valid, %1, %c0_i4 {sv.namehint = "refill_mask"} : i4
    %3 = comb.extract %2 from 0 {sv.namehint = "_hitVec_T"} : (i4) -> i1
    %4 = comb.extract %2 from 1 {sv.namehint = "_hitVec_T_1"} : (i4) -> i1
    %5 = comb.extract %2 from 2 {sv.namehint = "_hitVec_T_2"} : (i4) -> i1
    %6 = comb.extract %2 from 3 {sv.namehint = "_hitVec_T_3"} : (i4) -> i1
    %7 = comb.icmp bin eq %entries_0_asid, %io_csr_satp_asid {sv.namehint = "hitVec_asid_hit"} : i16
    %8 = comb.extract %io_r_req_0_bits_vpn from 0 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_41"} : (i27) -> i3
    %9 = comb.extract %entries_0_tag from 15 {sv.namehint = "_sfenceHit_noasid_tag_match_hi_T"} : (i24) -> i9
    %10 = comb.extract %io_r_req_0_bits_vpn from 18 {sv.namehint = "_hitVec_tag_match_hi_T_7"} : (i27) -> i9
    %11 = comb.icmp bin eq %9, %10 {sv.namehint = "hitVec_tag_match_hi"} : i9
    %12 = comb.extract %entries_0_tag from 6 {sv.namehint = "_sfenceHit_noasid_tag_match_mi_T"} : (i24) -> i9
    %13 = comb.extract %io_r_req_0_bits_vpn from 9 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_35"} : (i27) -> i9
    %14 = comb.icmp bin eq %12, %13 {sv.namehint = "hitVec_tag_match_mi"} : i9
    %15 = comb.extract %entries_0_tag from 0 {sv.namehint = "_sfenceHit_noasid_tag_match_lo_T"} : (i24) -> i6
    %16 = comb.extract %io_r_req_0_bits_vpn from 3 {sv.namehint = "_hitVec_tag_match_lo_T_7"} : (i27) -> i6
    %17 = comb.icmp bin eq %15, %16 {sv.namehint = "hitVec_tag_match_lo"} : i6
    %18 = comb.extract %entries_0_level from 1 {sv.namehint = "_sfenceHit_noasid_tag_match_T"} : (i2) -> i1
    %19 = comb.or bin %18, %14 {sv.namehint = "_hitVec_tag_match_T_1"} : i1
    %20 = comb.extract %entries_0_level from 0 {sv.namehint = "_sfenceHit_noasid_tag_match_T_3"} : (i2) -> i1
    %21 = comb.or bin %20, %17 {sv.namehint = "_hitVec_tag_match_T_4"} : i1
    %22 = hw.array_create %entries_0_valididx_7, %entries_0_valididx_6, %entries_0_valididx_5, %entries_0_valididx_4, %entries_0_valididx_3, %entries_0_valididx_2, %entries_0_valididx_1, %entries_0_valididx_0 : i1
    %23 = hw.array_get %22[%8] : !hw.array<8xi1>, i3
    %24 = comb.xor bin %3, %true {sv.namehint = "_hitVec_T_7"} : i1
    %25 = comb.and bin %7, %11, %19, %21, %23, %v_0, %24 {sv.namehint = "hitVec_0"} : i1
    %26 = comb.icmp bin eq %entries_1_asid, %io_csr_satp_asid {sv.namehint = "hitVec_asid_hit_1"} : i16
    %27 = comb.extract %entries_1_tag from 15 {sv.namehint = "_sfenceHit_noasid_tag_match_hi_T_2"} : (i24) -> i9
    %28 = comb.icmp bin eq %27, %10 {sv.namehint = "hitVec_tag_match_hi_1"} : i9
    %29 = comb.extract %entries_1_tag from 6 {sv.namehint = "_sfenceHit_noasid_tag_match_mi_T_2"} : (i24) -> i9
    %30 = comb.icmp bin eq %29, %13 {sv.namehint = "hitVec_tag_match_mi_1"} : i9
    %31 = comb.extract %entries_1_tag from 0 {sv.namehint = "_sfenceHit_noasid_tag_match_lo_T_2"} : (i24) -> i6
    %32 = comb.icmp bin eq %31, %16 {sv.namehint = "hitVec_tag_match_lo_1"} : i6
    %33 = comb.extract %entries_1_level from 1 {sv.namehint = "_sfenceHit_noasid_tag_match_T_5"} : (i2) -> i1
    %34 = comb.or bin %33, %30 {sv.namehint = "_hitVec_tag_match_T_6"} : i1
    %35 = comb.extract %entries_1_level from 0 {sv.namehint = "_sfenceHit_noasid_tag_match_T_8"} : (i2) -> i1
    %36 = comb.or bin %35, %32 {sv.namehint = "_hitVec_tag_match_T_9"} : i1
    %37 = hw.array_create %entries_1_valididx_7, %entries_1_valididx_6, %entries_1_valididx_5, %entries_1_valididx_4, %entries_1_valididx_3, %entries_1_valididx_2, %entries_1_valididx_1, %entries_1_valididx_0 : i1
    %38 = hw.array_get %37[%8] : !hw.array<8xi1>, i3
    %39 = comb.xor bin %4, %true {sv.namehint = "_hitVec_T_12"} : i1
    %40 = comb.and bin %26, %28, %34, %36, %38, %v_1, %39 {sv.namehint = "hitVec_1"} : i1
    %41 = comb.icmp bin eq %entries_2_asid, %io_csr_satp_asid {sv.namehint = "hitVec_asid_hit_2"} : i16
    %42 = comb.extract %entries_2_tag from 15 {sv.namehint = "_sfenceHit_noasid_tag_match_hi_T_4"} : (i24) -> i9
    %43 = comb.icmp bin eq %42, %10 {sv.namehint = "hitVec_tag_match_hi_2"} : i9
    %44 = comb.extract %entries_2_tag from 6 {sv.namehint = "_sfenceHit_noasid_tag_match_mi_T_4"} : (i24) -> i9
    %45 = comb.icmp bin eq %44, %13 {sv.namehint = "hitVec_tag_match_mi_2"} : i9
    %46 = comb.extract %entries_2_tag from 0 {sv.namehint = "_sfenceHit_noasid_tag_match_lo_T_4"} : (i24) -> i6
    %47 = comb.icmp bin eq %46, %16 {sv.namehint = "hitVec_tag_match_lo_2"} : i6
    %48 = comb.extract %entries_2_level from 1 {sv.namehint = "_sfenceHit_noasid_tag_match_T_10"} : (i2) -> i1
    %49 = comb.or bin %48, %45 {sv.namehint = "_hitVec_tag_match_T_11"} : i1
    %50 = comb.extract %entries_2_level from 0 {sv.namehint = "_sfenceHit_noasid_tag_match_T_13"} : (i2) -> i1
    %51 = comb.or bin %50, %47 {sv.namehint = "_hitVec_tag_match_T_14"} : i1
    %52 = hw.array_create %entries_2_valididx_7, %entries_2_valididx_6, %entries_2_valididx_5, %entries_2_valididx_4, %entries_2_valididx_3, %entries_2_valididx_2, %entries_2_valididx_1, %entries_2_valididx_0 : i1
    %53 = hw.array_get %52[%8] : !hw.array<8xi1>, i3
    %54 = comb.xor bin %5, %true {sv.namehint = "_hitVec_T_17"} : i1
    %55 = comb.and bin %41, %43, %49, %51, %53, %v_2, %54 {sv.namehint = "hitVec_2"} : i1
    %56 = comb.icmp bin eq %entries_3_asid, %io_csr_satp_asid {sv.namehint = "hitVec_asid_hit_3"} : i16
    %57 = comb.extract %entries_3_tag from 15 {sv.namehint = "_sfenceHit_noasid_tag_match_hi_T_6"} : (i24) -> i9
    %58 = comb.icmp bin eq %57, %10 {sv.namehint = "hitVec_tag_match_hi_3"} : i9
    %59 = comb.extract %entries_3_tag from 6 {sv.namehint = "_sfenceHit_noasid_tag_match_mi_T_6"} : (i24) -> i9
    %60 = comb.icmp bin eq %59, %13 {sv.namehint = "hitVec_tag_match_mi_3"} : i9
    %61 = comb.extract %entries_3_tag from 0 {sv.namehint = "_sfenceHit_noasid_tag_match_lo_T_6"} : (i24) -> i6
    %62 = comb.icmp bin eq %61, %16 {sv.namehint = "hitVec_tag_match_lo_3"} : i6
    %63 = comb.extract %entries_3_level from 1 {sv.namehint = "_sfenceHit_noasid_tag_match_T_15"} : (i2) -> i1
    %64 = comb.or bin %63, %60 {sv.namehint = "_hitVec_tag_match_T_16"} : i1
    %65 = comb.extract %entries_3_level from 0 {sv.namehint = "_sfenceHit_noasid_tag_match_T_18"} : (i2) -> i1
    %66 = comb.or bin %65, %62 {sv.namehint = "_hitVec_tag_match_T_19"} : i1
    %67 = hw.array_create %entries_3_valididx_7, %entries_3_valididx_6, %entries_3_valididx_5, %entries_3_valididx_4, %entries_3_valididx_3, %entries_3_valididx_2, %entries_3_valididx_1, %entries_3_valididx_0 : i1
    %68 = hw.array_get %67[%8] : !hw.array<8xi1>, i3
    %69 = comb.xor bin %6, %true {sv.namehint = "_hitVec_T_22"} : i1
    %70 = comb.and bin %56, %58, %64, %66, %68, %v_3, %69 {sv.namehint = "hitVec_3"} : i1
    %hitVecReg_0 = seq.firreg %71 clock %clock : i1
    %hitVecReg_1 = seq.firreg %72 clock %clock : i1
    %hitVecReg_2 = seq.firreg %73 clock %clock : i1
    %hitVecReg_3 = seq.firreg %74 clock %clock : i1
    %71 = comb.mux bin %io_r_req_0_valid, %25, %hitVecReg_0 : i1
    %72 = comb.mux bin %io_r_req_0_valid, %40, %hitVecReg_1 : i1
    %73 = comb.mux bin %io_r_req_0_valid, %55, %hitVecReg_2 : i1
    %74 = comb.mux bin %io_r_req_0_valid, %70, %hitVecReg_3 : i1
    %io_r_resp_0_valid_REG = seq.firreg %io_r_req_0_valid clock %clock : i1
    %75 = comb.concat %hitVecReg_0, %hitVecReg_1, %hitVecReg_2, %hitVecReg_3 {sv.namehint = "_io_r_resp_0_bits_hit_T"} : i1, i1, i1, i1
    %76 = comb.icmp bin ne %75, %c0_i4 {sv.namehint = "_io_r_resp_0_bits_hit_T_1"} : i4
    %77 = comb.extract %entries_0_ppn from 15 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T"} : (i21) -> i6
    %78 = comb.extract %entries_0_ppn from 6 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_3"} : (i21) -> i9
    %79 = comb.mux bin %18, %13, %78 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_4"} : i9
    %80 = comb.extract %io_r_req_0_bits_vpn from 0 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_39"} : (i27) -> i9
    %81 = comb.extract %entries_0_ppn from 0 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_7"} : (i21) -> i6
    %82 = hw.array_create %entries_0_ppn_low_7, %entries_0_ppn_low_6, %entries_0_ppn_low_5, %entries_0_ppn_low_4, %entries_0_ppn_low_3, %entries_0_ppn_low_2, %entries_0_ppn_low_1, %entries_0_ppn_low_0 : i3
    %83 = hw.array_get %82[%8] : !hw.array<8xi3>, i3
    %84 = comb.concat %81, %83 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_9"} : i6, i3
    %85 = comb.mux bin %20, %80, %84 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_10"} : i9
    %86 = comb.concat %77, %79, %85 {sv.namehint = "io_r_resp_0_bits_ppn_0_ppn_res"} : i6, i9, i9
    %87 = comb.extract %entries_1_ppn from 15 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_11"} : (i21) -> i6
    %88 = comb.extract %entries_1_ppn from 6 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_14"} : (i21) -> i9
    %89 = comb.mux bin %33, %13, %88 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_15"} : i9
    %90 = comb.extract %entries_1_ppn from 0 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_18"} : (i21) -> i6
    %91 = hw.array_create %entries_1_ppn_low_7, %entries_1_ppn_low_6, %entries_1_ppn_low_5, %entries_1_ppn_low_4, %entries_1_ppn_low_3, %entries_1_ppn_low_2, %entries_1_ppn_low_1, %entries_1_ppn_low_0 : i3
    %92 = hw.array_get %91[%8] : !hw.array<8xi3>, i3
    %93 = comb.concat %90, %92 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_20"} : i6, i3
    %94 = comb.mux bin %35, %80, %93 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_21"} : i9
    %95 = comb.concat %87, %89, %94 {sv.namehint = "io_r_resp_0_bits_ppn_0_ppn_res_1"} : i6, i9, i9
    %96 = comb.extract %entries_2_ppn from 15 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_22"} : (i21) -> i6
    %97 = comb.extract %entries_2_ppn from 6 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_25"} : (i21) -> i9
    %98 = comb.mux bin %48, %13, %97 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_26"} : i9
    %99 = comb.extract %entries_2_ppn from 0 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_29"} : (i21) -> i6
    %100 = hw.array_create %entries_2_ppn_low_7, %entries_2_ppn_low_6, %entries_2_ppn_low_5, %entries_2_ppn_low_4, %entries_2_ppn_low_3, %entries_2_ppn_low_2, %entries_2_ppn_low_1, %entries_2_ppn_low_0 : i3
    %101 = hw.array_get %100[%8] : !hw.array<8xi3>, i3
    %102 = comb.concat %99, %101 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_31"} : i6, i3
    %103 = comb.mux bin %50, %80, %102 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_32"} : i9
    %104 = comb.concat %96, %98, %103 {sv.namehint = "io_r_resp_0_bits_ppn_0_ppn_res_2"} : i6, i9, i9
    %105 = comb.extract %entries_3_ppn from 15 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_33"} : (i21) -> i6
    %106 = comb.extract %entries_3_ppn from 6 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_36"} : (i21) -> i9
    %107 = comb.mux bin %63, %13, %106 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_37"} : i9
    %108 = comb.extract %entries_3_ppn from 0 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_40"} : (i21) -> i6
    %109 = hw.array_create %entries_3_ppn_low_7, %entries_3_ppn_low_6, %entries_3_ppn_low_5, %entries_3_ppn_low_4, %entries_3_ppn_low_3, %entries_3_ppn_low_2, %entries_3_ppn_low_1, %entries_3_ppn_low_0 : i3
    %110 = hw.array_get %109[%8] : !hw.array<8xi3>, i3
    %111 = comb.concat %108, %110 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_42"} : i6, i3
    %112 = comb.mux bin %65, %80, %111 {sv.namehint = "_io_r_resp_0_bits_ppn_0_ppn_res_T_43"} : i9
    %113 = comb.concat %105, %107, %112 {sv.namehint = "io_r_resp_0_bits_ppn_0_ppn_res_3"} : i6, i9, i9
    %114 = comb.mux bin %25, %86, %c0_i24 {sv.namehint = "io_r_resp_0_bits_ppn_0_xs_0"} : i24
    %115 = comb.mux bin %40, %95, %c0_i24 {sv.namehint = "io_r_resp_0_bits_ppn_0_xs_1"} : i24
    %116 = comb.mux bin %55, %104, %c0_i24 {sv.namehint = "io_r_resp_0_bits_ppn_0_xs_2"} : i24
    %117 = comb.mux bin %70, %113, %c0_i24 {sv.namehint = "io_r_resp_0_bits_ppn_0_xs_3"} : i24
    %118 = comb.or bin %114, %115, %116, %117 {sv.namehint = "_io_r_resp_0_bits_ppn_0_WIRE_2"} : i24
    %io_r_resp_0_bits_ppn_0_r = seq.firreg %119 clock %clock : i24
    %119 = comb.mux bin %io_r_req_0_valid, %118, %io_r_resp_0_bits_ppn_0_r : i24
    %120 = comb.and %25, %entries_0_perm_pf {sv.namehint = "io_r_resp_0_bits_perm_0_xs_0_pf"} : i1
    %121 = comb.and %25, %entries_0_perm_af {sv.namehint = "io_r_resp_0_bits_perm_0_xs_0_af"} : i1
    %122 = comb.and %25, %entries_0_perm_d {sv.namehint = "io_r_resp_0_bits_perm_0_xs_0_d"} : i1
    %123 = comb.and %25, %entries_0_perm_a {sv.namehint = "io_r_resp_0_bits_perm_0_xs_0_a"} : i1
    %124 = comb.and %25, %entries_0_perm_g {sv.namehint = "io_r_resp_0_bits_perm_0_xs_0_g"} : i1
    %125 = comb.and %25, %entries_0_perm_u {sv.namehint = "io_r_resp_0_bits_perm_0_xs_0_u"} : i1
    %126 = comb.and %25, %entries_0_perm_x {sv.namehint = "io_r_resp_0_bits_perm_0_xs_0_x"} : i1
    %127 = comb.and %40, %entries_1_perm_pf {sv.namehint = "io_r_resp_0_bits_perm_0_xs_1_pf"} : i1
    %128 = comb.and %40, %entries_1_perm_af {sv.namehint = "io_r_resp_0_bits_perm_0_xs_1_af"} : i1
    %129 = comb.and %40, %entries_1_perm_d {sv.namehint = "io_r_resp_0_bits_perm_0_xs_1_d"} : i1
    %130 = comb.and %40, %entries_1_perm_a {sv.namehint = "io_r_resp_0_bits_perm_0_xs_1_a"} : i1
    %131 = comb.and %40, %entries_1_perm_g {sv.namehint = "io_r_resp_0_bits_perm_0_xs_1_g"} : i1
    %132 = comb.and %40, %entries_1_perm_u {sv.namehint = "io_r_resp_0_bits_perm_0_xs_1_u"} : i1
    %133 = comb.and %40, %entries_1_perm_x {sv.namehint = "io_r_resp_0_bits_perm_0_xs_1_x"} : i1
    %134 = comb.and %55, %entries_2_perm_pf {sv.namehint = "io_r_resp_0_bits_perm_0_xs_2_pf"} : i1
    %135 = comb.and %55, %entries_2_perm_af {sv.namehint = "io_r_resp_0_bits_perm_0_xs_2_af"} : i1
    %136 = comb.and %55, %entries_2_perm_d {sv.namehint = "io_r_resp_0_bits_perm_0_xs_2_d"} : i1
    %137 = comb.and %55, %entries_2_perm_a {sv.namehint = "io_r_resp_0_bits_perm_0_xs_2_a"} : i1
    %138 = comb.and %55, %entries_2_perm_g {sv.namehint = "io_r_resp_0_bits_perm_0_xs_2_g"} : i1
    %139 = comb.and %55, %entries_2_perm_u {sv.namehint = "io_r_resp_0_bits_perm_0_xs_2_u"} : i1
    %140 = comb.and %55, %entries_2_perm_x {sv.namehint = "io_r_resp_0_bits_perm_0_xs_2_x"} : i1
    %141 = comb.and %70, %entries_3_perm_pf {sv.namehint = "io_r_resp_0_bits_perm_0_xs_3_pf"} : i1
    %142 = comb.and %70, %entries_3_perm_af {sv.namehint = "io_r_resp_0_bits_perm_0_xs_3_af"} : i1
    %143 = comb.and %70, %entries_3_perm_d {sv.namehint = "io_r_resp_0_bits_perm_0_xs_3_d"} : i1
    %144 = comb.and %70, %entries_3_perm_a {sv.namehint = "io_r_resp_0_bits_perm_0_xs_3_a"} : i1
    %145 = comb.and %70, %entries_3_perm_g {sv.namehint = "io_r_resp_0_bits_perm_0_xs_3_g"} : i1
    %146 = comb.and %70, %entries_3_perm_u {sv.namehint = "io_r_resp_0_bits_perm_0_xs_3_u"} : i1
    %147 = comb.and %70, %entries_3_perm_x {sv.namehint = "io_r_resp_0_bits_perm_0_xs_3_x"} : i1
    %148 = comb.concat %120, %121, %122, %123, %124, %125, %126 : i1, i1, i1, i1, i1, i1, i1
    %149 = comb.concat %127, %128, %129, %130, %131, %132, %133 : i1, i1, i1, i1, i1, i1, i1
    %150 = comb.concat %134, %135, %136, %137, %138, %139, %140 : i1, i1, i1, i1, i1, i1, i1
    %151 = comb.concat %141, %142, %143, %144, %145, %146, %147 : i1, i1, i1, i1, i1, i1, i1
    %152 = comb.or %148, %149, %150, %151 : i7
    %153 = comb.extract %152 from 0 {sv.namehint = "_io_r_resp_0_bits_perm_0_WIRE_4_x"} : (i7) -> i1
    %154 = comb.extract %152 from 1 {sv.namehint = "_io_r_resp_0_bits_perm_0_WIRE_4_u"} : (i7) -> i1
    %155 = comb.extract %152 from 3 {sv.namehint = "_io_r_resp_0_bits_perm_0_WIRE_4_a"} : (i7) -> i1
    %156 = comb.extract %152 from 5 {sv.namehint = "_io_r_resp_0_bits_perm_0_WIRE_4_af"} : (i7) -> i1
    %157 = comb.extract %152 from 6 {sv.namehint = "_io_r_resp_0_bits_perm_0_WIRE_4_pf"} : (i7) -> i1
    %io_r_resp_0_bits_perm_0_r_pf = seq.firreg %158 clock %clock : i1
    %io_r_resp_0_bits_perm_0_r_af = seq.firreg %159 clock %clock : i1
    %io_r_resp_0_bits_perm_0_r_a = seq.firreg %160 clock %clock : i1
    %io_r_resp_0_bits_perm_0_r_u = seq.firreg %161 clock %clock : i1
    %io_r_resp_0_bits_perm_0_r_x = seq.firreg %162 clock %clock : i1
    %158 = comb.mux bin %io_r_req_0_valid, %157, %io_r_resp_0_bits_perm_0_r_pf : i1
    %159 = comb.mux bin %io_r_req_0_valid, %156, %io_r_resp_0_bits_perm_0_r_af : i1
    %160 = comb.mux bin %io_r_req_0_valid, %155, %io_r_resp_0_bits_perm_0_r_a : i1
    %161 = comb.mux bin %io_r_req_0_valid, %154, %io_r_resp_0_bits_perm_0_r_u : i1
    %162 = comb.mux bin %io_r_req_0_valid, %153, %io_r_resp_0_bits_perm_0_r_x : i1
    %163 = comb.concat %hitVecReg_0, %hitVecReg_1, %hitVecReg_2, %hitVecReg_3 {sv.namehint = "_io_access_0_touch_ways_valid_T"} : i1, i1, i1, i1
    %164 = comb.icmp bin ne %163, %c0_i4 {sv.namehint = "_io_access_0_touch_ways_valid_T_1"} : i4
    %165 = comb.and bin %io_r_resp_0_valid_REG, %164 {sv.namehint = "_io_access_0_touch_ways_valid_T_2"} : i1
    %166 = comb.concat %hitVecReg_3, %hitVecReg_2 {sv.namehint = "io_access_0_touch_ways_bits_hi_1"} : i1, i1
    %167 = comb.icmp bin ne %166, %c0_i2 {sv.namehint = "_io_access_0_touch_ways_bits_T_1"} : i2
    %168 = comb.or %hitVecReg_3, %hitVecReg_1 {sv.namehint = "_io_access_0_touch_ways_bits_T_3"} : i1
    %169 = comb.concat %167, %168 {sv.namehint = "_io_access_0_touch_ways_bits_T_4"} : i1, i1
    %170 = comb.mux bin %io_w_valid, %1, %c0_i4 {sv.namehint = "refill_mask_1"} : i4
    %171 = comb.extract %170 from 0 {sv.namehint = "_hitVec_T_24"} : (i4) -> i1
    %172 = comb.extract %170 from 1 {sv.namehint = "_hitVec_T_25"} : (i4) -> i1
    %173 = comb.extract %170 from 2 {sv.namehint = "_hitVec_T_26"} : (i4) -> i1
    %174 = comb.extract %170 from 3 {sv.namehint = "_hitVec_T_27"} : (i4) -> i1
    %175 = comb.extract %io_r_req_1_bits_vpn from 0 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_41"} : (i27) -> i3
    %176 = comb.extract %io_r_req_1_bits_vpn from 18 {sv.namehint = "_hitVec_tag_match_hi_T_15"} : (i27) -> i9
    %177 = comb.icmp bin eq %9, %176 {sv.namehint = "hitVec_tag_match_hi_4"} : i9
    %178 = comb.extract %io_r_req_1_bits_vpn from 9 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_35"} : (i27) -> i9
    %179 = comb.icmp bin eq %12, %178 {sv.namehint = "hitVec_tag_match_mi_4"} : i9
    %180 = comb.extract %io_r_req_1_bits_vpn from 3 {sv.namehint = "_hitVec_tag_match_lo_T_15"} : (i27) -> i6
    %181 = comb.icmp bin eq %15, %180 {sv.namehint = "hitVec_tag_match_lo_4"} : i6
    %182 = comb.or bin %18, %179 {sv.namehint = "_hitVec_tag_match_T_21"} : i1
    %183 = comb.or bin %20, %181 {sv.namehint = "_hitVec_tag_match_T_24"} : i1
    %184 = hw.array_get %22[%175] : !hw.array<8xi1>, i3
    %185 = comb.xor bin %171, %true {sv.namehint = "_hitVec_T_31"} : i1
    %186 = comb.and bin %7, %177, %182, %183, %184, %v_0, %185 {sv.namehint = "hitVec_1_0"} : i1
    %187 = comb.icmp bin eq %27, %176 {sv.namehint = "hitVec_tag_match_hi_5"} : i9
    %188 = comb.icmp bin eq %29, %178 {sv.namehint = "hitVec_tag_match_mi_5"} : i9
    %189 = comb.icmp bin eq %31, %180 {sv.namehint = "hitVec_tag_match_lo_5"} : i6
    %190 = comb.or bin %33, %188 {sv.namehint = "_hitVec_tag_match_T_26"} : i1
    %191 = comb.or bin %35, %189 {sv.namehint = "_hitVec_tag_match_T_29"} : i1
    %192 = hw.array_get %37[%175] : !hw.array<8xi1>, i3
    %193 = comb.xor bin %172, %true {sv.namehint = "_hitVec_T_36"} : i1
    %194 = comb.and bin %26, %187, %190, %191, %192, %v_1, %193 {sv.namehint = "hitVec_1_1"} : i1
    %195 = comb.icmp bin eq %42, %176 {sv.namehint = "hitVec_tag_match_hi_6"} : i9
    %196 = comb.icmp bin eq %44, %178 {sv.namehint = "hitVec_tag_match_mi_6"} : i9
    %197 = comb.icmp bin eq %46, %180 {sv.namehint = "hitVec_tag_match_lo_6"} : i6
    %198 = comb.or bin %48, %196 {sv.namehint = "_hitVec_tag_match_T_31"} : i1
    %199 = comb.or bin %50, %197 {sv.namehint = "_hitVec_tag_match_T_34"} : i1
    %200 = hw.array_get %52[%175] : !hw.array<8xi1>, i3
    %201 = comb.xor bin %173, %true {sv.namehint = "_hitVec_T_41"} : i1
    %202 = comb.and bin %41, %195, %198, %199, %200, %v_2, %201 {sv.namehint = "hitVec_1_2"} : i1
    %203 = comb.icmp bin eq %57, %176 {sv.namehint = "hitVec_tag_match_hi_7"} : i9
    %204 = comb.icmp bin eq %59, %178 {sv.namehint = "hitVec_tag_match_mi_7"} : i9
    %205 = comb.icmp bin eq %61, %180 {sv.namehint = "hitVec_tag_match_lo_7"} : i6
    %206 = comb.or bin %63, %204 {sv.namehint = "_hitVec_tag_match_T_36"} : i1
    %207 = comb.or bin %65, %205 {sv.namehint = "_hitVec_tag_match_T_39"} : i1
    %208 = hw.array_get %67[%175] : !hw.array<8xi1>, i3
    %209 = comb.xor bin %174, %true {sv.namehint = "_hitVec_T_46"} : i1
    %210 = comb.and bin %56, %203, %206, %207, %208, %v_3, %209 {sv.namehint = "hitVec_1_3"} : i1
    %hitVecReg_1_0 = seq.firreg %211 clock %clock : i1
    %hitVecReg_1_1 = seq.firreg %212 clock %clock : i1
    %hitVecReg_1_2 = seq.firreg %213 clock %clock : i1
    %hitVecReg_1_3 = seq.firreg %214 clock %clock : i1
    %211 = comb.mux bin %io_r_req_1_valid, %186, %hitVecReg_1_0 : i1
    %212 = comb.mux bin %io_r_req_1_valid, %194, %hitVecReg_1_1 : i1
    %213 = comb.mux bin %io_r_req_1_valid, %202, %hitVecReg_1_2 : i1
    %214 = comb.mux bin %io_r_req_1_valid, %210, %hitVecReg_1_3 : i1
    %io_r_resp_1_valid_REG = seq.firreg %io_r_req_1_valid clock %clock : i1
    %215 = comb.concat %hitVecReg_1_0, %hitVecReg_1_1, %hitVecReg_1_2, %hitVecReg_1_3 {sv.namehint = "_io_r_resp_1_bits_hit_T"} : i1, i1, i1, i1
    %216 = comb.icmp bin ne %215, %c0_i4 {sv.namehint = "_io_r_resp_1_bits_hit_T_1"} : i4
    %217 = comb.mux bin %18, %178, %78 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_4"} : i9
    %218 = comb.extract %io_r_req_1_bits_vpn from 0 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_39"} : (i27) -> i9
    %219 = hw.array_get %82[%175] : !hw.array<8xi3>, i3
    %220 = comb.concat %81, %219 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_9"} : i6, i3
    %221 = comb.mux bin %20, %218, %220 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_10"} : i9
    %222 = comb.concat %77, %217, %221 {sv.namehint = "io_r_resp_1_bits_ppn_0_ppn_res"} : i6, i9, i9
    %223 = comb.mux bin %33, %178, %88 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_15"} : i9
    %224 = hw.array_get %91[%175] : !hw.array<8xi3>, i3
    %225 = comb.concat %90, %224 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_20"} : i6, i3
    %226 = comb.mux bin %35, %218, %225 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_21"} : i9
    %227 = comb.concat %87, %223, %226 {sv.namehint = "io_r_resp_1_bits_ppn_0_ppn_res_1"} : i6, i9, i9
    %228 = comb.mux bin %48, %178, %97 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_26"} : i9
    %229 = hw.array_get %100[%175] : !hw.array<8xi3>, i3
    %230 = comb.concat %99, %229 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_31"} : i6, i3
    %231 = comb.mux bin %50, %218, %230 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_32"} : i9
    %232 = comb.concat %96, %228, %231 {sv.namehint = "io_r_resp_1_bits_ppn_0_ppn_res_2"} : i6, i9, i9
    %233 = comb.mux bin %63, %178, %106 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_37"} : i9
    %234 = hw.array_get %109[%175] : !hw.array<8xi3>, i3
    %235 = comb.concat %108, %234 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_42"} : i6, i3
    %236 = comb.mux bin %65, %218, %235 {sv.namehint = "_io_r_resp_1_bits_ppn_0_ppn_res_T_43"} : i9
    %237 = comb.concat %105, %233, %236 {sv.namehint = "io_r_resp_1_bits_ppn_0_ppn_res_3"} : i6, i9, i9
    %238 = comb.mux bin %186, %222, %c0_i24 {sv.namehint = "io_r_resp_1_bits_ppn_0_xs_0"} : i24
    %239 = comb.mux bin %194, %227, %c0_i24 {sv.namehint = "io_r_resp_1_bits_ppn_0_xs_1"} : i24
    %240 = comb.mux bin %202, %232, %c0_i24 {sv.namehint = "io_r_resp_1_bits_ppn_0_xs_2"} : i24
    %241 = comb.mux bin %210, %237, %c0_i24 {sv.namehint = "io_r_resp_1_bits_ppn_0_xs_3"} : i24
    %242 = comb.or bin %238, %239, %240, %241 {sv.namehint = "_io_r_resp_1_bits_ppn_0_WIRE_2"} : i24
    %io_r_resp_1_bits_ppn_0_r = seq.firreg %243 clock %clock : i24
    %243 = comb.mux bin %io_r_req_1_valid, %242, %io_r_resp_1_bits_ppn_0_r : i24
    %244 = comb.and %186, %entries_0_perm_pf {sv.namehint = "io_r_resp_1_bits_perm_0_xs_0_pf"} : i1
    %245 = comb.and %186, %entries_0_perm_af {sv.namehint = "io_r_resp_1_bits_perm_0_xs_0_af"} : i1
    %246 = comb.and %186, %entries_0_perm_d {sv.namehint = "io_r_resp_1_bits_perm_0_xs_0_d"} : i1
    %247 = comb.and %186, %entries_0_perm_a {sv.namehint = "io_r_resp_1_bits_perm_0_xs_0_a"} : i1
    %248 = comb.and %186, %entries_0_perm_g {sv.namehint = "io_r_resp_1_bits_perm_0_xs_0_g"} : i1
    %249 = comb.and %186, %entries_0_perm_u {sv.namehint = "io_r_resp_1_bits_perm_0_xs_0_u"} : i1
    %250 = comb.and %186, %entries_0_perm_x {sv.namehint = "io_r_resp_1_bits_perm_0_xs_0_x"} : i1
    %251 = comb.and %194, %entries_1_perm_pf {sv.namehint = "io_r_resp_1_bits_perm_0_xs_1_pf"} : i1
    %252 = comb.and %194, %entries_1_perm_af {sv.namehint = "io_r_resp_1_bits_perm_0_xs_1_af"} : i1
    %253 = comb.and %194, %entries_1_perm_d {sv.namehint = "io_r_resp_1_bits_perm_0_xs_1_d"} : i1
    %254 = comb.and %194, %entries_1_perm_a {sv.namehint = "io_r_resp_1_bits_perm_0_xs_1_a"} : i1
    %255 = comb.and %194, %entries_1_perm_g {sv.namehint = "io_r_resp_1_bits_perm_0_xs_1_g"} : i1
    %256 = comb.and %194, %entries_1_perm_u {sv.namehint = "io_r_resp_1_bits_perm_0_xs_1_u"} : i1
    %257 = comb.and %194, %entries_1_perm_x {sv.namehint = "io_r_resp_1_bits_perm_0_xs_1_x"} : i1
    %258 = comb.and %202, %entries_2_perm_pf {sv.namehint = "io_r_resp_1_bits_perm_0_xs_2_pf"} : i1
    %259 = comb.and %202, %entries_2_perm_af {sv.namehint = "io_r_resp_1_bits_perm_0_xs_2_af"} : i1
    %260 = comb.and %202, %entries_2_perm_d {sv.namehint = "io_r_resp_1_bits_perm_0_xs_2_d"} : i1
    %261 = comb.and %202, %entries_2_perm_a {sv.namehint = "io_r_resp_1_bits_perm_0_xs_2_a"} : i1
    %262 = comb.and %202, %entries_2_perm_g {sv.namehint = "io_r_resp_1_bits_perm_0_xs_2_g"} : i1
    %263 = comb.and %202, %entries_2_perm_u {sv.namehint = "io_r_resp_1_bits_perm_0_xs_2_u"} : i1
    %264 = comb.and %202, %entries_2_perm_x {sv.namehint = "io_r_resp_1_bits_perm_0_xs_2_x"} : i1
    %265 = comb.and %210, %entries_3_perm_pf {sv.namehint = "io_r_resp_1_bits_perm_0_xs_3_pf"} : i1
    %266 = comb.and %210, %entries_3_perm_af {sv.namehint = "io_r_resp_1_bits_perm_0_xs_3_af"} : i1
    %267 = comb.and %210, %entries_3_perm_d {sv.namehint = "io_r_resp_1_bits_perm_0_xs_3_d"} : i1
    %268 = comb.and %210, %entries_3_perm_a {sv.namehint = "io_r_resp_1_bits_perm_0_xs_3_a"} : i1
    %269 = comb.and %210, %entries_3_perm_g {sv.namehint = "io_r_resp_1_bits_perm_0_xs_3_g"} : i1
    %270 = comb.and %210, %entries_3_perm_u {sv.namehint = "io_r_resp_1_bits_perm_0_xs_3_u"} : i1
    %271 = comb.and %210, %entries_3_perm_x {sv.namehint = "io_r_resp_1_bits_perm_0_xs_3_x"} : i1
    %272 = comb.concat %244, %245, %246, %247, %248, %249, %250 : i1, i1, i1, i1, i1, i1, i1
    %273 = comb.concat %251, %252, %253, %254, %255, %256, %257 : i1, i1, i1, i1, i1, i1, i1
    %274 = comb.concat %258, %259, %260, %261, %262, %263, %264 : i1, i1, i1, i1, i1, i1, i1
    %275 = comb.concat %265, %266, %267, %268, %269, %270, %271 : i1, i1, i1, i1, i1, i1, i1
    %276 = comb.or %272, %273, %274, %275 : i7
    %277 = comb.extract %276 from 0 {sv.namehint = "_io_r_resp_1_bits_perm_0_WIRE_4_x"} : (i7) -> i1
    %278 = comb.extract %276 from 1 {sv.namehint = "_io_r_resp_1_bits_perm_0_WIRE_4_u"} : (i7) -> i1
    %279 = comb.extract %276 from 3 {sv.namehint = "_io_r_resp_1_bits_perm_0_WIRE_4_a"} : (i7) -> i1
    %280 = comb.extract %276 from 5 {sv.namehint = "_io_r_resp_1_bits_perm_0_WIRE_4_af"} : (i7) -> i1
    %281 = comb.extract %276 from 6 {sv.namehint = "_io_r_resp_1_bits_perm_0_WIRE_4_pf"} : (i7) -> i1
    %io_r_resp_1_bits_perm_0_r_pf = seq.firreg %282 clock %clock : i1
    %io_r_resp_1_bits_perm_0_r_af = seq.firreg %283 clock %clock : i1
    %io_r_resp_1_bits_perm_0_r_a = seq.firreg %284 clock %clock : i1
    %io_r_resp_1_bits_perm_0_r_u = seq.firreg %285 clock %clock : i1
    %io_r_resp_1_bits_perm_0_r_x = seq.firreg %286 clock %clock : i1
    %282 = comb.mux bin %io_r_req_1_valid, %281, %io_r_resp_1_bits_perm_0_r_pf : i1
    %283 = comb.mux bin %io_r_req_1_valid, %280, %io_r_resp_1_bits_perm_0_r_af : i1
    %284 = comb.mux bin %io_r_req_1_valid, %279, %io_r_resp_1_bits_perm_0_r_a : i1
    %285 = comb.mux bin %io_r_req_1_valid, %278, %io_r_resp_1_bits_perm_0_r_u : i1
    %286 = comb.mux bin %io_r_req_1_valid, %277, %io_r_resp_1_bits_perm_0_r_x : i1
    %287 = comb.concat %hitVecReg_1_0, %hitVecReg_1_1, %hitVecReg_1_2, %hitVecReg_1_3 {sv.namehint = "_io_access_1_touch_ways_valid_T"} : i1, i1, i1, i1
    %288 = comb.icmp bin ne %287, %c0_i4 {sv.namehint = "_io_access_1_touch_ways_valid_T_1"} : i4
    %289 = comb.and bin %io_r_resp_1_valid_REG, %288 {sv.namehint = "_io_access_1_touch_ways_valid_T_2"} : i1
    %290 = comb.concat %hitVecReg_1_3, %hitVecReg_1_2 {sv.namehint = "io_access_1_touch_ways_bits_hi_1"} : i1, i1
    %291 = comb.icmp bin ne %290, %c0_i2 {sv.namehint = "_io_access_1_touch_ways_bits_T_1"} : i2
    %292 = comb.or %hitVecReg_1_3, %hitVecReg_1_1 {sv.namehint = "_io_access_1_touch_ways_bits_T_3"} : i1
    %293 = comb.concat %291, %292 {sv.namehint = "_io_access_1_touch_ways_bits_T_4"} : i1, i1
    %294 = comb.mux bin %io_w_valid, %1, %c0_i4 {sv.namehint = "refill_mask_2"} : i4
    %295 = comb.extract %294 from 0 {sv.namehint = "_hitVec_T_48"} : (i4) -> i1
    %296 = comb.extract %294 from 1 {sv.namehint = "_hitVec_T_49"} : (i4) -> i1
    %297 = comb.extract %294 from 2 {sv.namehint = "_hitVec_T_50"} : (i4) -> i1
    %298 = comb.extract %294 from 3 {sv.namehint = "_hitVec_T_51"} : (i4) -> i1
    %299 = comb.extract %io_r_req_2_bits_vpn from 0 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_41"} : (i27) -> i3
    %300 = comb.extract %io_r_req_2_bits_vpn from 18 {sv.namehint = "_hitVec_tag_match_hi_T_23"} : (i27) -> i9
    %301 = comb.icmp bin eq %9, %300 {sv.namehint = "hitVec_tag_match_hi_8"} : i9
    %302 = comb.extract %io_r_req_2_bits_vpn from 9 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_35"} : (i27) -> i9
    %303 = comb.icmp bin eq %12, %302 {sv.namehint = "hitVec_tag_match_mi_8"} : i9
    %304 = comb.extract %io_r_req_2_bits_vpn from 3 {sv.namehint = "_hitVec_tag_match_lo_T_23"} : (i27) -> i6
    %305 = comb.icmp bin eq %15, %304 {sv.namehint = "hitVec_tag_match_lo_8"} : i6
    %306 = comb.or bin %18, %303 {sv.namehint = "_hitVec_tag_match_T_41"} : i1
    %307 = comb.or bin %20, %305 {sv.namehint = "_hitVec_tag_match_T_44"} : i1
    %308 = hw.array_get %22[%299] : !hw.array<8xi1>, i3
    %309 = comb.xor bin %295, %true {sv.namehint = "_hitVec_T_55"} : i1
    %310 = comb.and bin %7, %301, %306, %307, %308, %v_0, %309 {sv.namehint = "hitVec_2_0"} : i1
    %311 = comb.icmp bin eq %27, %300 {sv.namehint = "hitVec_tag_match_hi_9"} : i9
    %312 = comb.icmp bin eq %29, %302 {sv.namehint = "hitVec_tag_match_mi_9"} : i9
    %313 = comb.icmp bin eq %31, %304 {sv.namehint = "hitVec_tag_match_lo_9"} : i6
    %314 = comb.or bin %33, %312 {sv.namehint = "_hitVec_tag_match_T_46"} : i1
    %315 = comb.or bin %35, %313 {sv.namehint = "_hitVec_tag_match_T_49"} : i1
    %316 = hw.array_get %37[%299] : !hw.array<8xi1>, i3
    %317 = comb.xor bin %296, %true {sv.namehint = "_hitVec_T_60"} : i1
    %318 = comb.and bin %26, %311, %314, %315, %316, %v_1, %317 {sv.namehint = "hitVec_2_1"} : i1
    %319 = comb.icmp bin eq %42, %300 {sv.namehint = "hitVec_tag_match_hi_10"} : i9
    %320 = comb.icmp bin eq %44, %302 {sv.namehint = "hitVec_tag_match_mi_10"} : i9
    %321 = comb.icmp bin eq %46, %304 {sv.namehint = "hitVec_tag_match_lo_10"} : i6
    %322 = comb.or bin %48, %320 {sv.namehint = "_hitVec_tag_match_T_51"} : i1
    %323 = comb.or bin %50, %321 {sv.namehint = "_hitVec_tag_match_T_54"} : i1
    %324 = hw.array_get %52[%299] : !hw.array<8xi1>, i3
    %325 = comb.xor bin %297, %true {sv.namehint = "_hitVec_T_65"} : i1
    %326 = comb.and bin %41, %319, %322, %323, %324, %v_2, %325 {sv.namehint = "hitVec_2_2"} : i1
    %327 = comb.icmp bin eq %57, %300 {sv.namehint = "hitVec_tag_match_hi_11"} : i9
    %328 = comb.icmp bin eq %59, %302 {sv.namehint = "hitVec_tag_match_mi_11"} : i9
    %329 = comb.icmp bin eq %61, %304 {sv.namehint = "hitVec_tag_match_lo_11"} : i6
    %330 = comb.or bin %63, %328 {sv.namehint = "_hitVec_tag_match_T_56"} : i1
    %331 = comb.or bin %65, %329 {sv.namehint = "_hitVec_tag_match_T_59"} : i1
    %332 = hw.array_get %67[%299] : !hw.array<8xi1>, i3
    %333 = comb.xor bin %298, %true {sv.namehint = "_hitVec_T_70"} : i1
    %334 = comb.and bin %56, %327, %330, %331, %332, %v_3, %333 {sv.namehint = "hitVec_2_3"} : i1
    %hitVecReg_2_0 = seq.firreg %335 clock %clock : i1
    %hitVecReg_2_1 = seq.firreg %336 clock %clock : i1
    %hitVecReg_2_2 = seq.firreg %337 clock %clock : i1
    %hitVecReg_2_3 = seq.firreg %338 clock %clock : i1
    %335 = comb.mux bin %io_r_req_2_valid, %310, %hitVecReg_2_0 : i1
    %336 = comb.mux bin %io_r_req_2_valid, %318, %hitVecReg_2_1 : i1
    %337 = comb.mux bin %io_r_req_2_valid, %326, %hitVecReg_2_2 : i1
    %338 = comb.mux bin %io_r_req_2_valid, %334, %hitVecReg_2_3 : i1
    %io_r_resp_2_valid_REG = seq.firreg %io_r_req_2_valid clock %clock : i1
    %339 = comb.concat %hitVecReg_2_0, %hitVecReg_2_1, %hitVecReg_2_2, %hitVecReg_2_3 {sv.namehint = "_io_r_resp_2_bits_hit_T"} : i1, i1, i1, i1
    %340 = comb.icmp bin ne %339, %c0_i4 {sv.namehint = "_io_r_resp_2_bits_hit_T_1"} : i4
    %341 = comb.mux bin %18, %302, %78 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_4"} : i9
    %342 = comb.extract %io_r_req_2_bits_vpn from 0 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_39"} : (i27) -> i9
    %343 = hw.array_get %82[%299] : !hw.array<8xi3>, i3
    %344 = comb.concat %81, %343 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_9"} : i6, i3
    %345 = comb.mux bin %20, %342, %344 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_10"} : i9
    %346 = comb.concat %77, %341, %345 {sv.namehint = "io_r_resp_2_bits_ppn_0_ppn_res"} : i6, i9, i9
    %347 = comb.mux bin %33, %302, %88 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_15"} : i9
    %348 = hw.array_get %91[%299] : !hw.array<8xi3>, i3
    %349 = comb.concat %90, %348 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_20"} : i6, i3
    %350 = comb.mux bin %35, %342, %349 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_21"} : i9
    %351 = comb.concat %87, %347, %350 {sv.namehint = "io_r_resp_2_bits_ppn_0_ppn_res_1"} : i6, i9, i9
    %352 = comb.mux bin %48, %302, %97 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_26"} : i9
    %353 = hw.array_get %100[%299] : !hw.array<8xi3>, i3
    %354 = comb.concat %99, %353 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_31"} : i6, i3
    %355 = comb.mux bin %50, %342, %354 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_32"} : i9
    %356 = comb.concat %96, %352, %355 {sv.namehint = "io_r_resp_2_bits_ppn_0_ppn_res_2"} : i6, i9, i9
    %357 = comb.mux bin %63, %302, %106 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_37"} : i9
    %358 = hw.array_get %109[%299] : !hw.array<8xi3>, i3
    %359 = comb.concat %108, %358 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_42"} : i6, i3
    %360 = comb.mux bin %65, %342, %359 {sv.namehint = "_io_r_resp_2_bits_ppn_0_ppn_res_T_43"} : i9
    %361 = comb.concat %105, %357, %360 {sv.namehint = "io_r_resp_2_bits_ppn_0_ppn_res_3"} : i6, i9, i9
    %362 = comb.mux bin %310, %346, %c0_i24 {sv.namehint = "io_r_resp_2_bits_ppn_0_xs_0"} : i24
    %363 = comb.mux bin %318, %351, %c0_i24 {sv.namehint = "io_r_resp_2_bits_ppn_0_xs_1"} : i24
    %364 = comb.mux bin %326, %356, %c0_i24 {sv.namehint = "io_r_resp_2_bits_ppn_0_xs_2"} : i24
    %365 = comb.mux bin %334, %361, %c0_i24 {sv.namehint = "io_r_resp_2_bits_ppn_0_xs_3"} : i24
    %366 = comb.or bin %362, %363, %364, %365 {sv.namehint = "_io_r_resp_2_bits_ppn_0_WIRE_2"} : i24
    %io_r_resp_2_bits_ppn_0_r = seq.firreg %367 clock %clock : i24
    %367 = comb.mux bin %io_r_req_2_valid, %366, %io_r_resp_2_bits_ppn_0_r : i24
    %368 = comb.and %310, %entries_0_perm_pf {sv.namehint = "io_r_resp_2_bits_perm_0_xs_0_pf"} : i1
    %369 = comb.and %310, %entries_0_perm_af {sv.namehint = "io_r_resp_2_bits_perm_0_xs_0_af"} : i1
    %370 = comb.and %310, %entries_0_perm_d {sv.namehint = "io_r_resp_2_bits_perm_0_xs_0_d"} : i1
    %371 = comb.and %310, %entries_0_perm_a {sv.namehint = "io_r_resp_2_bits_perm_0_xs_0_a"} : i1
    %372 = comb.and %310, %entries_0_perm_g {sv.namehint = "io_r_resp_2_bits_perm_0_xs_0_g"} : i1
    %373 = comb.and %310, %entries_0_perm_u {sv.namehint = "io_r_resp_2_bits_perm_0_xs_0_u"} : i1
    %374 = comb.and %310, %entries_0_perm_x {sv.namehint = "io_r_resp_2_bits_perm_0_xs_0_x"} : i1
    %375 = comb.and %318, %entries_1_perm_pf {sv.namehint = "io_r_resp_2_bits_perm_0_xs_1_pf"} : i1
    %376 = comb.and %318, %entries_1_perm_af {sv.namehint = "io_r_resp_2_bits_perm_0_xs_1_af"} : i1
    %377 = comb.and %318, %entries_1_perm_d {sv.namehint = "io_r_resp_2_bits_perm_0_xs_1_d"} : i1
    %378 = comb.and %318, %entries_1_perm_a {sv.namehint = "io_r_resp_2_bits_perm_0_xs_1_a"} : i1
    %379 = comb.and %318, %entries_1_perm_g {sv.namehint = "io_r_resp_2_bits_perm_0_xs_1_g"} : i1
    %380 = comb.and %318, %entries_1_perm_u {sv.namehint = "io_r_resp_2_bits_perm_0_xs_1_u"} : i1
    %381 = comb.and %318, %entries_1_perm_x {sv.namehint = "io_r_resp_2_bits_perm_0_xs_1_x"} : i1
    %382 = comb.and %326, %entries_2_perm_pf {sv.namehint = "io_r_resp_2_bits_perm_0_xs_2_pf"} : i1
    %383 = comb.and %326, %entries_2_perm_af {sv.namehint = "io_r_resp_2_bits_perm_0_xs_2_af"} : i1
    %384 = comb.and %326, %entries_2_perm_d {sv.namehint = "io_r_resp_2_bits_perm_0_xs_2_d"} : i1
    %385 = comb.and %326, %entries_2_perm_a {sv.namehint = "io_r_resp_2_bits_perm_0_xs_2_a"} : i1
    %386 = comb.and %326, %entries_2_perm_g {sv.namehint = "io_r_resp_2_bits_perm_0_xs_2_g"} : i1
    %387 = comb.and %326, %entries_2_perm_u {sv.namehint = "io_r_resp_2_bits_perm_0_xs_2_u"} : i1
    %388 = comb.and %326, %entries_2_perm_x {sv.namehint = "io_r_resp_2_bits_perm_0_xs_2_x"} : i1
    %389 = comb.and %334, %entries_3_perm_pf {sv.namehint = "io_r_resp_2_bits_perm_0_xs_3_pf"} : i1
    %390 = comb.and %334, %entries_3_perm_af {sv.namehint = "io_r_resp_2_bits_perm_0_xs_3_af"} : i1
    %391 = comb.and %334, %entries_3_perm_d {sv.namehint = "io_r_resp_2_bits_perm_0_xs_3_d"} : i1
    %392 = comb.and %334, %entries_3_perm_a {sv.namehint = "io_r_resp_2_bits_perm_0_xs_3_a"} : i1
    %393 = comb.and %334, %entries_3_perm_g {sv.namehint = "io_r_resp_2_bits_perm_0_xs_3_g"} : i1
    %394 = comb.and %334, %entries_3_perm_u {sv.namehint = "io_r_resp_2_bits_perm_0_xs_3_u"} : i1
    %395 = comb.and %334, %entries_3_perm_x {sv.namehint = "io_r_resp_2_bits_perm_0_xs_3_x"} : i1
    %396 = comb.concat %368, %369, %370, %371, %372, %373, %374 : i1, i1, i1, i1, i1, i1, i1
    %397 = comb.concat %375, %376, %377, %378, %379, %380, %381 : i1, i1, i1, i1, i1, i1, i1
    %398 = comb.concat %382, %383, %384, %385, %386, %387, %388 : i1, i1, i1, i1, i1, i1, i1
    %399 = comb.concat %389, %390, %391, %392, %393, %394, %395 : i1, i1, i1, i1, i1, i1, i1
    %400 = comb.or %396, %397, %398, %399 : i7
    %401 = comb.extract %400 from 0 {sv.namehint = "_io_r_resp_2_bits_perm_0_WIRE_4_x"} : (i7) -> i1
    %402 = comb.extract %400 from 1 {sv.namehint = "_io_r_resp_2_bits_perm_0_WIRE_4_u"} : (i7) -> i1
    %403 = comb.extract %400 from 3 {sv.namehint = "_io_r_resp_2_bits_perm_0_WIRE_4_a"} : (i7) -> i1
    %404 = comb.extract %400 from 5 {sv.namehint = "_io_r_resp_2_bits_perm_0_WIRE_4_af"} : (i7) -> i1
    %405 = comb.extract %400 from 6 {sv.namehint = "_io_r_resp_2_bits_perm_0_WIRE_4_pf"} : (i7) -> i1
    %io_r_resp_2_bits_perm_0_r_pf = seq.firreg %406 clock %clock : i1
    %io_r_resp_2_bits_perm_0_r_af = seq.firreg %407 clock %clock : i1
    %io_r_resp_2_bits_perm_0_r_a = seq.firreg %408 clock %clock : i1
    %io_r_resp_2_bits_perm_0_r_u = seq.firreg %409 clock %clock : i1
    %io_r_resp_2_bits_perm_0_r_x = seq.firreg %410 clock %clock : i1
    %406 = comb.mux bin %io_r_req_2_valid, %405, %io_r_resp_2_bits_perm_0_r_pf : i1
    %407 = comb.mux bin %io_r_req_2_valid, %404, %io_r_resp_2_bits_perm_0_r_af : i1
    %408 = comb.mux bin %io_r_req_2_valid, %403, %io_r_resp_2_bits_perm_0_r_a : i1
    %409 = comb.mux bin %io_r_req_2_valid, %402, %io_r_resp_2_bits_perm_0_r_u : i1
    %410 = comb.mux bin %io_r_req_2_valid, %401, %io_r_resp_2_bits_perm_0_r_x : i1
    %411 = comb.concat %hitVecReg_2_0, %hitVecReg_2_1, %hitVecReg_2_2, %hitVecReg_2_3 {sv.namehint = "_io_access_2_touch_ways_valid_T"} : i1, i1, i1, i1
    %412 = comb.icmp bin ne %411, %c0_i4 {sv.namehint = "_io_access_2_touch_ways_valid_T_1"} : i4
    %413 = comb.and bin %io_r_resp_2_valid_REG, %412 {sv.namehint = "_io_access_2_touch_ways_valid_T_2"} : i1
    %414 = comb.concat %hitVecReg_2_3, %hitVecReg_2_2 {sv.namehint = "io_access_2_touch_ways_bits_hi_1"} : i1, i1
    %415 = comb.icmp bin ne %414, %c0_i2 {sv.namehint = "_io_access_2_touch_ways_bits_T_1"} : i2
    %416 = comb.or %hitVecReg_2_3, %hitVecReg_2_1 {sv.namehint = "_io_access_2_touch_ways_bits_T_3"} : i1
    %417 = comb.concat %415, %416 {sv.namehint = "_io_access_2_touch_ways_bits_T_4"} : i1, i1
    %418 = comb.mux bin %io_w_valid, %1, %c0_i4 {sv.namehint = "refill_mask_3"} : i4
    %419 = comb.extract %418 from 0 {sv.namehint = "_hitVec_T_72"} : (i4) -> i1
    %420 = comb.extract %418 from 1 {sv.namehint = "_hitVec_T_73"} : (i4) -> i1
    %421 = comb.extract %418 from 2 {sv.namehint = "_hitVec_T_74"} : (i4) -> i1
    %422 = comb.extract %418 from 3 {sv.namehint = "_hitVec_T_75"} : (i4) -> i1
    %423 = comb.extract %io_r_req_3_bits_vpn from 0 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_41"} : (i27) -> i3
    %424 = comb.extract %io_r_req_3_bits_vpn from 18 {sv.namehint = "_hitVec_tag_match_hi_T_31"} : (i27) -> i9
    %425 = comb.icmp bin eq %9, %424 {sv.namehint = "hitVec_tag_match_hi_12"} : i9
    %426 = comb.extract %io_r_req_3_bits_vpn from 9 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_35"} : (i27) -> i9
    %427 = comb.icmp bin eq %12, %426 {sv.namehint = "hitVec_tag_match_mi_12"} : i9
    %428 = comb.extract %io_r_req_3_bits_vpn from 3 {sv.namehint = "_hitVec_tag_match_lo_T_31"} : (i27) -> i6
    %429 = comb.icmp bin eq %15, %428 {sv.namehint = "hitVec_tag_match_lo_12"} : i6
    %430 = comb.or bin %18, %427 {sv.namehint = "_hitVec_tag_match_T_61"} : i1
    %431 = comb.or bin %20, %429 {sv.namehint = "_hitVec_tag_match_T_64"} : i1
    %432 = hw.array_get %22[%423] : !hw.array<8xi1>, i3
    %433 = comb.xor bin %419, %true {sv.namehint = "_hitVec_T_79"} : i1
    %434 = comb.and bin %7, %425, %430, %431, %432, %v_0, %433 {sv.namehint = "hitVec_3_0"} : i1
    %435 = comb.icmp bin eq %27, %424 {sv.namehint = "hitVec_tag_match_hi_13"} : i9
    %436 = comb.icmp bin eq %29, %426 {sv.namehint = "hitVec_tag_match_mi_13"} : i9
    %437 = comb.icmp bin eq %31, %428 {sv.namehint = "hitVec_tag_match_lo_13"} : i6
    %438 = comb.or bin %33, %436 {sv.namehint = "_hitVec_tag_match_T_66"} : i1
    %439 = comb.or bin %35, %437 {sv.namehint = "_hitVec_tag_match_T_69"} : i1
    %440 = hw.array_get %37[%423] : !hw.array<8xi1>, i3
    %441 = comb.xor bin %420, %true {sv.namehint = "_hitVec_T_84"} : i1
    %442 = comb.and bin %26, %435, %438, %439, %440, %v_1, %441 {sv.namehint = "hitVec_3_1"} : i1
    %443 = comb.icmp bin eq %42, %424 {sv.namehint = "hitVec_tag_match_hi_14"} : i9
    %444 = comb.icmp bin eq %44, %426 {sv.namehint = "hitVec_tag_match_mi_14"} : i9
    %445 = comb.icmp bin eq %46, %428 {sv.namehint = "hitVec_tag_match_lo_14"} : i6
    %446 = comb.or bin %48, %444 {sv.namehint = "_hitVec_tag_match_T_71"} : i1
    %447 = comb.or bin %50, %445 {sv.namehint = "_hitVec_tag_match_T_74"} : i1
    %448 = hw.array_get %52[%423] : !hw.array<8xi1>, i3
    %449 = comb.xor bin %421, %true {sv.namehint = "_hitVec_T_89"} : i1
    %450 = comb.and bin %41, %443, %446, %447, %448, %v_2, %449 {sv.namehint = "hitVec_3_2"} : i1
    %451 = comb.icmp bin eq %57, %424 {sv.namehint = "hitVec_tag_match_hi_15"} : i9
    %452 = comb.icmp bin eq %59, %426 {sv.namehint = "hitVec_tag_match_mi_15"} : i9
    %453 = comb.icmp bin eq %61, %428 {sv.namehint = "hitVec_tag_match_lo_15"} : i6
    %454 = comb.or bin %63, %452 {sv.namehint = "_hitVec_tag_match_T_76"} : i1
    %455 = comb.or bin %65, %453 {sv.namehint = "_hitVec_tag_match_T_79"} : i1
    %456 = hw.array_get %67[%423] : !hw.array<8xi1>, i3
    %457 = comb.xor bin %422, %true {sv.namehint = "_hitVec_T_94"} : i1
    %458 = comb.and bin %56, %451, %454, %455, %456, %v_3, %457 {sv.namehint = "hitVec_3_3"} : i1
    %hitVecReg_3_0 = seq.firreg %459 clock %clock : i1
    %hitVecReg_3_1 = seq.firreg %460 clock %clock : i1
    %hitVecReg_3_2 = seq.firreg %461 clock %clock : i1
    %hitVecReg_3_3 = seq.firreg %462 clock %clock : i1
    %459 = comb.mux bin %io_r_req_3_valid, %434, %hitVecReg_3_0 : i1
    %460 = comb.mux bin %io_r_req_3_valid, %442, %hitVecReg_3_1 : i1
    %461 = comb.mux bin %io_r_req_3_valid, %450, %hitVecReg_3_2 : i1
    %462 = comb.mux bin %io_r_req_3_valid, %458, %hitVecReg_3_3 : i1
    %io_r_resp_3_valid_REG = seq.firreg %io_r_req_3_valid clock %clock : i1
    %463 = comb.concat %hitVecReg_3_0, %hitVecReg_3_1, %hitVecReg_3_2, %hitVecReg_3_3 {sv.namehint = "_io_r_resp_3_bits_hit_T"} : i1, i1, i1, i1
    %464 = comb.icmp bin ne %463, %c0_i4 {sv.namehint = "_io_r_resp_3_bits_hit_T_1"} : i4
    %465 = comb.mux bin %18, %426, %78 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_4"} : i9
    %466 = comb.extract %io_r_req_3_bits_vpn from 0 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_39"} : (i27) -> i9
    %467 = hw.array_get %82[%423] : !hw.array<8xi3>, i3
    %468 = comb.concat %81, %467 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_9"} : i6, i3
    %469 = comb.mux bin %20, %466, %468 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_10"} : i9
    %470 = comb.concat %77, %465, %469 {sv.namehint = "io_r_resp_3_bits_ppn_0_ppn_res"} : i6, i9, i9
    %471 = comb.mux bin %33, %426, %88 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_15"} : i9
    %472 = hw.array_get %91[%423] : !hw.array<8xi3>, i3
    %473 = comb.concat %90, %472 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_20"} : i6, i3
    %474 = comb.mux bin %35, %466, %473 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_21"} : i9
    %475 = comb.concat %87, %471, %474 {sv.namehint = "io_r_resp_3_bits_ppn_0_ppn_res_1"} : i6, i9, i9
    %476 = comb.mux bin %48, %426, %97 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_26"} : i9
    %477 = hw.array_get %100[%423] : !hw.array<8xi3>, i3
    %478 = comb.concat %99, %477 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_31"} : i6, i3
    %479 = comb.mux bin %50, %466, %478 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_32"} : i9
    %480 = comb.concat %96, %476, %479 {sv.namehint = "io_r_resp_3_bits_ppn_0_ppn_res_2"} : i6, i9, i9
    %481 = comb.mux bin %63, %426, %106 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_37"} : i9
    %482 = hw.array_get %109[%423] : !hw.array<8xi3>, i3
    %483 = comb.concat %108, %482 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_42"} : i6, i3
    %484 = comb.mux bin %65, %466, %483 {sv.namehint = "_io_r_resp_3_bits_ppn_0_ppn_res_T_43"} : i9
    %485 = comb.concat %105, %481, %484 {sv.namehint = "io_r_resp_3_bits_ppn_0_ppn_res_3"} : i6, i9, i9
    %486 = comb.mux bin %434, %470, %c0_i24 {sv.namehint = "io_r_resp_3_bits_ppn_0_xs_0"} : i24
    %487 = comb.mux bin %442, %475, %c0_i24 {sv.namehint = "io_r_resp_3_bits_ppn_0_xs_1"} : i24
    %488 = comb.mux bin %450, %480, %c0_i24 {sv.namehint = "io_r_resp_3_bits_ppn_0_xs_2"} : i24
    %489 = comb.mux bin %458, %485, %c0_i24 {sv.namehint = "io_r_resp_3_bits_ppn_0_xs_3"} : i24
    %490 = comb.or bin %486, %487, %488, %489 {sv.namehint = "_io_r_resp_3_bits_ppn_0_WIRE_2"} : i24
    %io_r_resp_3_bits_ppn_0_r = seq.firreg %491 clock %clock : i24
    %491 = comb.mux bin %io_r_req_3_valid, %490, %io_r_resp_3_bits_ppn_0_r : i24
    %492 = comb.and %434, %entries_0_perm_pf {sv.namehint = "io_r_resp_3_bits_perm_0_xs_0_pf"} : i1
    %493 = comb.and %434, %entries_0_perm_af {sv.namehint = "io_r_resp_3_bits_perm_0_xs_0_af"} : i1
    %494 = comb.and %434, %entries_0_perm_d {sv.namehint = "io_r_resp_3_bits_perm_0_xs_0_d"} : i1
    %495 = comb.and %434, %entries_0_perm_a {sv.namehint = "io_r_resp_3_bits_perm_0_xs_0_a"} : i1
    %496 = comb.and %434, %entries_0_perm_g {sv.namehint = "io_r_resp_3_bits_perm_0_xs_0_g"} : i1
    %497 = comb.and %434, %entries_0_perm_u {sv.namehint = "io_r_resp_3_bits_perm_0_xs_0_u"} : i1
    %498 = comb.and %434, %entries_0_perm_x {sv.namehint = "io_r_resp_3_bits_perm_0_xs_0_x"} : i1
    %499 = comb.and %442, %entries_1_perm_pf {sv.namehint = "io_r_resp_3_bits_perm_0_xs_1_pf"} : i1
    %500 = comb.and %442, %entries_1_perm_af {sv.namehint = "io_r_resp_3_bits_perm_0_xs_1_af"} : i1
    %501 = comb.and %442, %entries_1_perm_d {sv.namehint = "io_r_resp_3_bits_perm_0_xs_1_d"} : i1
    %502 = comb.and %442, %entries_1_perm_a {sv.namehint = "io_r_resp_3_bits_perm_0_xs_1_a"} : i1
    %503 = comb.and %442, %entries_1_perm_g {sv.namehint = "io_r_resp_3_bits_perm_0_xs_1_g"} : i1
    %504 = comb.and %442, %entries_1_perm_u {sv.namehint = "io_r_resp_3_bits_perm_0_xs_1_u"} : i1
    %505 = comb.and %442, %entries_1_perm_x {sv.namehint = "io_r_resp_3_bits_perm_0_xs_1_x"} : i1
    %506 = comb.and %450, %entries_2_perm_pf {sv.namehint = "io_r_resp_3_bits_perm_0_xs_2_pf"} : i1
    %507 = comb.and %450, %entries_2_perm_af {sv.namehint = "io_r_resp_3_bits_perm_0_xs_2_af"} : i1
    %508 = comb.and %450, %entries_2_perm_d {sv.namehint = "io_r_resp_3_bits_perm_0_xs_2_d"} : i1
    %509 = comb.and %450, %entries_2_perm_a {sv.namehint = "io_r_resp_3_bits_perm_0_xs_2_a"} : i1
    %510 = comb.and %450, %entries_2_perm_g {sv.namehint = "io_r_resp_3_bits_perm_0_xs_2_g"} : i1
    %511 = comb.and %450, %entries_2_perm_u {sv.namehint = "io_r_resp_3_bits_perm_0_xs_2_u"} : i1
    %512 = comb.and %450, %entries_2_perm_x {sv.namehint = "io_r_resp_3_bits_perm_0_xs_2_x"} : i1
    %513 = comb.and %458, %entries_3_perm_pf {sv.namehint = "io_r_resp_3_bits_perm_0_xs_3_pf"} : i1
    %514 = comb.and %458, %entries_3_perm_af {sv.namehint = "io_r_resp_3_bits_perm_0_xs_3_af"} : i1
    %515 = comb.and %458, %entries_3_perm_d {sv.namehint = "io_r_resp_3_bits_perm_0_xs_3_d"} : i1
    %516 = comb.and %458, %entries_3_perm_a {sv.namehint = "io_r_resp_3_bits_perm_0_xs_3_a"} : i1
    %517 = comb.and %458, %entries_3_perm_g {sv.namehint = "io_r_resp_3_bits_perm_0_xs_3_g"} : i1
    %518 = comb.and %458, %entries_3_perm_u {sv.namehint = "io_r_resp_3_bits_perm_0_xs_3_u"} : i1
    %519 = comb.and %458, %entries_3_perm_x {sv.namehint = "io_r_resp_3_bits_perm_0_xs_3_x"} : i1
    %520 = comb.concat %492, %493, %494, %495, %496, %497, %498 : i1, i1, i1, i1, i1, i1, i1
    %521 = comb.concat %499, %500, %501, %502, %503, %504, %505 : i1, i1, i1, i1, i1, i1, i1
    %522 = comb.concat %506, %507, %508, %509, %510, %511, %512 : i1, i1, i1, i1, i1, i1, i1
    %523 = comb.concat %513, %514, %515, %516, %517, %518, %519 : i1, i1, i1, i1, i1, i1, i1
    %524 = comb.or %520, %521, %522, %523 : i7
    %525 = comb.extract %524 from 0 {sv.namehint = "_io_r_resp_3_bits_perm_0_WIRE_4_x"} : (i7) -> i1
    %526 = comb.extract %524 from 1 {sv.namehint = "_io_r_resp_3_bits_perm_0_WIRE_4_u"} : (i7) -> i1
    %527 = comb.extract %524 from 3 {sv.namehint = "_io_r_resp_3_bits_perm_0_WIRE_4_a"} : (i7) -> i1
    %528 = comb.extract %524 from 5 {sv.namehint = "_io_r_resp_3_bits_perm_0_WIRE_4_af"} : (i7) -> i1
    %529 = comb.extract %524 from 6 {sv.namehint = "_io_r_resp_3_bits_perm_0_WIRE_4_pf"} : (i7) -> i1
    %io_r_resp_3_bits_perm_0_r_pf = seq.firreg %530 clock %clock : i1
    %io_r_resp_3_bits_perm_0_r_af = seq.firreg %531 clock %clock : i1
    %io_r_resp_3_bits_perm_0_r_a = seq.firreg %532 clock %clock : i1
    %io_r_resp_3_bits_perm_0_r_u = seq.firreg %533 clock %clock : i1
    %io_r_resp_3_bits_perm_0_r_x = seq.firreg %534 clock %clock : i1
    %530 = comb.mux bin %io_r_req_3_valid, %529, %io_r_resp_3_bits_perm_0_r_pf : i1
    %531 = comb.mux bin %io_r_req_3_valid, %528, %io_r_resp_3_bits_perm_0_r_af : i1
    %532 = comb.mux bin %io_r_req_3_valid, %527, %io_r_resp_3_bits_perm_0_r_a : i1
    %533 = comb.mux bin %io_r_req_3_valid, %526, %io_r_resp_3_bits_perm_0_r_u : i1
    %534 = comb.mux bin %io_r_req_3_valid, %525, %io_r_resp_3_bits_perm_0_r_x : i1
    %535 = comb.concat %hitVecReg_3_0, %hitVecReg_3_1, %hitVecReg_3_2, %hitVecReg_3_3 {sv.namehint = "_io_access_3_touch_ways_valid_T"} : i1, i1, i1, i1
    %536 = comb.icmp bin ne %535, %c0_i4 {sv.namehint = "_io_access_3_touch_ways_valid_T_1"} : i4
    %537 = comb.and bin %io_r_resp_3_valid_REG, %536 {sv.namehint = "_io_access_3_touch_ways_valid_T_2"} : i1
    %538 = comb.concat %hitVecReg_3_3, %hitVecReg_3_2 {sv.namehint = "io_access_3_touch_ways_bits_hi_1"} : i1, i1
    %539 = comb.icmp bin ne %538, %c0_i2 {sv.namehint = "_io_access_3_touch_ways_bits_T_1"} : i2
    %540 = comb.or %hitVecReg_3_3, %hitVecReg_3_1 {sv.namehint = "_io_access_3_touch_ways_bits_T_3"} : i1
    %541 = comb.concat %539, %540 {sv.namehint = "_io_access_3_touch_ways_bits_T_4"} : i1, i1
    %542 = comb.icmp bin eq %io_w_bits_wayIdx, %c0_i2 : i2
    %543 = comb.and bin %io_w_valid, %542 : i1
    %544 = comb.or %543, %v_0 : i1
    %545 = comb.icmp bin eq %io_w_bits_wayIdx, %c1_i2 : i2
    %546 = comb.and bin %io_w_valid, %545 : i1
    %547 = comb.or %546, %v_1 : i1
    %548 = comb.icmp bin eq %io_w_bits_wayIdx, %c-2_i2 : i2
    %549 = comb.and bin %io_w_valid, %548 : i1
    %550 = comb.or %549, %v_2 : i1
    %551 = comb.icmp bin eq %io_w_bits_wayIdx, %c-1_i2 : i2
    %552 = comb.and bin %io_w_valid, %551 : i1
    %553 = comb.or %552, %v_3 : i1
    %554 = comb.mux bin %543, %io_w_bits_data_entry_tag, %entries_0_tag : i24
    %555 = comb.mux bin %546, %io_w_bits_data_entry_tag, %entries_1_tag : i24
    %556 = comb.mux bin %549, %io_w_bits_data_entry_tag, %entries_2_tag : i24
    %557 = comb.mux bin %552, %io_w_bits_data_entry_tag, %entries_3_tag : i24
    %558 = comb.mux bin %543, %io_csr_satp_asid, %entries_0_asid : i16
    %559 = comb.mux bin %546, %io_csr_satp_asid, %entries_1_asid : i16
    %560 = comb.mux bin %549, %io_csr_satp_asid, %entries_2_asid : i16
    %561 = comb.mux bin %552, %io_csr_satp_asid, %entries_3_asid : i16
    %562 = comb.icmp bin eq %io_w_bits_data_entry_level, %c0_i2 {sv.namehint = "_entries_level_T"} : i2
    %563 = comb.replicate %562 {sv.namehint = "_entries_level_T_1"} : (i1) -> i2
    %564 = comb.icmp bin eq %io_w_bits_data_entry_level, %c1_i2 {sv.namehint = "_entries_level_T_2"} : i2
    %565 = comb.mux bin %564, %c1_i2, %563 {sv.namehint = "_entries_level_T_3"} : i2
    %566 = comb.icmp bin eq %io_w_bits_data_entry_level, %c-2_i2 {sv.namehint = "_entries_level_T_4"} : i2
    %567 = comb.mux bin %566, %c0_i2, %565 {sv.namehint = "_entries_level_T_5"} : i2
    %568 = comb.mux bin %543, %567, %entries_0_level : i2
    %569 = comb.mux bin %546, %567, %entries_1_level : i2
    %570 = comb.mux bin %549, %567, %entries_2_level : i2
    %571 = comb.mux bin %552, %567, %entries_3_level : i2
    %572 = comb.mux bin %543, %io_w_bits_data_entry_ppn, %entries_0_ppn : i21
    %573 = comb.mux bin %546, %io_w_bits_data_entry_ppn, %entries_1_ppn : i21
    %574 = comb.mux bin %549, %io_w_bits_data_entry_ppn, %entries_2_ppn : i21
    %575 = comb.mux bin %552, %io_w_bits_data_entry_ppn, %entries_3_ppn : i21
    %576 = comb.mux bin %543, %io_w_bits_data_pf, %entries_0_perm_pf : i1
    %577 = comb.mux bin %546, %io_w_bits_data_pf, %entries_1_perm_pf : i1
    %578 = comb.mux bin %549, %io_w_bits_data_pf, %entries_2_perm_pf : i1
    %579 = comb.mux bin %552, %io_w_bits_data_pf, %entries_3_perm_pf : i1
    %580 = comb.mux bin %543, %io_w_bits_data_af, %entries_0_perm_af : i1
    %581 = comb.mux bin %546, %io_w_bits_data_af, %entries_1_perm_af : i1
    %582 = comb.mux bin %549, %io_w_bits_data_af, %entries_2_perm_af : i1
    %583 = comb.mux bin %552, %io_w_bits_data_af, %entries_3_perm_af : i1
    %584 = comb.mux bin %543, %io_w_bits_data_entry_perm_d, %entries_0_perm_d : i1
    %585 = comb.mux bin %546, %io_w_bits_data_entry_perm_d, %entries_1_perm_d : i1
    %586 = comb.mux bin %549, %io_w_bits_data_entry_perm_d, %entries_2_perm_d : i1
    %587 = comb.mux bin %552, %io_w_bits_data_entry_perm_d, %entries_3_perm_d : i1
    %588 = comb.mux bin %543, %io_w_bits_data_entry_perm_a, %entries_0_perm_a : i1
    %589 = comb.mux bin %546, %io_w_bits_data_entry_perm_a, %entries_1_perm_a : i1
    %590 = comb.mux bin %549, %io_w_bits_data_entry_perm_a, %entries_2_perm_a : i1
    %591 = comb.mux bin %552, %io_w_bits_data_entry_perm_a, %entries_3_perm_a : i1
    %592 = comb.mux bin %543, %io_w_bits_data_entry_perm_g, %entries_0_perm_g : i1
    %593 = comb.mux bin %546, %io_w_bits_data_entry_perm_g, %entries_1_perm_g : i1
    %594 = comb.mux bin %549, %io_w_bits_data_entry_perm_g, %entries_2_perm_g : i1
    %595 = comb.mux bin %552, %io_w_bits_data_entry_perm_g, %entries_3_perm_g : i1
    %596 = comb.mux bin %543, %io_w_bits_data_entry_perm_u, %entries_0_perm_u : i1
    %597 = comb.mux bin %546, %io_w_bits_data_entry_perm_u, %entries_1_perm_u : i1
    %598 = comb.mux bin %549, %io_w_bits_data_entry_perm_u, %entries_2_perm_u : i1
    %599 = comb.mux bin %552, %io_w_bits_data_entry_perm_u, %entries_3_perm_u : i1
    %600 = comb.mux bin %543, %io_w_bits_data_entry_perm_x, %entries_0_perm_x : i1
    %601 = comb.mux bin %546, %io_w_bits_data_entry_perm_x, %entries_1_perm_x : i1
    %602 = comb.mux bin %549, %io_w_bits_data_entry_perm_x, %entries_2_perm_x : i1
    %603 = comb.mux bin %552, %io_w_bits_data_entry_perm_x, %entries_3_perm_x : i1
    %604 = comb.mux bin %543, %io_w_bits_data_entry_perm_w, %entries_0_perm_w : i1
    %605 = comb.mux bin %546, %io_w_bits_data_entry_perm_w, %entries_1_perm_w : i1
    %606 = comb.mux bin %549, %io_w_bits_data_entry_perm_w, %entries_2_perm_w : i1
    %607 = comb.mux bin %552, %io_w_bits_data_entry_perm_w, %entries_3_perm_w : i1
    %608 = comb.mux bin %543, %io_w_bits_data_entry_perm_r, %entries_0_perm_r : i1
    %609 = comb.mux bin %546, %io_w_bits_data_entry_perm_r, %entries_1_perm_r : i1
    %610 = comb.mux bin %549, %io_w_bits_data_entry_perm_r, %entries_2_perm_r : i1
    %611 = comb.mux bin %552, %io_w_bits_data_entry_perm_r, %entries_3_perm_r : i1
    %612 = comb.mux bin %543, %io_w_bits_data_ppn_low_0, %entries_0_ppn_low_0 : i3
    %613 = comb.mux bin %543, %io_w_bits_data_ppn_low_1, %entries_0_ppn_low_1 : i3
    %614 = comb.mux bin %543, %io_w_bits_data_ppn_low_2, %entries_0_ppn_low_2 : i3
    %615 = comb.mux bin %543, %io_w_bits_data_ppn_low_3, %entries_0_ppn_low_3 : i3
    %616 = comb.mux bin %543, %io_w_bits_data_ppn_low_4, %entries_0_ppn_low_4 : i3
    %617 = comb.mux bin %543, %io_w_bits_data_ppn_low_5, %entries_0_ppn_low_5 : i3
    %618 = comb.mux bin %543, %io_w_bits_data_ppn_low_6, %entries_0_ppn_low_6 : i3
    %619 = comb.mux bin %543, %io_w_bits_data_ppn_low_7, %entries_0_ppn_low_7 : i3
    %620 = comb.mux bin %546, %io_w_bits_data_ppn_low_0, %entries_1_ppn_low_0 : i3
    %621 = comb.mux bin %546, %io_w_bits_data_ppn_low_1, %entries_1_ppn_low_1 : i3
    %622 = comb.mux bin %546, %io_w_bits_data_ppn_low_2, %entries_1_ppn_low_2 : i3
    %623 = comb.mux bin %546, %io_w_bits_data_ppn_low_3, %entries_1_ppn_low_3 : i3
    %624 = comb.mux bin %546, %io_w_bits_data_ppn_low_4, %entries_1_ppn_low_4 : i3
    %625 = comb.mux bin %546, %io_w_bits_data_ppn_low_5, %entries_1_ppn_low_5 : i3
    %626 = comb.mux bin %546, %io_w_bits_data_ppn_low_6, %entries_1_ppn_low_6 : i3
    %627 = comb.mux bin %546, %io_w_bits_data_ppn_low_7, %entries_1_ppn_low_7 : i3
    %628 = comb.mux bin %549, %io_w_bits_data_ppn_low_0, %entries_2_ppn_low_0 : i3
    %629 = comb.mux bin %549, %io_w_bits_data_ppn_low_1, %entries_2_ppn_low_1 : i3
    %630 = comb.mux bin %549, %io_w_bits_data_ppn_low_2, %entries_2_ppn_low_2 : i3
    %631 = comb.mux bin %549, %io_w_bits_data_ppn_low_3, %entries_2_ppn_low_3 : i3
    %632 = comb.mux bin %549, %io_w_bits_data_ppn_low_4, %entries_2_ppn_low_4 : i3
    %633 = comb.mux bin %549, %io_w_bits_data_ppn_low_5, %entries_2_ppn_low_5 : i3
    %634 = comb.mux bin %549, %io_w_bits_data_ppn_low_6, %entries_2_ppn_low_6 : i3
    %635 = comb.mux bin %549, %io_w_bits_data_ppn_low_7, %entries_2_ppn_low_7 : i3
    %636 = comb.mux bin %552, %io_w_bits_data_ppn_low_0, %entries_3_ppn_low_0 : i3
    %637 = comb.mux bin %552, %io_w_bits_data_ppn_low_1, %entries_3_ppn_low_1 : i3
    %638 = comb.mux bin %552, %io_w_bits_data_ppn_low_2, %entries_3_ppn_low_2 : i3
    %639 = comb.mux bin %552, %io_w_bits_data_ppn_low_3, %entries_3_ppn_low_3 : i3
    %640 = comb.mux bin %552, %io_w_bits_data_ppn_low_4, %entries_3_ppn_low_4 : i3
    %641 = comb.mux bin %552, %io_w_bits_data_ppn_low_5, %entries_3_ppn_low_5 : i3
    %642 = comb.mux bin %552, %io_w_bits_data_ppn_low_6, %entries_3_ppn_low_6 : i3
    %643 = comb.mux bin %552, %io_w_bits_data_ppn_low_7, %entries_3_ppn_low_7 : i3
    %644 = comb.mux bin %543, %io_w_bits_data_valididx_0, %entries_0_valididx_0 : i1
    %645 = comb.mux bin %543, %io_w_bits_data_valididx_1, %entries_0_valididx_1 : i1
    %646 = comb.mux bin %543, %io_w_bits_data_valididx_2, %entries_0_valididx_2 : i1
    %647 = comb.mux bin %543, %io_w_bits_data_valididx_3, %entries_0_valididx_3 : i1
    %648 = comb.mux bin %543, %io_w_bits_data_valididx_4, %entries_0_valididx_4 : i1
    %649 = comb.mux bin %543, %io_w_bits_data_valididx_5, %entries_0_valididx_5 : i1
    %650 = comb.mux bin %543, %io_w_bits_data_valididx_6, %entries_0_valididx_6 : i1
    %651 = comb.mux bin %543, %io_w_bits_data_valididx_7, %entries_0_valididx_7 : i1
    %652 = comb.mux bin %546, %io_w_bits_data_valididx_0, %entries_1_valididx_0 : i1
    %653 = comb.mux bin %546, %io_w_bits_data_valididx_1, %entries_1_valididx_1 : i1
    %654 = comb.mux bin %546, %io_w_bits_data_valididx_2, %entries_1_valididx_2 : i1
    %655 = comb.mux bin %546, %io_w_bits_data_valididx_3, %entries_1_valididx_3 : i1
    %656 = comb.mux bin %546, %io_w_bits_data_valididx_4, %entries_1_valididx_4 : i1
    %657 = comb.mux bin %546, %io_w_bits_data_valididx_5, %entries_1_valididx_5 : i1
    %658 = comb.mux bin %546, %io_w_bits_data_valididx_6, %entries_1_valididx_6 : i1
    %659 = comb.mux bin %546, %io_w_bits_data_valididx_7, %entries_1_valididx_7 : i1
    %660 = comb.mux bin %549, %io_w_bits_data_valididx_0, %entries_2_valididx_0 : i1
    %661 = comb.mux bin %549, %io_w_bits_data_valididx_1, %entries_2_valididx_1 : i1
    %662 = comb.mux bin %549, %io_w_bits_data_valididx_2, %entries_2_valididx_2 : i1
    %663 = comb.mux bin %549, %io_w_bits_data_valididx_3, %entries_2_valididx_3 : i1
    %664 = comb.mux bin %549, %io_w_bits_data_valididx_4, %entries_2_valididx_4 : i1
    %665 = comb.mux bin %549, %io_w_bits_data_valididx_5, %entries_2_valididx_5 : i1
    %666 = comb.mux bin %549, %io_w_bits_data_valididx_6, %entries_2_valididx_6 : i1
    %667 = comb.mux bin %549, %io_w_bits_data_valididx_7, %entries_2_valididx_7 : i1
    %668 = comb.mux bin %552, %io_w_bits_data_valididx_0, %entries_3_valididx_0 : i1
    %669 = comb.mux bin %552, %io_w_bits_data_valididx_1, %entries_3_valididx_1 : i1
    %670 = comb.mux bin %552, %io_w_bits_data_valididx_2, %entries_3_valididx_2 : i1
    %671 = comb.mux bin %552, %io_w_bits_data_valididx_3, %entries_3_valididx_3 : i1
    %672 = comb.mux bin %552, %io_w_bits_data_valididx_4, %entries_3_valididx_4 : i1
    %673 = comb.mux bin %552, %io_w_bits_data_valididx_5, %entries_3_valididx_5 : i1
    %674 = comb.mux bin %552, %io_w_bits_data_valididx_6, %entries_3_valididx_6 : i1
    %675 = comb.mux bin %552, %io_w_bits_data_valididx_7, %entries_3_valididx_7 : i1
    %refill_wayIdx_reg = seq.firreg %io_w_bits_wayIdx clock %clock : i2
    %REG = seq.firreg %io_w_valid clock %clock : i1
    %676 = comb.or %REG, %165 : i1
    %677 = comb.mux bin %REG, %refill_wayIdx_reg, %169 : i2
    %678 = comb.or %REG, %289 : i1
    %679 = comb.mux bin %REG, %refill_wayIdx_reg, %293 : i2
    %680 = comb.or %REG, %413 : i1
    %681 = comb.mux bin %REG, %refill_wayIdx_reg, %417 : i2
    %682 = comb.or %REG, %537 : i1
    %683 = comb.mux bin %REG, %refill_wayIdx_reg, %541 : i2
    %684 = comb.icmp bin eq %entries_0_asid, %io_sfence_bits_asid {sv.namehint = "sfenceHit_asid_hit"} : i16
    %685 = comb.extract %io_sfence_bits_addr from 12 {sv.namehint = "_sfenceHit_noasid_addr_low_hit_T_3"} : (i39) -> i3
    %686 = comb.extract %io_sfence_bits_addr from 30 {sv.namehint = "_sfenceHit_noasid_tag_match_hi_T_7"} : (i39) -> i9
    %687 = comb.icmp bin eq %9, %686 {sv.namehint = "sfenceHit_tag_match_hi"} : i9
    %688 = comb.extract %io_sfence_bits_addr from 21 {sv.namehint = "_sfenceHit_noasid_tag_match_mi_T_7"} : (i39) -> i9
    %689 = comb.icmp bin eq %12, %688 {sv.namehint = "sfenceHit_tag_match_mi"} : i9
    %690 = comb.extract %io_sfence_bits_addr from 15 {sv.namehint = "_sfenceHit_noasid_tag_match_lo_T_7"} : (i39) -> i6
    %691 = comb.icmp bin eq %15, %690 {sv.namehint = "sfenceHit_tag_match_lo"} : i6
    %692 = comb.or bin %18, %689 {sv.namehint = "_sfenceHit_tag_match_T_1"} : i1
    %693 = comb.or bin %20, %691 {sv.namehint = "_sfenceHit_tag_match_T_4"} : i1
    %694 = hw.array_get %22[%685] : !hw.array<8xi1>, i3
    %695 = comb.icmp bin eq %entries_1_asid, %io_sfence_bits_asid {sv.namehint = "sfenceHit_asid_hit_1"} : i16
    %696 = comb.icmp bin eq %27, %686 {sv.namehint = "sfenceHit_tag_match_hi_1"} : i9
    %697 = comb.icmp bin eq %29, %688 {sv.namehint = "sfenceHit_tag_match_mi_1"} : i9
    %698 = comb.icmp bin eq %31, %690 {sv.namehint = "sfenceHit_tag_match_lo_1"} : i6
    %699 = comb.or bin %33, %697 {sv.namehint = "_sfenceHit_tag_match_T_6"} : i1
    %700 = comb.or bin %35, %698 {sv.namehint = "_sfenceHit_tag_match_T_9"} : i1
    %701 = hw.array_get %37[%685] : !hw.array<8xi1>, i3
    %702 = comb.icmp bin eq %entries_2_asid, %io_sfence_bits_asid {sv.namehint = "sfenceHit_asid_hit_2"} : i16
    %703 = comb.icmp bin eq %42, %686 {sv.namehint = "sfenceHit_tag_match_hi_2"} : i9
    %704 = comb.icmp bin eq %44, %688 {sv.namehint = "sfenceHit_tag_match_mi_2"} : i9
    %705 = comb.icmp bin eq %46, %690 {sv.namehint = "sfenceHit_tag_match_lo_2"} : i6
    %706 = comb.or bin %48, %704 {sv.namehint = "_sfenceHit_tag_match_T_11"} : i1
    %707 = comb.or bin %50, %705 {sv.namehint = "_sfenceHit_tag_match_T_14"} : i1
    %708 = hw.array_get %52[%685] : !hw.array<8xi1>, i3
    %709 = comb.icmp bin eq %entries_3_asid, %io_sfence_bits_asid {sv.namehint = "sfenceHit_asid_hit_3"} : i16
    %710 = comb.icmp bin eq %57, %686 {sv.namehint = "sfenceHit_tag_match_hi_3"} : i9
    %711 = comb.icmp bin eq %59, %688 {sv.namehint = "sfenceHit_tag_match_mi_3"} : i9
    %712 = comb.icmp bin eq %61, %690 {sv.namehint = "sfenceHit_tag_match_lo_3"} : i6
    %713 = comb.or bin %63, %711 {sv.namehint = "_sfenceHit_tag_match_T_16"} : i1
    %714 = comb.or bin %65, %712 {sv.namehint = "_sfenceHit_tag_match_T_19"} : i1
    %715 = hw.array_get %67[%685] : !hw.array<8xi1>, i3
    %716 = comb.icmp bin eq %9, %686 {sv.namehint = "sfenceHit_noasid_tag_match_hi"} : i9
    %717 = comb.icmp bin eq %12, %688 {sv.namehint = "sfenceHit_noasid_tag_match_mi"} : i9
    %718 = comb.icmp bin eq %15, %690 {sv.namehint = "sfenceHit_noasid_tag_match_lo"} : i6
    %719 = comb.or bin %18, %717 {sv.namehint = "_sfenceHit_noasid_tag_match_T_1"} : i1
    %720 = comb.or bin %20, %718 {sv.namehint = "_sfenceHit_noasid_tag_match_T_4"} : i1
    %721 = comb.and bin %716, %719, %720, %694 {sv.namehint = "sfenceHit_noasid_0"} : i1
    %722 = comb.icmp bin eq %27, %686 {sv.namehint = "sfenceHit_noasid_tag_match_hi_1"} : i9
    %723 = comb.icmp bin eq %29, %688 {sv.namehint = "sfenceHit_noasid_tag_match_mi_1"} : i9
    %724 = comb.icmp bin eq %31, %690 {sv.namehint = "sfenceHit_noasid_tag_match_lo_1"} : i6
    %725 = comb.or bin %33, %723 {sv.namehint = "_sfenceHit_noasid_tag_match_T_6"} : i1
    %726 = comb.or bin %35, %724 {sv.namehint = "_sfenceHit_noasid_tag_match_T_9"} : i1
    %727 = comb.and bin %722, %725, %726, %701 {sv.namehint = "sfenceHit_noasid_1"} : i1
    %728 = comb.icmp bin eq %42, %686 {sv.namehint = "sfenceHit_noasid_tag_match_hi_2"} : i9
    %729 = comb.icmp bin eq %44, %688 {sv.namehint = "sfenceHit_noasid_tag_match_mi_2"} : i9
    %730 = comb.icmp bin eq %46, %690 {sv.namehint = "sfenceHit_noasid_tag_match_lo_2"} : i6
    %731 = comb.or bin %48, %729 {sv.namehint = "_sfenceHit_noasid_tag_match_T_11"} : i1
    %732 = comb.or bin %50, %730 {sv.namehint = "_sfenceHit_noasid_tag_match_T_14"} : i1
    %733 = comb.and bin %728, %731, %732, %708 {sv.namehint = "sfenceHit_noasid_2"} : i1
    %734 = comb.icmp bin eq %57, %686 {sv.namehint = "sfenceHit_noasid_tag_match_hi_3"} : i9
    %735 = comb.icmp bin eq %59, %688 {sv.namehint = "sfenceHit_noasid_tag_match_mi_3"} : i9
    %736 = comb.icmp bin eq %61, %690 {sv.namehint = "sfenceHit_noasid_tag_match_lo_3"} : i6
    %737 = comb.or bin %63, %735 {sv.namehint = "_sfenceHit_noasid_tag_match_T_16"} : i1
    %738 = comb.or bin %65, %736 {sv.namehint = "_sfenceHit_noasid_tag_match_T_19"} : i1
    %739 = comb.and bin %734, %737, %738, %715 {sv.namehint = "sfenceHit_noasid_3"} : i1
    %740 = comb.xor bin %684, %true {sv.namehint = "_v_0_T_1"} : i1
    %741 = comb.or bin %entries_0_perm_g, %740 {sv.namehint = "_v_0_T_2"} : i1
    %742 = comb.xor %io_sfence_bits_rs2, %true : i1
    %743 = comb.and %742, %v_0, %741 : i1
    %744 = comb.xor bin %695, %true {sv.namehint = "_v_1_T_1"} : i1
    %745 = comb.or bin %entries_1_perm_g, %744 {sv.namehint = "_v_1_T_2"} : i1
    %746 = comb.xor %io_sfence_bits_rs2, %true : i1
    %747 = comb.and %746, %v_1, %745 : i1
    %748 = comb.xor bin %702, %true {sv.namehint = "_v_2_T_1"} : i1
    %749 = comb.or bin %entries_2_perm_g, %748 {sv.namehint = "_v_2_T_2"} : i1
    %750 = comb.xor %io_sfence_bits_rs2, %true : i1
    %751 = comb.and %750, %v_2, %749 : i1
    %752 = comb.xor bin %709, %true {sv.namehint = "_v_3_T_1"} : i1
    %753 = comb.or bin %entries_3_perm_g, %752 {sv.namehint = "_v_3_T_2"} : i1
    %754 = comb.xor %io_sfence_bits_rs2, %true : i1
    %755 = comb.and %754, %v_3, %753 : i1
    %756 = comb.xor bin %721, %true {sv.namehint = "_v_0_T_4"} : i1
    %757 = comb.and bin %v_0, %756 {sv.namehint = "_v_0_T_5"} : i1
    %758 = comb.xor bin %727, %true {sv.namehint = "_v_1_T_4"} : i1
    %759 = comb.and bin %v_1, %758 {sv.namehint = "_v_1_T_5"} : i1
    %760 = comb.xor bin %733, %true {sv.namehint = "_v_2_T_4"} : i1
    %761 = comb.and bin %v_2, %760 {sv.namehint = "_v_2_T_5"} : i1
    %762 = comb.xor bin %739, %true {sv.namehint = "_v_3_T_4"} : i1
    %763 = comb.and bin %v_3, %762 {sv.namehint = "_v_3_T_5"} : i1
    %764 = comb.xor bin %entries_0_perm_g, %true {sv.namehint = "_v_0_T_6"} : i1
    %765 = comb.and bin %684, %687, %692, %693, %694, %764 {sv.namehint = "_v_0_T_7"} : i1
    %766 = comb.xor bin %765, %true {sv.namehint = "_v_0_T_8"} : i1
    %767 = comb.and bin %v_0, %766 {sv.namehint = "_v_0_T_9"} : i1
    %768 = comb.mux bin %io_sfence_bits_rs2, %757, %767 : i1
    %769 = comb.mux bin %io_sfence_bits_rs1, %743, %768 : i1
    %770 = comb.mux bin %io_sfence_valid, %769, %544 : i1
    %771 = comb.xor bin %entries_1_perm_g, %true {sv.namehint = "_v_1_T_6"} : i1
    %772 = comb.and bin %695, %696, %699, %700, %701, %771 {sv.namehint = "_v_1_T_7"} : i1
    %773 = comb.xor bin %772, %true {sv.namehint = "_v_1_T_8"} : i1
    %774 = comb.and bin %v_1, %773 {sv.namehint = "_v_1_T_9"} : i1
    %775 = comb.mux bin %io_sfence_bits_rs2, %759, %774 : i1
    %776 = comb.mux bin %io_sfence_bits_rs1, %747, %775 : i1
    %777 = comb.mux bin %io_sfence_valid, %776, %547 : i1
    %778 = comb.xor bin %entries_2_perm_g, %true {sv.namehint = "_v_2_T_6"} : i1
    %779 = comb.and bin %702, %703, %706, %707, %708, %778 {sv.namehint = "_v_2_T_7"} : i1
    %780 = comb.xor bin %779, %true {sv.namehint = "_v_2_T_8"} : i1
    %781 = comb.and bin %v_2, %780 {sv.namehint = "_v_2_T_9"} : i1
    %782 = comb.mux bin %io_sfence_bits_rs2, %761, %781 : i1
    %783 = comb.mux bin %io_sfence_bits_rs1, %751, %782 : i1
    %784 = comb.mux bin %io_sfence_valid, %783, %550 : i1
    %785 = comb.xor bin %entries_3_perm_g, %true {sv.namehint = "_v_3_T_6"} : i1
    %786 = comb.and bin %709, %710, %713, %714, %715, %785 {sv.namehint = "_v_3_T_7"} : i1
    %787 = comb.xor bin %786, %true {sv.namehint = "_v_3_T_8"} : i1
    %788 = comb.and bin %v_3, %787 {sv.namehint = "_v_3_T_9"} : i1
    %789 = comb.mux bin %io_sfence_bits_rs2, %763, %788 : i1
    %790 = comb.mux bin %io_sfence_bits_rs1, %755, %789 : i1
    %791 = comb.mux bin %io_sfence_valid, %790, %553 : i1
    hw.output %76, %io_r_resp_0_bits_ppn_0_r, %io_r_resp_0_bits_perm_0_r_pf, %io_r_resp_0_bits_perm_0_r_af, %io_r_resp_0_bits_perm_0_r_a, %io_r_resp_0_bits_perm_0_r_u, %io_r_resp_0_bits_perm_0_r_x, %216, %io_r_resp_1_bits_ppn_0_r, %io_r_resp_1_bits_perm_0_r_pf, %io_r_resp_1_bits_perm_0_r_af, %io_r_resp_1_bits_perm_0_r_a, %io_r_resp_1_bits_perm_0_r_u, %io_r_resp_1_bits_perm_0_r_x, %340, %io_r_resp_2_bits_ppn_0_r, %io_r_resp_2_bits_perm_0_r_pf, %io_r_resp_2_bits_perm_0_r_af, %io_r_resp_2_bits_perm_0_r_a, %io_r_resp_2_bits_perm_0_r_u, %io_r_resp_2_bits_perm_0_r_x, %464, %io_r_resp_3_bits_ppn_0_r, %io_r_resp_3_bits_perm_0_r_pf, %io_r_resp_3_bits_perm_0_r_af, %io_r_resp_3_bits_perm_0_r_a, %io_r_resp_3_bits_perm_0_r_u, %io_r_resp_3_bits_perm_0_r_x, %676, %677, %678, %679, %680, %681, %682, %683 : i1, i24, i1, i1, i1, i1, i1, i1, i24, i1, i1, i1, i1, i1, i1, i24, i1, i1, i1, i1, i1, i1, i24, i1, i1, i1, i1, i1, i1, i2, i1, i2, i1, i2, i1, i2
  }
  hw.module private @TlbStorageWrapper(%clock: i1, %reset: i1, %io_sfence_valid: i1, %io_sfence_bits_rs1: i1, %io_sfence_bits_rs2: i1, %io_sfence_bits_addr: i39, %io_sfence_bits_asid: i16, %io_csr_satp_asid: i16, %io_r_req_0_valid: i1, %io_r_req_0_bits_vpn: i27, %io_r_req_1_valid: i1, %io_r_req_1_bits_vpn: i27, %io_r_req_2_valid: i1, %io_r_req_2_bits_vpn: i27, %io_r_req_3_valid: i1, %io_r_req_3_bits_vpn: i27, %io_w_valid: i1, %io_w_bits_data_entry_tag: i24, %io_w_bits_data_entry_perm_d: i1, %io_w_bits_data_entry_perm_a: i1, %io_w_bits_data_entry_perm_g: i1, %io_w_bits_data_entry_perm_u: i1, %io_w_bits_data_entry_perm_x: i1, %io_w_bits_data_entry_perm_w: i1, %io_w_bits_data_entry_perm_r: i1, %io_w_bits_data_entry_level: i2, %io_w_bits_data_entry_ppn: i21, %io_w_bits_data_ppn_low_0: i3, %io_w_bits_data_ppn_low_1: i3, %io_w_bits_data_ppn_low_2: i3, %io_w_bits_data_ppn_low_3: i3, %io_w_bits_data_ppn_low_4: i3, %io_w_bits_data_ppn_low_5: i3, %io_w_bits_data_ppn_low_6: i3, %io_w_bits_data_ppn_low_7: i3, %io_w_bits_data_valididx_0: i1, %io_w_bits_data_valididx_1: i1, %io_w_bits_data_valididx_2: i1, %io_w_bits_data_valididx_3: i1, %io_w_bits_data_valididx_4: i1, %io_w_bits_data_valididx_5: i1, %io_w_bits_data_valididx_6: i1, %io_w_bits_data_valididx_7: i1, %io_w_bits_data_pf: i1, %io_w_bits_data_af: i1) -> (io_r_resp_0_bits_hit: i1, io_r_resp_0_bits_ppn_0: i24, io_r_resp_0_bits_perm_0_pf: i1, io_r_resp_0_bits_perm_0_af: i1, io_r_resp_0_bits_perm_0_a: i1, io_r_resp_0_bits_perm_0_u: i1, io_r_resp_0_bits_perm_0_x: i1, io_r_resp_1_bits_hit: i1, io_r_resp_1_bits_ppn_0: i24, io_r_resp_1_bits_perm_0_pf: i1, io_r_resp_1_bits_perm_0_af: i1, io_r_resp_1_bits_perm_0_a: i1, io_r_resp_1_bits_perm_0_u: i1, io_r_resp_1_bits_perm_0_x: i1, io_r_resp_2_bits_hit: i1, io_r_resp_2_bits_ppn_0: i24, io_r_resp_2_bits_perm_0_pf: i1, io_r_resp_2_bits_perm_0_af: i1, io_r_resp_2_bits_perm_0_a: i1, io_r_resp_2_bits_perm_0_u: i1, io_r_resp_2_bits_perm_0_x: i1, io_r_resp_3_bits_hit: i1, io_r_resp_3_bits_ppn_0: i24, io_r_resp_3_bits_perm_0_pf: i1, io_r_resp_3_bits_perm_0_af: i1, io_r_resp_3_bits_perm_0_a: i1, io_r_resp_3_bits_perm_0_u: i1, io_r_resp_3_bits_perm_0_x: i1) {
    %true = hw.constant true
    %c0_i3 = hw.constant 0 : i3
    %page_itlb_storage_fa.io_r_resp_0_bits_hit, %page_itlb_storage_fa.io_r_resp_0_bits_ppn_0, %page_itlb_storage_fa.io_r_resp_0_bits_perm_0_pf, %page_itlb_storage_fa.io_r_resp_0_bits_perm_0_af, %page_itlb_storage_fa.io_r_resp_0_bits_perm_0_a, %page_itlb_storage_fa.io_r_resp_0_bits_perm_0_u, %page_itlb_storage_fa.io_r_resp_0_bits_perm_0_x, %page_itlb_storage_fa.io_r_resp_1_bits_hit, %page_itlb_storage_fa.io_r_resp_1_bits_ppn_0, %page_itlb_storage_fa.io_r_resp_1_bits_perm_0_pf, %page_itlb_storage_fa.io_r_resp_1_bits_perm_0_af, %page_itlb_storage_fa.io_r_resp_1_bits_perm_0_a, %page_itlb_storage_fa.io_r_resp_1_bits_perm_0_u, %page_itlb_storage_fa.io_r_resp_1_bits_perm_0_x, %page_itlb_storage_fa.io_r_resp_2_bits_hit, %page_itlb_storage_fa.io_r_resp_2_bits_ppn_0, %page_itlb_storage_fa.io_r_resp_2_bits_perm_0_pf, %page_itlb_storage_fa.io_r_resp_2_bits_perm_0_af, %page_itlb_storage_fa.io_r_resp_2_bits_perm_0_a, %page_itlb_storage_fa.io_r_resp_2_bits_perm_0_u, %page_itlb_storage_fa.io_r_resp_2_bits_perm_0_x, %page_itlb_storage_fa.io_r_resp_3_bits_hit, %page_itlb_storage_fa.io_r_resp_3_bits_ppn_0, %page_itlb_storage_fa.io_r_resp_3_bits_perm_0_pf, %page_itlb_storage_fa.io_r_resp_3_bits_perm_0_af, %page_itlb_storage_fa.io_r_resp_3_bits_perm_0_a, %page_itlb_storage_fa.io_r_resp_3_bits_perm_0_u, %page_itlb_storage_fa.io_r_resp_3_bits_perm_0_x, %page_itlb_storage_fa.io_access_0_touch_ways_valid, %page_itlb_storage_fa.io_access_0_touch_ways_bits, %page_itlb_storage_fa.io_access_1_touch_ways_valid, %page_itlb_storage_fa.io_access_1_touch_ways_bits, %page_itlb_storage_fa.io_access_2_touch_ways_valid, %page_itlb_storage_fa.io_access_2_touch_ways_bits, %page_itlb_storage_fa.io_access_3_touch_ways_valid, %page_itlb_storage_fa.io_access_3_touch_ways_bits = hw.instance "page_itlb_storage_fa" @TLBFA(clock: %clock: i1, reset: %reset: i1, io_sfence_valid: %io_sfence_valid: i1, io_sfence_bits_rs1: %io_sfence_bits_rs1: i1, io_sfence_bits_rs2: %io_sfence_bits_rs2: i1, io_sfence_bits_addr: %io_sfence_bits_addr: i39, io_sfence_bits_asid: %io_sfence_bits_asid: i16, io_csr_satp_asid: %io_csr_satp_asid: i16, io_r_req_0_valid: %io_r_req_0_valid: i1, io_r_req_0_bits_vpn: %io_r_req_0_bits_vpn: i27, io_r_req_1_valid: %io_r_req_1_valid: i1, io_r_req_1_bits_vpn: %io_r_req_1_bits_vpn: i27, io_r_req_2_valid: %io_r_req_2_valid: i1, io_r_req_2_bits_vpn: %io_r_req_2_bits_vpn: i27, io_r_req_3_valid: %io_r_req_3_valid: i1, io_r_req_3_bits_vpn: %io_r_req_3_bits_vpn: i27, io_w_valid: %io_w_valid: i1, io_w_bits_wayIdx: %50: i2, io_w_bits_data_entry_tag: %io_w_bits_data_entry_tag: i24, io_w_bits_data_entry_perm_d: %io_w_bits_data_entry_perm_d: i1, io_w_bits_data_entry_perm_a: %io_w_bits_data_entry_perm_a: i1, io_w_bits_data_entry_perm_g: %io_w_bits_data_entry_perm_g: i1, io_w_bits_data_entry_perm_u: %io_w_bits_data_entry_perm_u: i1, io_w_bits_data_entry_perm_x: %io_w_bits_data_entry_perm_x: i1, io_w_bits_data_entry_perm_w: %io_w_bits_data_entry_perm_w: i1, io_w_bits_data_entry_perm_r: %io_w_bits_data_entry_perm_r: i1, io_w_bits_data_entry_level: %io_w_bits_data_entry_level: i2, io_w_bits_data_entry_ppn: %io_w_bits_data_entry_ppn: i21, io_w_bits_data_ppn_low_0: %io_w_bits_data_ppn_low_0: i3, io_w_bits_data_ppn_low_1: %io_w_bits_data_ppn_low_1: i3, io_w_bits_data_ppn_low_2: %io_w_bits_data_ppn_low_2: i3, io_w_bits_data_ppn_low_3: %io_w_bits_data_ppn_low_3: i3, io_w_bits_data_ppn_low_4: %io_w_bits_data_ppn_low_4: i3, io_w_bits_data_ppn_low_5: %io_w_bits_data_ppn_low_5: i3, io_w_bits_data_ppn_low_6: %io_w_bits_data_ppn_low_6: i3, io_w_bits_data_ppn_low_7: %io_w_bits_data_ppn_low_7: i3, io_w_bits_data_valididx_0: %io_w_bits_data_valididx_0: i1, io_w_bits_data_valididx_1: %io_w_bits_data_valididx_1: i1, io_w_bits_data_valididx_2: %io_w_bits_data_valididx_2: i1, io_w_bits_data_valididx_3: %io_w_bits_data_valididx_3: i1, io_w_bits_data_valididx_4: %io_w_bits_data_valididx_4: i1, io_w_bits_data_valididx_5: %io_w_bits_data_valididx_5: i1, io_w_bits_data_valididx_6: %io_w_bits_data_valididx_6: i1, io_w_bits_data_valididx_7: %io_w_bits_data_valididx_7: i1, io_w_bits_data_pf: %io_w_bits_data_pf: i1, io_w_bits_data_af: %io_w_bits_data_af: i1) -> (io_r_resp_0_bits_hit: i1, io_r_resp_0_bits_ppn_0: i24, io_r_resp_0_bits_perm_0_pf: i1, io_r_resp_0_bits_perm_0_af: i1, io_r_resp_0_bits_perm_0_a: i1, io_r_resp_0_bits_perm_0_u: i1, io_r_resp_0_bits_perm_0_x: i1, io_r_resp_1_bits_hit: i1, io_r_resp_1_bits_ppn_0: i24, io_r_resp_1_bits_perm_0_pf: i1, io_r_resp_1_bits_perm_0_af: i1, io_r_resp_1_bits_perm_0_a: i1, io_r_resp_1_bits_perm_0_u: i1, io_r_resp_1_bits_perm_0_x: i1, io_r_resp_2_bits_hit: i1, io_r_resp_2_bits_ppn_0: i24, io_r_resp_2_bits_perm_0_pf: i1, io_r_resp_2_bits_perm_0_af: i1, io_r_resp_2_bits_perm_0_a: i1, io_r_resp_2_bits_perm_0_u: i1, io_r_resp_2_bits_perm_0_x: i1, io_r_resp_3_bits_hit: i1, io_r_resp_3_bits_ppn_0: i24, io_r_resp_3_bits_perm_0_pf: i1, io_r_resp_3_bits_perm_0_af: i1, io_r_resp_3_bits_perm_0_a: i1, io_r_resp_3_bits_perm_0_u: i1, io_r_resp_3_bits_perm_0_x: i1, io_access_0_touch_ways_valid: i1, io_access_0_touch_ways_bits: i2, io_access_1_touch_ways_valid: i1, io_access_1_touch_ways_bits: i2, io_access_2_touch_ways_valid: i1, io_access_2_touch_ways_bits: i2, io_access_3_touch_ways_valid: i1, io_access_3_touch_ways_bits: i2)
    %refill_idx_state_reg = seq.firreg %45 clock %clock reset async %reset, %c0_i3 : i3
    %0 = comb.or bin %page_itlb_storage_fa.io_access_0_touch_ways_valid, %page_itlb_storage_fa.io_access_1_touch_ways_valid, %page_itlb_storage_fa.io_access_2_touch_ways_valid, %page_itlb_storage_fa.io_access_3_touch_ways_valid {sv.namehint = "_refill_idx_T_2"} : i1
    %1 = comb.extract %page_itlb_storage_fa.io_access_0_touch_ways_bits from 1 {sv.namehint = "_refill_idx_state_reg_set_left_older_T"} : (i2) -> i1
    %2 = comb.xor bin %1, %true {sv.namehint = "refill_idx_state_reg_set_left_older"} : i1
    %3 = comb.extract %refill_idx_state_reg from 1 {sv.namehint = "refill_idx_state_reg_left_subtree_state"} : (i3) -> i1
    %4 = comb.extract %refill_idx_state_reg from 0 {sv.namehint = "refill_idx_state_reg_right_subtree_state"} : (i3) -> i1
    %5 = comb.extract %page_itlb_storage_fa.io_access_0_touch_ways_bits from 0 {sv.namehint = "_refill_idx_state_reg_T_5"} : (i2) -> i1
    %6 = comb.xor bin %5, %true {sv.namehint = "_refill_idx_state_reg_T_2"} : i1
    %7 = comb.mux bin %1, %6, %3 {sv.namehint = "_refill_idx_state_reg_T_3"} : i1
    %8 = comb.xor bin %5, %true {sv.namehint = "_refill_idx_state_reg_T_6"} : i1
    %9 = comb.mux bin %1, %4, %8 {sv.namehint = "_refill_idx_state_reg_T_7"} : i1
    %10 = comb.concat %2, %7, %9 {sv.namehint = "_refill_idx_state_reg_T_8"} : i1, i1, i1
    %11 = comb.mux bin %page_itlb_storage_fa.io_access_0_touch_ways_valid, %10, %refill_idx_state_reg {sv.namehint = "_refill_idx_state_reg_T_9"} : i3
    %12 = comb.extract %page_itlb_storage_fa.io_access_1_touch_ways_bits from 1 {sv.namehint = "_refill_idx_state_reg_set_left_older_T_1"} : (i2) -> i1
    %13 = comb.xor bin %12, %true {sv.namehint = "refill_idx_state_reg_set_left_older_1"} : i1
    %14 = comb.extract %11 from 1 {sv.namehint = "refill_idx_state_reg_left_subtree_state_1"} : (i3) -> i1
    %15 = comb.extract %11 from 0 {sv.namehint = "refill_idx_state_reg_right_subtree_state_1"} : (i3) -> i1
    %16 = comb.extract %page_itlb_storage_fa.io_access_1_touch_ways_bits from 0 {sv.namehint = "_refill_idx_state_reg_T_15"} : (i2) -> i1
    %17 = comb.xor bin %16, %true {sv.namehint = "_refill_idx_state_reg_T_12"} : i1
    %18 = comb.mux bin %12, %17, %14 {sv.namehint = "_refill_idx_state_reg_T_13"} : i1
    %19 = comb.xor bin %16, %true {sv.namehint = "_refill_idx_state_reg_T_16"} : i1
    %20 = comb.mux bin %12, %15, %19 {sv.namehint = "_refill_idx_state_reg_T_17"} : i1
    %21 = comb.concat %13, %18, %20 {sv.namehint = "_refill_idx_state_reg_T_18"} : i1, i1, i1
    %22 = comb.mux bin %page_itlb_storage_fa.io_access_1_touch_ways_valid, %21, %11 {sv.namehint = "_refill_idx_state_reg_T_19"} : i3
    %23 = comb.extract %page_itlb_storage_fa.io_access_2_touch_ways_bits from 1 {sv.namehint = "_refill_idx_state_reg_set_left_older_T_2"} : (i2) -> i1
    %24 = comb.xor bin %23, %true {sv.namehint = "refill_idx_state_reg_set_left_older_2"} : i1
    %25 = comb.extract %22 from 1 {sv.namehint = "refill_idx_state_reg_left_subtree_state_2"} : (i3) -> i1
    %26 = comb.extract %22 from 0 {sv.namehint = "refill_idx_state_reg_right_subtree_state_2"} : (i3) -> i1
    %27 = comb.extract %page_itlb_storage_fa.io_access_2_touch_ways_bits from 0 {sv.namehint = "_refill_idx_state_reg_T_25"} : (i2) -> i1
    %28 = comb.xor bin %27, %true {sv.namehint = "_refill_idx_state_reg_T_22"} : i1
    %29 = comb.mux bin %23, %28, %25 {sv.namehint = "_refill_idx_state_reg_T_23"} : i1
    %30 = comb.xor bin %27, %true {sv.namehint = "_refill_idx_state_reg_T_26"} : i1
    %31 = comb.mux bin %23, %26, %30 {sv.namehint = "_refill_idx_state_reg_T_27"} : i1
    %32 = comb.concat %24, %29, %31 {sv.namehint = "_refill_idx_state_reg_T_28"} : i1, i1, i1
    %33 = comb.mux bin %page_itlb_storage_fa.io_access_2_touch_ways_valid, %32, %22 {sv.namehint = "_refill_idx_state_reg_T_29"} : i3
    %34 = comb.extract %page_itlb_storage_fa.io_access_3_touch_ways_bits from 1 {sv.namehint = "_refill_idx_state_reg_set_left_older_T_3"} : (i2) -> i1
    %35 = comb.xor bin %34, %true {sv.namehint = "refill_idx_state_reg_set_left_older_3"} : i1
    %36 = comb.extract %33 from 1 {sv.namehint = "refill_idx_state_reg_left_subtree_state_3"} : (i3) -> i1
    %37 = comb.extract %33 from 0 {sv.namehint = "refill_idx_state_reg_right_subtree_state_3"} : (i3) -> i1
    %38 = comb.extract %page_itlb_storage_fa.io_access_3_touch_ways_bits from 0 {sv.namehint = "_refill_idx_state_reg_T_35"} : (i2) -> i1
    %39 = comb.xor bin %38, %true {sv.namehint = "_refill_idx_state_reg_T_32"} : i1
    %40 = comb.mux bin %34, %39, %36 {sv.namehint = "_refill_idx_state_reg_T_33"} : i1
    %41 = comb.xor bin %38, %true {sv.namehint = "_refill_idx_state_reg_T_36"} : i1
    %42 = comb.mux bin %34, %37, %41 {sv.namehint = "_refill_idx_state_reg_T_37"} : i1
    %43 = comb.concat %35, %40, %42 {sv.namehint = "_refill_idx_state_reg_T_38"} : i1, i1, i1
    %44 = comb.mux bin %page_itlb_storage_fa.io_access_3_touch_ways_valid, %43, %33 {sv.namehint = "_refill_idx_state_reg_T_39"} : i3
    %45 = comb.mux bin %0, %44, %refill_idx_state_reg : i3
    %46 = comb.extract %refill_idx_state_reg from 2 {sv.namehint = "refill_idx_left_subtree_older"} : (i3) -> i1
    %47 = comb.extract %refill_idx_state_reg from 1 {sv.namehint = "refill_idx_left_subtree_state"} : (i3) -> i1
    %48 = comb.extract %refill_idx_state_reg from 0 {sv.namehint = "refill_idx_right_subtree_state"} : (i3) -> i1
    %49 = comb.mux bin %46, %47, %48 {sv.namehint = "_refill_idx_T_26"} : i1
    %50 = comb.concat %46, %49 {sv.namehint = "refill_idx"} : i1, i1
    hw.output %page_itlb_storage_fa.io_r_resp_0_bits_hit, %page_itlb_storage_fa.io_r_resp_0_bits_ppn_0, %page_itlb_storage_fa.io_r_resp_0_bits_perm_0_pf, %page_itlb_storage_fa.io_r_resp_0_bits_perm_0_af, %page_itlb_storage_fa.io_r_resp_0_bits_perm_0_a, %page_itlb_storage_fa.io_r_resp_0_bits_perm_0_u, %page_itlb_storage_fa.io_r_resp_0_bits_perm_0_x, %page_itlb_storage_fa.io_r_resp_1_bits_hit, %page_itlb_storage_fa.io_r_resp_1_bits_ppn_0, %page_itlb_storage_fa.io_r_resp_1_bits_perm_0_pf, %page_itlb_storage_fa.io_r_resp_1_bits_perm_0_af, %page_itlb_storage_fa.io_r_resp_1_bits_perm_0_a, %page_itlb_storage_fa.io_r_resp_1_bits_perm_0_u, %page_itlb_storage_fa.io_r_resp_1_bits_perm_0_x, %page_itlb_storage_fa.io_r_resp_2_bits_hit, %page_itlb_storage_fa.io_r_resp_2_bits_ppn_0, %page_itlb_storage_fa.io_r_resp_2_bits_perm_0_pf, %page_itlb_storage_fa.io_r_resp_2_bits_perm_0_af, %page_itlb_storage_fa.io_r_resp_2_bits_perm_0_a, %page_itlb_storage_fa.io_r_resp_2_bits_perm_0_u, %page_itlb_storage_fa.io_r_resp_2_bits_perm_0_x, %page_itlb_storage_fa.io_r_resp_3_bits_hit, %page_itlb_storage_fa.io_r_resp_3_bits_ppn_0, %page_itlb_storage_fa.io_r_resp_3_bits_perm_0_pf, %page_itlb_storage_fa.io_r_resp_3_bits_perm_0_af, %page_itlb_storage_fa.io_r_resp_3_bits_perm_0_a, %page_itlb_storage_fa.io_r_resp_3_bits_perm_0_u, %page_itlb_storage_fa.io_r_resp_3_bits_perm_0_x : i1, i24, i1, i1, i1, i1, i1, i1, i24, i1, i1, i1, i1, i1, i1, i24, i1, i1, i1, i1, i1, i1, i24, i1, i1, i1, i1, i1
  }
  hw.module @TLB(%clock: i1, %reset: i1, %io_sfence_valid: i1, %io_sfence_bits_rs1: i1, %io_sfence_bits_rs2: i1, %io_sfence_bits_addr: i39, %io_sfence_bits_asid: i16, %io_sfence_bits_flushPipe: i1, %io_csr_satp_mode: i4, %io_csr_satp_asid: i16, %io_csr_satp_changed: i1, %io_csr_priv_imode: i2, %io_requestor_0_req_valid: i1, %io_requestor_0_req_bits_vaddr: i39, %io_requestor_1_req_valid: i1, %io_requestor_1_req_bits_vaddr: i39, %io_requestor_2_req_valid: i1, %io_requestor_2_req_bits_vaddr: i39, %io_requestor_3_req_valid: i1, %io_requestor_3_req_bits_vaddr: i39, %io_flushPipe_0: i1, %io_flushPipe_1: i1, %io_flushPipe_2: i1, %io_flushPipe_3: i1, %io_ptw_req_3_ready: i1, %io_ptw_resp_valid: i1, %io_ptw_resp_bits_entry_tag: i24, %io_ptw_resp_bits_entry_asid: i16, %io_ptw_resp_bits_entry_perm_d: i1, %io_ptw_resp_bits_entry_perm_a: i1, %io_ptw_resp_bits_entry_perm_g: i1, %io_ptw_resp_bits_entry_perm_u: i1, %io_ptw_resp_bits_entry_perm_x: i1, %io_ptw_resp_bits_entry_perm_w: i1, %io_ptw_resp_bits_entry_perm_r: i1, %io_ptw_resp_bits_entry_level: i2, %io_ptw_resp_bits_entry_ppn: i21, %io_ptw_resp_bits_ppn_low_0: i3, %io_ptw_resp_bits_ppn_low_1: i3, %io_ptw_resp_bits_ppn_low_2: i3, %io_ptw_resp_bits_ppn_low_3: i3, %io_ptw_resp_bits_ppn_low_4: i3, %io_ptw_resp_bits_ppn_low_5: i3, %io_ptw_resp_bits_ppn_low_6: i3, %io_ptw_resp_bits_ppn_low_7: i3, %io_ptw_resp_bits_valididx_0: i1, %io_ptw_resp_bits_valididx_1: i1, %io_ptw_resp_bits_valididx_2: i1, %io_ptw_resp_bits_valididx_3: i1, %io_ptw_resp_bits_valididx_4: i1, %io_ptw_resp_bits_valididx_5: i1, %io_ptw_resp_bits_valididx_6: i1, %io_ptw_resp_bits_valididx_7: i1, %io_ptw_resp_bits_pf: i1, %io_ptw_resp_bits_af: i1) -> (io_requestor_0_resp_bits_paddr_0: i36, io_requestor_0_resp_bits_miss: i1, io_requestor_0_resp_bits_excp_0_pf_instr: i1, io_requestor_0_resp_bits_excp_0_af_instr: i1, io_requestor_1_resp_bits_paddr_0: i36, io_requestor_1_resp_bits_miss: i1, io_requestor_1_resp_bits_excp_0_pf_instr: i1, io_requestor_1_resp_bits_excp_0_af_instr: i1, io_requestor_2_resp_bits_paddr_0: i36, io_requestor_2_resp_bits_miss: i1, io_requestor_2_resp_bits_excp_0_pf_instr: i1, io_requestor_2_resp_bits_excp_0_af_instr: i1, io_requestor_3_resp_bits_paddr_0: i36, io_requestor_3_resp_bits_miss: i1, io_requestor_3_resp_bits_excp_0_pf_instr: i1, io_requestor_3_resp_bits_excp_0_af_instr: i1, io_ptw_req_0_valid: i1, io_ptw_req_0_bits_vpn: i27, io_ptw_req_1_valid: i1, io_ptw_req_1_bits_vpn: i27, io_ptw_req_2_valid: i1, io_ptw_req_2_bits_vpn: i27, io_ptw_req_3_valid: i1, io_ptw_req_3_bits_vpn: i27) {
    %c10000_i32 = hw.constant 10000 : i32
    %c1_i32 = hw.constant 1 : i32
    %false = hw.constant false
    %true = hw.constant true
    %c1_i2 = hw.constant 1 : i2
    %c0_i2 = hw.constant 0 : i2
    %c-8_i4 = hw.constant -8 : i4
    %c0_i24 = hw.constant 0 : i24
    %c0_i32 = hw.constant 0 : i32
    %c2_i3 = hw.constant 2 : i3
    %c-1_i2 = hw.constant -1 : i2
    %c-2_i2 = hw.constant -2 : i2
    %sfence_delay.io_out_valid, %sfence_delay.io_out_bits_rs1, %sfence_delay.io_out_bits_rs2, %sfence_delay.io_out_bits_addr, %sfence_delay.io_out_bits_asid, %sfence_delay.io_out_bits_flushPipe = hw.instance "sfence_delay" @DelayN_19(clock: %clock: i1, io_in_valid: %io_sfence_valid: i1, io_in_bits_rs1: %io_sfence_bits_rs1: i1, io_in_bits_rs2: %io_sfence_bits_rs2: i1, io_in_bits_addr: %io_sfence_bits_addr: i39, io_in_bits_asid: %io_sfence_bits_asid: i16, io_in_bits_flushPipe: %io_sfence_bits_flushPipe: i1) -> (io_out_valid: i1, io_out_bits_rs1: i1, io_out_bits_rs2: i1, io_out_bits_addr: i39, io_out_bits_asid: i16, io_out_bits_flushPipe: i1)
    %satp_delay.io_out_mode, %satp_delay.io_out_asid = hw.instance "satp_delay" @DelayN_20(clock: %clock: i1, io_in_mode: %io_csr_satp_mode: i4, io_in_asid: %io_csr_satp_asid: i16) -> (io_out_mode: i4, io_out_asid: i16)
    %0 = comb.or bin %sfence_delay.io_out_valid, %io_csr_satp_changed {sv.namehint = "_flush_mmu_T"} : i1
    %flush_mmu_delay.io_out = hw.instance "flush_mmu_delay" @DelayN_21(clock: %clock: i1, io_in: %0: i1) -> (io_out: i1)
    %1 = comb.and bin %sfence_delay.io_out_valid, %sfence_delay.io_out_bits_flushPipe {sv.namehint = "_mmu_flush_pipe_T"} : i1
    %mmu_flush_pipe_delay.io_out = hw.instance "mmu_flush_pipe_delay" @DelayN_22(clock: %clock: i1, io_in: %1: i1) -> (io_out: i1)
    %2 = comb.icmp bin eq %satp_delay.io_out_mode, %c-8_i4 {sv.namehint = "_vmEnable_T"} : i4
    %3 = comb.icmp bin ne %io_csr_priv_imode, %c-1_i2 {sv.namehint = "_vmEnable_T_1"} : i2
    %4 = comb.and bin %2, %3 {sv.namehint = "vmEnable"} : i1
    %req_out_0_vaddr = seq.firreg %5 clock %clock : i39
    %5 = comb.mux bin %io_requestor_0_req_valid, %io_requestor_0_req_bits_vaddr, %req_out_0_vaddr : i39
    %req_out_1_vaddr = seq.firreg %6 clock %clock : i39
    %6 = comb.mux bin %io_requestor_1_req_valid, %io_requestor_1_req_bits_vaddr, %req_out_1_vaddr : i39
    %req_out_2_vaddr = seq.firreg %7 clock %clock : i39
    %7 = comb.mux bin %io_requestor_2_req_valid, %io_requestor_2_req_bits_vaddr, %req_out_2_vaddr : i39
    %8 = comb.and bin %375, %io_requestor_3_req_valid {sv.namehint = "_T_61"} : i1
    %req_out_3_vaddr = seq.firreg %9 clock %clock : i39
    %req_out_3_cmd = seq.firreg %10 clock %clock : i3
    %9 = comb.mux bin %8, %io_requestor_3_req_bits_vaddr, %req_out_3_vaddr : i39
    %10 = comb.mux bin %8, %c2_i3, %req_out_3_cmd : i3
    %req_out_v_0 = seq.firreg %12 clock %clock reset async %reset, %false : i1
    %11 = comb.xor %io_flushPipe_0, %true : i1
    %12 = comb.and %11, %io_requestor_0_req_valid : i1
    %req_out_v_1 = seq.firreg %14 clock %clock reset async %reset, %false : i1
    %13 = comb.xor %io_flushPipe_1, %true : i1
    %14 = comb.and %13, %io_requestor_1_req_valid : i1
    %req_out_v_2 = seq.firreg %16 clock %clock reset async %reset, %false : i1
    %15 = comb.xor %io_flushPipe_2, %true : i1
    %16 = comb.and %15, %io_requestor_2_req_valid : i1
    %req_out_v_3 = seq.firreg %21 clock %clock reset async %reset, %false : i1
    %17 = comb.xor %452, %true : i1
    %18 = comb.and %17, %req_out_v_3 : i1
    %19 = comb.or %8, %18 : i1
    %20 = comb.xor %io_flushPipe_3, %true : i1
    %21 = comb.and %20, %19 : i1
    %22 = comb.xor bin %flush_mmu_delay.io_out, %true {sv.namehint = "_refill_T_1"} : i1
    %23 = comb.and bin %io_ptw_resp_valid, %22, %4 {sv.namehint = "refill"} : i1
    %entries.io_r_resp_0_bits_hit, %entries.io_r_resp_0_bits_ppn_0, %entries.io_r_resp_0_bits_perm_0_pf, %entries.io_r_resp_0_bits_perm_0_af, %entries.io_r_resp_0_bits_perm_0_a, %entries.io_r_resp_0_bits_perm_0_u, %entries.io_r_resp_0_bits_perm_0_x, %entries.io_r_resp_1_bits_hit, %entries.io_r_resp_1_bits_ppn_0, %entries.io_r_resp_1_bits_perm_0_pf, %entries.io_r_resp_1_bits_perm_0_af, %entries.io_r_resp_1_bits_perm_0_a, %entries.io_r_resp_1_bits_perm_0_u, %entries.io_r_resp_1_bits_perm_0_x, %entries.io_r_resp_2_bits_hit, %entries.io_r_resp_2_bits_ppn_0, %entries.io_r_resp_2_bits_perm_0_pf, %entries.io_r_resp_2_bits_perm_0_af, %entries.io_r_resp_2_bits_perm_0_a, %entries.io_r_resp_2_bits_perm_0_u, %entries.io_r_resp_2_bits_perm_0_x, %entries.io_r_resp_3_bits_hit, %entries.io_r_resp_3_bits_ppn_0, %entries.io_r_resp_3_bits_perm_0_pf, %entries.io_r_resp_3_bits_perm_0_af, %entries.io_r_resp_3_bits_perm_0_a, %entries.io_r_resp_3_bits_perm_0_u, %entries.io_r_resp_3_bits_perm_0_x = hw.instance "entries" @TlbStorageWrapper(clock: %clock: i1, reset: %reset: i1, io_sfence_valid: %sfence_delay.io_out_valid: i1, io_sfence_bits_rs1: %sfence_delay.io_out_bits_rs1: i1, io_sfence_bits_rs2: %sfence_delay.io_out_bits_rs2: i1, io_sfence_bits_addr: %sfence_delay.io_out_bits_addr: i39, io_sfence_bits_asid: %sfence_delay.io_out_bits_asid: i16, io_csr_satp_asid: %satp_delay.io_out_asid: i16, io_r_req_0_valid: %io_requestor_0_req_valid: i1, io_r_req_0_bits_vpn: %24: i27, io_r_req_1_valid: %io_requestor_1_req_valid: i1, io_r_req_1_bits_vpn: %25: i27, io_r_req_2_valid: %io_requestor_2_req_valid: i1, io_r_req_2_bits_vpn: %26: i27, io_r_req_3_valid: %io_requestor_3_req_valid: i1, io_r_req_3_bits_vpn: %27: i27, io_w_valid: %23: i1, io_w_bits_data_entry_tag: %io_ptw_resp_bits_entry_tag: i24, io_w_bits_data_entry_perm_d: %io_ptw_resp_bits_entry_perm_d: i1, io_w_bits_data_entry_perm_a: %io_ptw_resp_bits_entry_perm_a: i1, io_w_bits_data_entry_perm_g: %io_ptw_resp_bits_entry_perm_g: i1, io_w_bits_data_entry_perm_u: %io_ptw_resp_bits_entry_perm_u: i1, io_w_bits_data_entry_perm_x: %io_ptw_resp_bits_entry_perm_x: i1, io_w_bits_data_entry_perm_w: %io_ptw_resp_bits_entry_perm_w: i1, io_w_bits_data_entry_perm_r: %io_ptw_resp_bits_entry_perm_r: i1, io_w_bits_data_entry_level: %io_ptw_resp_bits_entry_level: i2, io_w_bits_data_entry_ppn: %io_ptw_resp_bits_entry_ppn: i21, io_w_bits_data_ppn_low_0: %io_ptw_resp_bits_ppn_low_0: i3, io_w_bits_data_ppn_low_1: %io_ptw_resp_bits_ppn_low_1: i3, io_w_bits_data_ppn_low_2: %io_ptw_resp_bits_ppn_low_2: i3, io_w_bits_data_ppn_low_3: %io_ptw_resp_bits_ppn_low_3: i3, io_w_bits_data_ppn_low_4: %io_ptw_resp_bits_ppn_low_4: i3, io_w_bits_data_ppn_low_5: %io_ptw_resp_bits_ppn_low_5: i3, io_w_bits_data_ppn_low_6: %io_ptw_resp_bits_ppn_low_6: i3, io_w_bits_data_ppn_low_7: %io_ptw_resp_bits_ppn_low_7: i3, io_w_bits_data_valididx_0: %io_ptw_resp_bits_valididx_0: i1, io_w_bits_data_valididx_1: %io_ptw_resp_bits_valididx_1: i1, io_w_bits_data_valididx_2: %io_ptw_resp_bits_valididx_2: i1, io_w_bits_data_valididx_3: %io_ptw_resp_bits_valididx_3: i1, io_w_bits_data_valididx_4: %io_ptw_resp_bits_valididx_4: i1, io_w_bits_data_valididx_5: %io_ptw_resp_bits_valididx_5: i1, io_w_bits_data_valididx_6: %io_ptw_resp_bits_valididx_6: i1, io_w_bits_data_valididx_7: %io_ptw_resp_bits_valididx_7: i1, io_w_bits_data_pf: %io_ptw_resp_bits_pf: i1, io_w_bits_data_af: %io_ptw_resp_bits_af: i1) -> (io_r_resp_0_bits_hit: i1, io_r_resp_0_bits_ppn_0: i24, io_r_resp_0_bits_perm_0_pf: i1, io_r_resp_0_bits_perm_0_af: i1, io_r_resp_0_bits_perm_0_a: i1, io_r_resp_0_bits_perm_0_u: i1, io_r_resp_0_bits_perm_0_x: i1, io_r_resp_1_bits_hit: i1, io_r_resp_1_bits_ppn_0: i24, io_r_resp_1_bits_perm_0_pf: i1, io_r_resp_1_bits_perm_0_af: i1, io_r_resp_1_bits_perm_0_a: i1, io_r_resp_1_bits_perm_0_u: i1, io_r_resp_1_bits_perm_0_x: i1, io_r_resp_2_bits_hit: i1, io_r_resp_2_bits_ppn_0: i24, io_r_resp_2_bits_perm_0_pf: i1, io_r_resp_2_bits_perm_0_af: i1, io_r_resp_2_bits_perm_0_a: i1, io_r_resp_2_bits_perm_0_u: i1, io_r_resp_2_bits_perm_0_x: i1, io_r_resp_3_bits_hit: i1, io_r_resp_3_bits_ppn_0: i24, io_r_resp_3_bits_perm_0_pf: i1, io_r_resp_3_bits_perm_0_af: i1, io_r_resp_3_bits_perm_0_a: i1, io_r_resp_3_bits_perm_0_u: i1, io_r_resp_3_bits_perm_0_x: i1)
    %24 = comb.extract %io_requestor_0_req_bits_vaddr from 12 {sv.namehint = "_T_4"} : (i39) -> i27
    %25 = comb.extract %io_requestor_1_req_bits_vaddr from 12 {sv.namehint = "_T_5"} : (i39) -> i27
    %26 = comb.extract %io_requestor_2_req_bits_vaddr from 12 {sv.namehint = "_T_6"} : (i39) -> i27
    %27 = comb.extract %io_requestor_3_req_bits_vaddr from 12 {sv.namehint = "_T_7"} : (i39) -> i27
    %28 = comb.icmp bin eq %io_ptw_resp_bits_entry_asid, %io_csr_satp_asid {sv.namehint = "p_hit_asid_hit"} : i16
    %29 = comb.extract %io_ptw_resp_bits_entry_tag from 15 {sv.namehint = "_hit_hit0_T"} : (i24) -> i9
    %30 = comb.extract %io_requestor_0_req_bits_vaddr from 30 {sv.namehint = "_p_hit_hit0_T_1"} : (i39) -> i9
    %31 = comb.icmp bin eq %29, %30 {sv.namehint = "p_hit_hit0"} : i9
    %32 = comb.extract %io_ptw_resp_bits_entry_tag from 6 {sv.namehint = "_hit_hit1_T"} : (i24) -> i9
    %33 = comb.extract %io_requestor_0_req_bits_vaddr from 21 {sv.namehint = "_p_hit_hit1_T_1"} : (i39) -> i9
    %34 = comb.icmp bin eq %32, %33 {sv.namehint = "p_hit_hit1"} : i9
    %35 = comb.extract %io_ptw_resp_bits_entry_tag from 0 {sv.namehint = "_hit_hit2_T"} : (i24) -> i6
    %36 = comb.extract %io_requestor_0_req_bits_vaddr from 15 {sv.namehint = "_p_hit_hit2_T_1"} : (i39) -> i6
    %37 = comb.icmp bin eq %35, %36 {sv.namehint = "p_hit_hit2"} : i6
    %38 = comb.extract %io_requestor_0_req_bits_vaddr from 12 {sv.namehint = "_p_ppn_T_7"} : (i39) -> i3
    %39 = comb.icmp bin eq %io_ptw_resp_bits_entry_level, %c-2_i2 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_15"} : i2
    %40 = comb.and bin %37, %34, %31 {sv.namehint = "_p_hit_T_2"} : i1
    %41 = comb.icmp bin eq %io_ptw_resp_bits_entry_level, %c1_i2 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_13"} : i2
    %42 = comb.xor %41, %true : i1
    %43 = comb.or %42, %34 : i1
    %44 = comb.and %43, %31 {sv.namehint = "_p_hit_T_5"} : i1
    %45 = comb.mux bin %39, %40, %44 {sv.namehint = "_p_hit_T_6"} : i1
    %46 = hw.array_create %io_ptw_resp_bits_valididx_7, %io_ptw_resp_bits_valididx_6, %io_ptw_resp_bits_valididx_5, %io_ptw_resp_bits_valididx_4, %io_ptw_resp_bits_valididx_3, %io_ptw_resp_bits_valididx_2, %io_ptw_resp_bits_valididx_1, %io_ptw_resp_bits_valididx_0 : i1
    %47 = hw.array_get %46[%38] : !hw.array<8xi1>, i3
    %48 = comb.and bin %28, %45, %47, %io_ptw_resp_valid {sv.namehint = "_p_hit_T_10"} : i1
    %p_hit = seq.firreg %48 clock %clock : i1
    %49 = comb.extract %io_ptw_resp_bits_entry_ppn from 15 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_2"} : (i21) -> i6
    %50 = comb.extract %io_requestor_0_req_bits_vaddr from 12 {sv.namehint = "_p_ppn_T_1"} : (i39) -> i18
    %51 = comb.concat %49, %50 {sv.namehint = "_p_ppn_T_2"} : i6, i18
    %52 = comb.extract %io_ptw_resp_bits_entry_ppn from 6 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_5"} : (i21) -> i15
    %53 = comb.extract %io_requestor_0_req_bits_vaddr from 12 {sv.namehint = "_p_ppn_T_4"} : (i39) -> i9
    %54 = comb.concat %52, %53 {sv.namehint = "_p_ppn_T_5"} : i15, i9
    %55 = hw.array_create %io_ptw_resp_bits_ppn_low_7, %io_ptw_resp_bits_ppn_low_6, %io_ptw_resp_bits_ppn_low_5, %io_ptw_resp_bits_ppn_low_4, %io_ptw_resp_bits_ppn_low_3, %io_ptw_resp_bits_ppn_low_2, %io_ptw_resp_bits_ppn_low_1, %io_ptw_resp_bits_ppn_low_0 : i3
    %56 = hw.array_get %55[%38] : !hw.array<8xi3>, i3
    %57 = comb.concat %io_ptw_resp_bits_entry_ppn, %56 {sv.namehint = "_p_ppn_T_8"} : i21, i3
    %58 = hw.array_create %c0_i24, %57, %54, %51 : i24
    %59 = hw.array_get %58[%io_ptw_resp_bits_entry_level] {sv.namehint = "_p_ppn_T_14"} : !hw.array<4xi24>, i2
    %p_ppn = seq.firreg %60 clock %clock : i24
    %60 = comb.mux bin %io_ptw_resp_valid, %59, %p_ppn : i24
    %p_perm_pf = seq.firreg %61 clock %clock : i1
    %p_perm_af = seq.firreg %62 clock %clock : i1
    %p_perm_a = seq.firreg %63 clock %clock : i1
    %p_perm_u = seq.firreg %64 clock %clock : i1
    %p_perm_x = seq.firreg %65 clock %clock : i1
    %61 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_pf, %p_perm_pf : i1
    %62 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_af, %p_perm_af : i1
    %63 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_entry_perm_a, %p_perm_a : i1
    %64 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_entry_perm_u, %p_perm_u : i1
    %65 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_entry_perm_x, %p_perm_x : i1
    %66 = comb.or bin %entries.io_r_resp_0_bits_hit, %p_hit {sv.namehint = "hit_read_0"} : i1
    %67 = comb.xor bin %66, %true {sv.namehint = "_miss_T"} : i1
    %68 = comb.and bin %67, %4 {sv.namehint = "miss_read_0"} : i1
    %69 = comb.extract %req_out_0_vaddr from 0 {sv.namehint = "vaddr"} : (i39) -> i36
    %70 = comb.mux bin %p_hit, %p_ppn, %entries.io_r_resp_0_bits_ppn_0 {sv.namehint = "ppn_0"} : i24
    %71 = comb.mux bin %p_hit, %p_perm_pf, %entries.io_r_resp_0_bits_perm_0_pf {sv.namehint = "perm_0_pf"} : i1
    %72 = comb.mux bin %p_hit, %p_perm_af, %entries.io_r_resp_0_bits_perm_0_af {sv.namehint = "perm_0_af"} : i1
    %73 = comb.mux bin %p_hit, %p_perm_a, %entries.io_r_resp_0_bits_perm_0_a {sv.namehint = "perm_0_a"} : i1
    %74 = comb.mux bin %p_hit, %p_perm_u, %entries.io_r_resp_0_bits_perm_0_u {sv.namehint = "perm_0_u"} : i1
    %75 = comb.mux bin %p_hit, %p_perm_x, %entries.io_r_resp_0_bits_perm_0_x {sv.namehint = "perm_0_x"} : i1
    %76 = comb.extract %req_out_0_vaddr from 0 {sv.namehint = "_paddr_T"} : (i39) -> i12
    %77 = comb.concat %70, %76 {sv.namehint = "paddr"} : i24, i12
    %78 = comb.mux bin %4, %77, %69 {sv.namehint = "_io_requestor_0_resp_bits_paddr_0_T"} : i36
    %79 = comb.extract %io_requestor_1_req_bits_vaddr from 30 {sv.namehint = "_p_hit_hit0_T_3"} : (i39) -> i9
    %80 = comb.icmp bin eq %29, %79 {sv.namehint = "p_hit_hit0_1"} : i9
    %81 = comb.extract %io_requestor_1_req_bits_vaddr from 21 {sv.namehint = "_p_hit_hit1_T_3"} : (i39) -> i9
    %82 = comb.icmp bin eq %32, %81 {sv.namehint = "p_hit_hit1_1"} : i9
    %83 = comb.extract %io_requestor_1_req_bits_vaddr from 15 {sv.namehint = "_p_hit_hit2_T_3"} : (i39) -> i6
    %84 = comb.icmp bin eq %35, %83 {sv.namehint = "p_hit_hit2_1"} : i6
    %85 = comb.extract %io_requestor_1_req_bits_vaddr from 12 {sv.namehint = "_p_ppn_T_23"} : (i39) -> i3
    %86 = comb.and bin %84, %82, %80 {sv.namehint = "_p_hit_T_13"} : i1
    %87 = comb.xor %41, %true : i1
    %88 = comb.or %87, %82 : i1
    %89 = comb.and %88, %80 {sv.namehint = "_p_hit_T_16"} : i1
    %90 = comb.mux bin %39, %86, %89 {sv.namehint = "_p_hit_T_17"} : i1
    %91 = hw.array_get %46[%85] : !hw.array<8xi1>, i3
    %92 = comb.and bin %28, %90, %91, %io_ptw_resp_valid {sv.namehint = "_p_hit_T_21"} : i1
    %p_hit_1 = seq.firreg %92 clock %clock : i1
    %93 = comb.extract %io_requestor_1_req_bits_vaddr from 12 {sv.namehint = "_p_ppn_T_17"} : (i39) -> i18
    %94 = comb.concat %49, %93 {sv.namehint = "_p_ppn_T_18"} : i6, i18
    %95 = comb.extract %io_requestor_1_req_bits_vaddr from 12 {sv.namehint = "_p_ppn_T_20"} : (i39) -> i9
    %96 = comb.concat %52, %95 {sv.namehint = "_p_ppn_T_21"} : i15, i9
    %97 = hw.array_get %55[%85] : !hw.array<8xi3>, i3
    %98 = comb.concat %io_ptw_resp_bits_entry_ppn, %97 {sv.namehint = "_p_ppn_T_24"} : i21, i3
    %99 = hw.array_create %c0_i24, %98, %96, %94 : i24
    %100 = hw.array_get %99[%io_ptw_resp_bits_entry_level] {sv.namehint = "_p_ppn_T_30"} : !hw.array<4xi24>, i2
    %p_ppn_1 = seq.firreg %101 clock %clock : i24
    %101 = comb.mux bin %io_ptw_resp_valid, %100, %p_ppn_1 : i24
    %p_perm_1_pf = seq.firreg %102 clock %clock : i1
    %p_perm_1_af = seq.firreg %103 clock %clock : i1
    %p_perm_1_a = seq.firreg %104 clock %clock : i1
    %p_perm_1_u = seq.firreg %105 clock %clock : i1
    %p_perm_1_x = seq.firreg %106 clock %clock : i1
    %102 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_pf, %p_perm_1_pf : i1
    %103 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_af, %p_perm_1_af : i1
    %104 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_entry_perm_a, %p_perm_1_a : i1
    %105 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_entry_perm_u, %p_perm_1_u : i1
    %106 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_entry_perm_x, %p_perm_1_x : i1
    %107 = comb.or bin %entries.io_r_resp_1_bits_hit, %p_hit_1 {sv.namehint = "hit_read_1"} : i1
    %108 = comb.xor bin %107, %true {sv.namehint = "_miss_T_1"} : i1
    %109 = comb.and bin %108, %4 {sv.namehint = "miss_read_1"} : i1
    %110 = comb.extract %req_out_1_vaddr from 0 {sv.namehint = "vaddr_1"} : (i39) -> i36
    %111 = comb.mux bin %p_hit_1, %p_ppn_1, %entries.io_r_resp_1_bits_ppn_0 {sv.namehint = "ppn_1_0"} : i24
    %112 = comb.mux bin %p_hit_1, %p_perm_1_pf, %entries.io_r_resp_1_bits_perm_0_pf {sv.namehint = "perm_1_0_pf"} : i1
    %113 = comb.mux bin %p_hit_1, %p_perm_1_af, %entries.io_r_resp_1_bits_perm_0_af {sv.namehint = "perm_1_0_af"} : i1
    %114 = comb.mux bin %p_hit_1, %p_perm_1_a, %entries.io_r_resp_1_bits_perm_0_a {sv.namehint = "perm_1_0_a"} : i1
    %115 = comb.mux bin %p_hit_1, %p_perm_1_u, %entries.io_r_resp_1_bits_perm_0_u {sv.namehint = "perm_1_0_u"} : i1
    %116 = comb.mux bin %p_hit_1, %p_perm_1_x, %entries.io_r_resp_1_bits_perm_0_x {sv.namehint = "perm_1_0_x"} : i1
    %117 = comb.extract %req_out_1_vaddr from 0 {sv.namehint = "_paddr_T_1"} : (i39) -> i12
    %118 = comb.concat %111, %117 {sv.namehint = "paddr_1"} : i24, i12
    %119 = comb.mux bin %4, %118, %110 {sv.namehint = "_io_requestor_1_resp_bits_paddr_0_T"} : i36
    %120 = comb.extract %io_requestor_2_req_bits_vaddr from 30 {sv.namehint = "_p_hit_hit0_T_5"} : (i39) -> i9
    %121 = comb.icmp bin eq %29, %120 {sv.namehint = "p_hit_hit0_2"} : i9
    %122 = comb.extract %io_requestor_2_req_bits_vaddr from 21 {sv.namehint = "_p_hit_hit1_T_5"} : (i39) -> i9
    %123 = comb.icmp bin eq %32, %122 {sv.namehint = "p_hit_hit1_2"} : i9
    %124 = comb.extract %io_requestor_2_req_bits_vaddr from 15 {sv.namehint = "_p_hit_hit2_T_5"} : (i39) -> i6
    %125 = comb.icmp bin eq %35, %124 {sv.namehint = "p_hit_hit2_2"} : i6
    %126 = comb.extract %io_requestor_2_req_bits_vaddr from 12 {sv.namehint = "_p_ppn_T_39"} : (i39) -> i3
    %127 = comb.and bin %125, %123, %121 {sv.namehint = "_p_hit_T_24"} : i1
    %128 = comb.xor %41, %true : i1
    %129 = comb.or %128, %123 : i1
    %130 = comb.and %129, %121 {sv.namehint = "_p_hit_T_27"} : i1
    %131 = comb.mux bin %39, %127, %130 {sv.namehint = "_p_hit_T_28"} : i1
    %132 = hw.array_get %46[%126] : !hw.array<8xi1>, i3
    %133 = comb.and bin %28, %131, %132, %io_ptw_resp_valid {sv.namehint = "_p_hit_T_32"} : i1
    %p_hit_2 = seq.firreg %133 clock %clock : i1
    %134 = comb.extract %io_requestor_2_req_bits_vaddr from 12 {sv.namehint = "_p_ppn_T_33"} : (i39) -> i18
    %135 = comb.concat %49, %134 {sv.namehint = "_p_ppn_T_34"} : i6, i18
    %136 = comb.extract %io_requestor_2_req_bits_vaddr from 12 {sv.namehint = "_p_ppn_T_36"} : (i39) -> i9
    %137 = comb.concat %52, %136 {sv.namehint = "_p_ppn_T_37"} : i15, i9
    %138 = hw.array_get %55[%126] : !hw.array<8xi3>, i3
    %139 = comb.concat %io_ptw_resp_bits_entry_ppn, %138 {sv.namehint = "_p_ppn_T_40"} : i21, i3
    %140 = hw.array_create %c0_i24, %139, %137, %135 : i24
    %141 = hw.array_get %140[%io_ptw_resp_bits_entry_level] {sv.namehint = "_p_ppn_T_46"} : !hw.array<4xi24>, i2
    %p_ppn_2 = seq.firreg %142 clock %clock : i24
    %142 = comb.mux bin %io_ptw_resp_valid, %141, %p_ppn_2 : i24
    %p_perm_2_pf = seq.firreg %143 clock %clock : i1
    %p_perm_2_af = seq.firreg %144 clock %clock : i1
    %p_perm_2_a = seq.firreg %145 clock %clock : i1
    %p_perm_2_u = seq.firreg %146 clock %clock : i1
    %p_perm_2_x = seq.firreg %147 clock %clock : i1
    %143 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_pf, %p_perm_2_pf : i1
    %144 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_af, %p_perm_2_af : i1
    %145 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_entry_perm_a, %p_perm_2_a : i1
    %146 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_entry_perm_u, %p_perm_2_u : i1
    %147 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_entry_perm_x, %p_perm_2_x : i1
    %148 = comb.or bin %entries.io_r_resp_2_bits_hit, %p_hit_2 {sv.namehint = "hit_read_2"} : i1
    %149 = comb.xor bin %148, %true {sv.namehint = "_miss_T_2"} : i1
    %150 = comb.and bin %149, %4 {sv.namehint = "miss_read_2"} : i1
    %151 = comb.extract %req_out_2_vaddr from 0 {sv.namehint = "vaddr_2"} : (i39) -> i36
    %152 = comb.mux bin %p_hit_2, %p_ppn_2, %entries.io_r_resp_2_bits_ppn_0 {sv.namehint = "ppn_2_0"} : i24
    %153 = comb.mux bin %p_hit_2, %p_perm_2_pf, %entries.io_r_resp_2_bits_perm_0_pf {sv.namehint = "perm_2_0_pf"} : i1
    %154 = comb.mux bin %p_hit_2, %p_perm_2_af, %entries.io_r_resp_2_bits_perm_0_af {sv.namehint = "perm_2_0_af"} : i1
    %155 = comb.mux bin %p_hit_2, %p_perm_2_a, %entries.io_r_resp_2_bits_perm_0_a {sv.namehint = "perm_2_0_a"} : i1
    %156 = comb.mux bin %p_hit_2, %p_perm_2_u, %entries.io_r_resp_2_bits_perm_0_u {sv.namehint = "perm_2_0_u"} : i1
    %157 = comb.mux bin %p_hit_2, %p_perm_2_x, %entries.io_r_resp_2_bits_perm_0_x {sv.namehint = "perm_2_0_x"} : i1
    %158 = comb.extract %req_out_2_vaddr from 0 {sv.namehint = "_paddr_T_2"} : (i39) -> i12
    %159 = comb.concat %152, %158 {sv.namehint = "paddr_2"} : i24, i12
    %160 = comb.mux bin %4, %159, %151 {sv.namehint = "_io_requestor_2_resp_bits_paddr_0_T"} : i36
    %161 = comb.extract %io_requestor_3_req_bits_vaddr from 30 {sv.namehint = "_p_hit_hit0_T_7"} : (i39) -> i9
    %162 = comb.icmp bin eq %29, %161 {sv.namehint = "p_hit_hit0_3"} : i9
    %163 = comb.extract %io_requestor_3_req_bits_vaddr from 21 {sv.namehint = "_p_hit_hit1_T_7"} : (i39) -> i9
    %164 = comb.icmp bin eq %32, %163 {sv.namehint = "p_hit_hit1_3"} : i9
    %165 = comb.extract %io_requestor_3_req_bits_vaddr from 15 {sv.namehint = "_p_hit_hit2_T_7"} : (i39) -> i6
    %166 = comb.icmp bin eq %35, %165 {sv.namehint = "p_hit_hit2_3"} : i6
    %167 = comb.extract %io_requestor_3_req_bits_vaddr from 12 {sv.namehint = "_p_ppn_T_55"} : (i39) -> i3
    %168 = comb.and bin %166, %164, %162 {sv.namehint = "_p_hit_T_35"} : i1
    %169 = comb.xor %41, %true : i1
    %170 = comb.or %169, %164 : i1
    %171 = comb.and %170, %162 {sv.namehint = "_p_hit_T_38"} : i1
    %172 = comb.mux bin %39, %168, %171 {sv.namehint = "_p_hit_T_39"} : i1
    %173 = hw.array_get %46[%167] : !hw.array<8xi1>, i3
    %174 = comb.and bin %28, %172, %173, %io_ptw_resp_valid {sv.namehint = "_p_hit_T_43"} : i1
    %p_hit_3 = seq.firreg %174 clock %clock : i1
    %175 = comb.extract %io_requestor_3_req_bits_vaddr from 12 {sv.namehint = "_p_ppn_T_49"} : (i39) -> i18
    %176 = comb.concat %49, %175 {sv.namehint = "_p_ppn_T_50"} : i6, i18
    %177 = comb.extract %io_requestor_3_req_bits_vaddr from 12 {sv.namehint = "_p_ppn_T_52"} : (i39) -> i9
    %178 = comb.concat %52, %177 {sv.namehint = "_p_ppn_T_53"} : i15, i9
    %179 = hw.array_get %55[%167] : !hw.array<8xi3>, i3
    %180 = comb.concat %io_ptw_resp_bits_entry_ppn, %179 {sv.namehint = "_p_ppn_T_56"} : i21, i3
    %181 = hw.array_create %c0_i24, %180, %178, %176 : i24
    %182 = hw.array_get %181[%io_ptw_resp_bits_entry_level] {sv.namehint = "_p_ppn_T_62"} : !hw.array<4xi24>, i2
    %p_ppn_3 = seq.firreg %183 clock %clock : i24
    %183 = comb.mux bin %io_ptw_resp_valid, %182, %p_ppn_3 : i24
    %p_perm_3_pf = seq.firreg %184 clock %clock : i1
    %p_perm_3_af = seq.firreg %185 clock %clock : i1
    %p_perm_3_a = seq.firreg %186 clock %clock : i1
    %p_perm_3_u = seq.firreg %187 clock %clock : i1
    %p_perm_3_x = seq.firreg %188 clock %clock : i1
    %184 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_pf, %p_perm_3_pf : i1
    %185 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_af, %p_perm_3_af : i1
    %186 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_entry_perm_a, %p_perm_3_a : i1
    %187 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_entry_perm_u, %p_perm_3_u : i1
    %188 = comb.mux bin %io_ptw_resp_valid, %io_ptw_resp_bits_entry_perm_x, %p_perm_3_x : i1
    %189 = comb.or bin %entries.io_r_resp_3_bits_hit, %p_hit_3 {sv.namehint = "hit_read_3"} : i1
    %190 = comb.xor bin %189, %true {sv.namehint = "_miss_T_3"} : i1
    %191 = comb.and bin %190, %4 {sv.namehint = "miss_read_3"} : i1
    %192 = comb.extract %req_out_3_vaddr from 0 {sv.namehint = "vaddr_3"} : (i39) -> i36
    %193 = comb.mux bin %p_hit_3, %p_ppn_3, %entries.io_r_resp_3_bits_ppn_0 {sv.namehint = "ppn_3_0"} : i24
    %194 = comb.mux bin %p_hit_3, %p_perm_3_pf, %entries.io_r_resp_3_bits_perm_0_pf {sv.namehint = "perm_3_0_pf"} : i1
    %195 = comb.mux bin %p_hit_3, %p_perm_3_af, %entries.io_r_resp_3_bits_perm_0_af {sv.namehint = "perm_3_0_af"} : i1
    %196 = comb.mux bin %p_hit_3, %p_perm_3_a, %entries.io_r_resp_3_bits_perm_0_a {sv.namehint = "perm_3_0_a"} : i1
    %197 = comb.mux bin %p_hit_3, %p_perm_3_u, %entries.io_r_resp_3_bits_perm_0_u {sv.namehint = "perm_3_0_u"} : i1
    %198 = comb.mux bin %p_hit_3, %p_perm_3_x, %entries.io_r_resp_3_bits_perm_0_x {sv.namehint = "perm_3_0_x"} : i1
    %199 = comb.extract %req_out_3_vaddr from 0 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_17"} : (i39) -> i12
    %200 = comb.concat %193, %199 {sv.namehint = "paddr_3"} : i24, i12
    %201 = comb.mux bin %4, %200, %192 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T"} : i36
    %202 = comb.xor bin %73, %true {sv.namehint = "_instrUpdate_T"} : i1
    %203 = comb.icmp bin eq %io_csr_priv_imode, %c0_i2 {sv.namehint = "_modeCheck_T_36"} : i2
    %204 = comb.xor bin %74, %true {sv.namehint = "_modeCheck_T_1"} : i1
    %205 = comb.and bin %203, %204 {sv.namehint = "_modeCheck_T_2"} : i1
    %206 = comb.icmp bin eq %io_csr_priv_imode, %c1_i2 {sv.namehint = "_modeCheck_T_39"} : i2
    %207 = comb.and bin %206, %74 {sv.namehint = "_modeCheck_T_7"} : i1
    %208 = comb.or bin %205, %207 {sv.namehint = "_modeCheck_T_8"} : i1
    %209 = comb.xor bin %208, %true {sv.namehint = "modeCheck"} : i1
    %210 = comb.and bin %209, %75 {sv.namehint = "_instrPermFail_T"} : i1
    %211 = comb.xor bin %210, %true {sv.namehint = "instrPermFail"} : i1
    %212 = comb.xor bin %72, %true {sv.namehint = "_io_requestor_0_resp_bits_excp_0_pf_instr_T_2"} : i1
    %213 = comb.or bin %211, %71, %202 {sv.namehint = "_io_requestor_0_resp_bits_excp_0_pf_instr_T"} : i1
    %214 = comb.and bin %213, %4, %212 {sv.namehint = "_io_requestor_0_resp_bits_excp_0_pf_instr_T_3"} : i1
    %215 = comb.and bin %72, %4 {sv.namehint = "_io_requestor_0_resp_bits_excp_0_af_instr_T_3"} : i1
    %216 = comb.xor bin %114, %true {sv.namehint = "_instrUpdate_T_3"} : i1
    %217 = comb.xor bin %115, %true {sv.namehint = "_modeCheck_T_10"} : i1
    %218 = comb.and bin %203, %217 {sv.namehint = "_modeCheck_T_11"} : i1
    %219 = comb.and bin %206, %115 {sv.namehint = "_modeCheck_T_16"} : i1
    %220 = comb.or bin %218, %219 {sv.namehint = "_modeCheck_T_17"} : i1
    %221 = comb.xor bin %220, %true {sv.namehint = "modeCheck_1"} : i1
    %222 = comb.and bin %221, %116 {sv.namehint = "_instrPermFail_T_1"} : i1
    %223 = comb.xor bin %222, %true {sv.namehint = "instrPermFail_1"} : i1
    %224 = comb.xor bin %113, %true {sv.namehint = "_io_requestor_1_resp_bits_excp_0_pf_instr_T_2"} : i1
    %225 = comb.or bin %223, %112, %216 {sv.namehint = "_io_requestor_1_resp_bits_excp_0_pf_instr_T"} : i1
    %226 = comb.and bin %225, %4, %224 {sv.namehint = "_io_requestor_1_resp_bits_excp_0_pf_instr_T_3"} : i1
    %227 = comb.and bin %113, %4 {sv.namehint = "_io_requestor_1_resp_bits_excp_0_af_instr_T_3"} : i1
    %228 = comb.xor bin %155, %true {sv.namehint = "_instrUpdate_T_6"} : i1
    %229 = comb.xor bin %156, %true {sv.namehint = "_modeCheck_T_19"} : i1
    %230 = comb.and bin %203, %229 {sv.namehint = "_modeCheck_T_20"} : i1
    %231 = comb.and bin %206, %156 {sv.namehint = "_modeCheck_T_25"} : i1
    %232 = comb.or bin %230, %231 {sv.namehint = "_modeCheck_T_26"} : i1
    %233 = comb.xor bin %232, %true {sv.namehint = "modeCheck_2"} : i1
    %234 = comb.and bin %233, %157 {sv.namehint = "_instrPermFail_T_2"} : i1
    %235 = comb.xor bin %234, %true {sv.namehint = "instrPermFail_2"} : i1
    %236 = comb.xor bin %154, %true {sv.namehint = "_io_requestor_2_resp_bits_excp_0_pf_instr_T_2"} : i1
    %237 = comb.or bin %235, %153, %228 {sv.namehint = "_io_requestor_2_resp_bits_excp_0_pf_instr_T"} : i1
    %238 = comb.and bin %237, %4, %236 {sv.namehint = "_io_requestor_2_resp_bits_excp_0_pf_instr_T_3"} : i1
    %239 = comb.and bin %154, %4 {sv.namehint = "_io_requestor_2_resp_bits_excp_0_af_instr_T_3"} : i1
    %240 = comb.xor bin %196, %true {sv.namehint = "_instrUpdate_T_9"} : i1
    %241 = comb.extract %req_out_3_cmd from 0 {sv.namehint = "_io_requestor_3_resp_bits_excp_0_af_instr_T_4"} : (i3) -> i2
    %242 = comb.icmp bin eq %241, %c-2_i2 {sv.namehint = "_instrUpdate_T_11"} : i2
    %243 = comb.and bin %240, %242 {sv.namehint = "instrUpdate_3"} : i1
    %244 = comb.xor bin %197, %true {sv.namehint = "_modeCheck_T_28"} : i1
    %245 = comb.and bin %203, %244 {sv.namehint = "_modeCheck_T_29"} : i1
    %246 = comb.and bin %206, %197 {sv.namehint = "_modeCheck_T_34"} : i1
    %247 = comb.or bin %245, %246 {sv.namehint = "_modeCheck_T_35"} : i1
    %248 = comb.xor bin %247, %true {sv.namehint = "modeCheck_3"} : i1
    %249 = comb.and bin %248, %198 {sv.namehint = "_instrPermFail_T_3"} : i1
    %250 = comb.xor bin %249, %true {sv.namehint = "instrPermFail_3"} : i1
    %251 = comb.or bin %250, %194 {sv.namehint = "_instrPf_T_9"} : i1
    %252 = comb.icmp bin eq %241, %c-2_i2 {sv.namehint = "_instrPf_T_11"} : i2
    %253 = comb.and bin %251, %252 {sv.namehint = "instrPf_3"} : i1
    %254 = comb.xor bin %195, %true {sv.namehint = "_io_requestor_3_resp_bits_excp_0_pf_instr_T_2"} : i1
    %255 = comb.or bin %253, %243 {sv.namehint = "_io_requestor_3_resp_bits_excp_0_pf_instr_T"} : i1
    %256 = comb.and bin %255, %4, %254 {sv.namehint = "_io_requestor_3_resp_bits_excp_0_pf_instr_T_3"} : i1
    %257 = comb.icmp bin eq %241, %c-2_i2 {sv.namehint = "_io_requestor_3_resp_bits_excp_0_af_instr_T_1"} : i2
    %258 = comb.and bin %195, %257, %4 {sv.namehint = "_io_requestor_3_resp_bits_excp_0_af_instr_T_3"} : i1
    %259 = comb.extract %req_out_0_vaddr from 12 {sv.namehint = "ptw_already_back_x1"} : (i39) -> i27
    %260 = comb.extract %req_out_0_vaddr from 30 {sv.namehint = "_ptw_just_back_hit0_T_1"} : (i39) -> i9
    %261 = comb.icmp bin eq %29, %260 {sv.namehint = "ptw_just_back_hit0"} : i9
    %262 = comb.extract %req_out_0_vaddr from 21 {sv.namehint = "_ptw_just_back_hit1_T_1"} : (i39) -> i9
    %263 = comb.icmp bin eq %32, %262 {sv.namehint = "ptw_just_back_hit1"} : i9
    %264 = comb.extract %req_out_0_vaddr from 15 {sv.namehint = "_ptw_just_back_hit2_T_1"} : (i39) -> i6
    %265 = comb.icmp bin eq %35, %264 {sv.namehint = "ptw_just_back_hit2"} : i6
    %266 = comb.extract %req_out_0_vaddr from 12 {sv.namehint = "_ptw_just_back_addr_low_hit_T"} : (i39) -> i3
    %267 = comb.and bin %265, %263, %261 {sv.namehint = "_ptw_just_back_T_4"} : i1
    %268 = comb.xor %41, %true : i1
    %269 = comb.or %268, %263 : i1
    %270 = comb.and %269, %261 {sv.namehint = "_ptw_just_back_T_7"} : i1
    %271 = comb.mux bin %39, %267, %270 {sv.namehint = "_ptw_just_back_T_8"} : i1
    %272 = hw.array_get %46[%266] : !hw.array<8xi1>, i3
    %273 = comb.and bin %io_ptw_resp_valid, %28, %271, %272 {sv.namehint = "ptw_just_back"} : i1
    %ptw_already_back_REG = seq.firreg %io_ptw_resp_valid clock %clock : i1
    %ptw_already_back_qual1_entry_tag = seq.firreg %io_ptw_resp_bits_entry_tag clock %clock : i24
    %ptw_already_back_qual1_entry_asid = seq.firreg %io_ptw_resp_bits_entry_asid clock %clock : i16
    %ptw_already_back_qual1_entry_level = seq.firreg %io_ptw_resp_bits_entry_level clock %clock : i2
    %ptw_already_back_qual1_valididx_0 = seq.firreg %io_ptw_resp_bits_valididx_0 clock %clock : i1
    %ptw_already_back_qual1_valididx_1 = seq.firreg %io_ptw_resp_bits_valididx_1 clock %clock : i1
    %ptw_already_back_qual1_valididx_2 = seq.firreg %io_ptw_resp_bits_valididx_2 clock %clock : i1
    %ptw_already_back_qual1_valididx_3 = seq.firreg %io_ptw_resp_bits_valididx_3 clock %clock : i1
    %ptw_already_back_qual1_valididx_4 = seq.firreg %io_ptw_resp_bits_valididx_4 clock %clock : i1
    %ptw_already_back_qual1_valididx_5 = seq.firreg %io_ptw_resp_bits_valididx_5 clock %clock : i1
    %ptw_already_back_qual1_valididx_6 = seq.firreg %io_ptw_resp_bits_valididx_6 clock %clock : i1
    %ptw_already_back_qual1_valididx_7 = seq.firreg %io_ptw_resp_bits_valididx_7 clock %clock : i1
    %274 = comb.icmp bin eq %ptw_already_back_qual1_entry_asid, %io_csr_satp_asid {sv.namehint = "ptw_already_back_asid_hit"} : i16
    %275 = comb.extract %ptw_already_back_qual1_entry_tag from 15 {sv.namehint = "_ptw_already_back_hit0_T"} : (i24) -> i9
    %276 = comb.extract %req_out_0_vaddr from 30 {sv.namehint = "_ptw_already_back_hit0_T_1"} : (i39) -> i9
    %277 = comb.icmp bin eq %275, %276 {sv.namehint = "ptw_already_back_hit0"} : i9
    %278 = comb.extract %ptw_already_back_qual1_entry_tag from 6 {sv.namehint = "_ptw_already_back_hit1_T"} : (i24) -> i9
    %279 = comb.extract %req_out_0_vaddr from 21 {sv.namehint = "_ptw_already_back_hit1_T_1"} : (i39) -> i9
    %280 = comb.icmp bin eq %278, %279 {sv.namehint = "ptw_already_back_hit1"} : i9
    %281 = comb.extract %ptw_already_back_qual1_entry_tag from 0 {sv.namehint = "_ptw_already_back_hit2_T"} : (i24) -> i6
    %282 = comb.extract %req_out_0_vaddr from 15 {sv.namehint = "_ptw_already_back_hit2_T_1"} : (i39) -> i6
    %283 = comb.icmp bin eq %281, %282 {sv.namehint = "ptw_already_back_hit2"} : i6
    %284 = comb.extract %req_out_0_vaddr from 12 {sv.namehint = "_ptw_already_back_addr_low_hit_T"} : (i39) -> i3
    %285 = comb.icmp bin eq %ptw_already_back_qual1_entry_level, %c-2_i2 {sv.namehint = "_ptw_already_back_T_1"} : i2
    %286 = comb.and bin %283, %280, %277 {sv.namehint = "_ptw_already_back_T_3"} : i1
    %287 = comb.icmp bin ne %ptw_already_back_qual1_entry_level, %c1_i2 : i2
    %288 = comb.or %287, %280 : i1
    %289 = comb.and %288, %277 {sv.namehint = "_ptw_already_back_T_6"} : i1
    %290 = comb.mux bin %285, %286, %289 {sv.namehint = "_ptw_already_back_T_7"} : i1
    %291 = hw.array_create %ptw_already_back_qual1_valididx_7, %ptw_already_back_qual1_valididx_6, %ptw_already_back_qual1_valididx_5, %ptw_already_back_qual1_valididx_4, %ptw_already_back_qual1_valididx_3, %ptw_already_back_qual1_valididx_2, %ptw_already_back_qual1_valididx_1, %ptw_already_back_qual1_valididx_0 : i1
    %292 = hw.array_get %291[%284] : !hw.array<8xi1>, i3
    %293 = comb.and bin %ptw_already_back_REG, %274, %290, %292 {sv.namehint = "ptw_already_back"} : i1
    %294 = comb.or bin %273, %293 {sv.namehint = "_io_tlbreplay_0_T_1"} : i1
    %295 = comb.xor bin %294, %true {sv.namehint = "_io_ptw_req_0_valid_T_2"} : i1
    %296 = comb.and bin %req_out_v_0, %68, %295 {sv.namehint = "_io_ptw_req_0_valid_T_3"} : i1
    %297 = comb.extract %req_out_1_vaddr from 12 {sv.namehint = "ptw_already_back_x1_1"} : (i39) -> i27
    %298 = comb.extract %req_out_1_vaddr from 30 {sv.namehint = "_ptw_just_back_hit0_T_3"} : (i39) -> i9
    %299 = comb.icmp bin eq %29, %298 {sv.namehint = "ptw_just_back_hit0_1"} : i9
    %300 = comb.extract %req_out_1_vaddr from 21 {sv.namehint = "_ptw_just_back_hit1_T_3"} : (i39) -> i9
    %301 = comb.icmp bin eq %32, %300 {sv.namehint = "ptw_just_back_hit1_1"} : i9
    %302 = comb.extract %req_out_1_vaddr from 15 {sv.namehint = "_ptw_just_back_hit2_T_3"} : (i39) -> i6
    %303 = comb.icmp bin eq %35, %302 {sv.namehint = "ptw_just_back_hit2_1"} : i6
    %304 = comb.extract %req_out_1_vaddr from 12 {sv.namehint = "_ptw_just_back_addr_low_hit_T_1"} : (i39) -> i3
    %305 = comb.and bin %303, %301, %299 {sv.namehint = "_ptw_just_back_T_15"} : i1
    %306 = comb.xor %41, %true : i1
    %307 = comb.or %306, %301 : i1
    %308 = comb.and %307, %299 {sv.namehint = "_ptw_just_back_T_18"} : i1
    %309 = comb.mux bin %39, %305, %308 {sv.namehint = "_ptw_just_back_T_19"} : i1
    %310 = hw.array_get %46[%304] : !hw.array<8xi1>, i3
    %311 = comb.and bin %io_ptw_resp_valid, %28, %309, %310 {sv.namehint = "ptw_just_back_1"} : i1
    %ptw_already_back_REG_1 = seq.firreg %io_ptw_resp_valid clock %clock : i1
    %ptw_already_back_qual1_1_entry_tag = seq.firreg %io_ptw_resp_bits_entry_tag clock %clock : i24
    %ptw_already_back_qual1_1_entry_asid = seq.firreg %io_ptw_resp_bits_entry_asid clock %clock : i16
    %ptw_already_back_qual1_1_entry_level = seq.firreg %io_ptw_resp_bits_entry_level clock %clock : i2
    %ptw_already_back_qual1_1_valididx_0 = seq.firreg %io_ptw_resp_bits_valididx_0 clock %clock : i1
    %ptw_already_back_qual1_1_valididx_1 = seq.firreg %io_ptw_resp_bits_valididx_1 clock %clock : i1
    %ptw_already_back_qual1_1_valididx_2 = seq.firreg %io_ptw_resp_bits_valididx_2 clock %clock : i1
    %ptw_already_back_qual1_1_valididx_3 = seq.firreg %io_ptw_resp_bits_valididx_3 clock %clock : i1
    %ptw_already_back_qual1_1_valididx_4 = seq.firreg %io_ptw_resp_bits_valididx_4 clock %clock : i1
    %ptw_already_back_qual1_1_valididx_5 = seq.firreg %io_ptw_resp_bits_valididx_5 clock %clock : i1
    %ptw_already_back_qual1_1_valididx_6 = seq.firreg %io_ptw_resp_bits_valididx_6 clock %clock : i1
    %ptw_already_back_qual1_1_valididx_7 = seq.firreg %io_ptw_resp_bits_valididx_7 clock %clock : i1
    %312 = comb.icmp bin eq %ptw_already_back_qual1_1_entry_asid, %io_csr_satp_asid {sv.namehint = "ptw_already_back_asid_hit_1"} : i16
    %313 = comb.extract %ptw_already_back_qual1_1_entry_tag from 15 {sv.namehint = "_ptw_already_back_hit0_T_2"} : (i24) -> i9
    %314 = comb.extract %req_out_1_vaddr from 30 {sv.namehint = "_ptw_already_back_hit0_T_3"} : (i39) -> i9
    %315 = comb.icmp bin eq %313, %314 {sv.namehint = "ptw_already_back_hit0_1"} : i9
    %316 = comb.extract %ptw_already_back_qual1_1_entry_tag from 6 {sv.namehint = "_ptw_already_back_hit1_T_2"} : (i24) -> i9
    %317 = comb.extract %req_out_1_vaddr from 21 {sv.namehint = "_ptw_already_back_hit1_T_3"} : (i39) -> i9
    %318 = comb.icmp bin eq %316, %317 {sv.namehint = "ptw_already_back_hit1_1"} : i9
    %319 = comb.extract %ptw_already_back_qual1_1_entry_tag from 0 {sv.namehint = "_ptw_already_back_hit2_T_2"} : (i24) -> i6
    %320 = comb.extract %req_out_1_vaddr from 15 {sv.namehint = "_ptw_already_back_hit2_T_3"} : (i39) -> i6
    %321 = comb.icmp bin eq %319, %320 {sv.namehint = "ptw_already_back_hit2_1"} : i6
    %322 = comb.extract %req_out_1_vaddr from 12 {sv.namehint = "_ptw_already_back_addr_low_hit_T_1"} : (i39) -> i3
    %323 = comb.icmp bin eq %ptw_already_back_qual1_1_entry_level, %c-2_i2 {sv.namehint = "_ptw_already_back_T_11"} : i2
    %324 = comb.and bin %321, %318, %315 {sv.namehint = "_ptw_already_back_T_13"} : i1
    %325 = comb.icmp bin ne %ptw_already_back_qual1_1_entry_level, %c1_i2 : i2
    %326 = comb.or %325, %318 : i1
    %327 = comb.and %326, %315 {sv.namehint = "_ptw_already_back_T_16"} : i1
    %328 = comb.mux bin %323, %324, %327 {sv.namehint = "_ptw_already_back_T_17"} : i1
    %329 = hw.array_create %ptw_already_back_qual1_1_valididx_7, %ptw_already_back_qual1_1_valididx_6, %ptw_already_back_qual1_1_valididx_5, %ptw_already_back_qual1_1_valididx_4, %ptw_already_back_qual1_1_valididx_3, %ptw_already_back_qual1_1_valididx_2, %ptw_already_back_qual1_1_valididx_1, %ptw_already_back_qual1_1_valididx_0 : i1
    %330 = hw.array_get %329[%322] : !hw.array<8xi1>, i3
    %331 = comb.and bin %ptw_already_back_REG_1, %312, %328, %330 {sv.namehint = "ptw_already_back_1"} : i1
    %332 = comb.or bin %311, %331 {sv.namehint = "_io_tlbreplay_1_T_1"} : i1
    %333 = comb.xor bin %332, %true {sv.namehint = "_io_ptw_req_1_valid_T_2"} : i1
    %334 = comb.and bin %req_out_v_1, %109, %333 {sv.namehint = "_io_ptw_req_1_valid_T_3"} : i1
    %335 = comb.extract %req_out_2_vaddr from 12 {sv.namehint = "ptw_already_back_x1_2"} : (i39) -> i27
    %336 = comb.extract %req_out_2_vaddr from 30 {sv.namehint = "_ptw_just_back_hit0_T_5"} : (i39) -> i9
    %337 = comb.icmp bin eq %29, %336 {sv.namehint = "ptw_just_back_hit0_2"} : i9
    %338 = comb.extract %req_out_2_vaddr from 21 {sv.namehint = "_ptw_just_back_hit1_T_5"} : (i39) -> i9
    %339 = comb.icmp bin eq %32, %338 {sv.namehint = "ptw_just_back_hit1_2"} : i9
    %340 = comb.extract %req_out_2_vaddr from 15 {sv.namehint = "_ptw_just_back_hit2_T_5"} : (i39) -> i6
    %341 = comb.icmp bin eq %35, %340 {sv.namehint = "ptw_just_back_hit2_2"} : i6
    %342 = comb.extract %req_out_2_vaddr from 12 {sv.namehint = "_ptw_just_back_addr_low_hit_T_2"} : (i39) -> i3
    %343 = comb.and bin %341, %339, %337 {sv.namehint = "_ptw_just_back_T_26"} : i1
    %344 = comb.xor %41, %true : i1
    %345 = comb.or %344, %339 : i1
    %346 = comb.and %345, %337 {sv.namehint = "_ptw_just_back_T_29"} : i1
    %347 = comb.mux bin %39, %343, %346 {sv.namehint = "_ptw_just_back_T_30"} : i1
    %348 = hw.array_get %46[%342] : !hw.array<8xi1>, i3
    %349 = comb.and bin %io_ptw_resp_valid, %28, %347, %348 {sv.namehint = "ptw_just_back_2"} : i1
    %ptw_already_back_REG_2 = seq.firreg %io_ptw_resp_valid clock %clock : i1
    %ptw_already_back_qual1_2_entry_tag = seq.firreg %io_ptw_resp_bits_entry_tag clock %clock : i24
    %ptw_already_back_qual1_2_entry_asid = seq.firreg %io_ptw_resp_bits_entry_asid clock %clock : i16
    %ptw_already_back_qual1_2_entry_level = seq.firreg %io_ptw_resp_bits_entry_level clock %clock : i2
    %ptw_already_back_qual1_2_valididx_0 = seq.firreg %io_ptw_resp_bits_valididx_0 clock %clock : i1
    %ptw_already_back_qual1_2_valididx_1 = seq.firreg %io_ptw_resp_bits_valididx_1 clock %clock : i1
    %ptw_already_back_qual1_2_valididx_2 = seq.firreg %io_ptw_resp_bits_valididx_2 clock %clock : i1
    %ptw_already_back_qual1_2_valididx_3 = seq.firreg %io_ptw_resp_bits_valididx_3 clock %clock : i1
    %ptw_already_back_qual1_2_valididx_4 = seq.firreg %io_ptw_resp_bits_valididx_4 clock %clock : i1
    %ptw_already_back_qual1_2_valididx_5 = seq.firreg %io_ptw_resp_bits_valididx_5 clock %clock : i1
    %ptw_already_back_qual1_2_valididx_6 = seq.firreg %io_ptw_resp_bits_valididx_6 clock %clock : i1
    %ptw_already_back_qual1_2_valididx_7 = seq.firreg %io_ptw_resp_bits_valididx_7 clock %clock : i1
    %350 = comb.icmp bin eq %ptw_already_back_qual1_2_entry_asid, %io_csr_satp_asid {sv.namehint = "ptw_already_back_asid_hit_2"} : i16
    %351 = comb.extract %ptw_already_back_qual1_2_entry_tag from 15 {sv.namehint = "_ptw_already_back_hit0_T_4"} : (i24) -> i9
    %352 = comb.extract %req_out_2_vaddr from 30 {sv.namehint = "_ptw_already_back_hit0_T_5"} : (i39) -> i9
    %353 = comb.icmp bin eq %351, %352 {sv.namehint = "ptw_already_back_hit0_2"} : i9
    %354 = comb.extract %ptw_already_back_qual1_2_entry_tag from 6 {sv.namehint = "_ptw_already_back_hit1_T_4"} : (i24) -> i9
    %355 = comb.extract %req_out_2_vaddr from 21 {sv.namehint = "_ptw_already_back_hit1_T_5"} : (i39) -> i9
    %356 = comb.icmp bin eq %354, %355 {sv.namehint = "ptw_already_back_hit1_2"} : i9
    %357 = comb.extract %ptw_already_back_qual1_2_entry_tag from 0 {sv.namehint = "_ptw_already_back_hit2_T_4"} : (i24) -> i6
    %358 = comb.extract %req_out_2_vaddr from 15 {sv.namehint = "_ptw_already_back_hit2_T_5"} : (i39) -> i6
    %359 = comb.icmp bin eq %357, %358 {sv.namehint = "ptw_already_back_hit2_2"} : i6
    %360 = comb.extract %req_out_2_vaddr from 12 {sv.namehint = "_ptw_already_back_addr_low_hit_T_2"} : (i39) -> i3
    %361 = comb.icmp bin eq %ptw_already_back_qual1_2_entry_level, %c-2_i2 {sv.namehint = "_ptw_already_back_T_21"} : i2
    %362 = comb.and bin %359, %356, %353 {sv.namehint = "_ptw_already_back_T_23"} : i1
    %363 = comb.icmp bin ne %ptw_already_back_qual1_2_entry_level, %c1_i2 : i2
    %364 = comb.or %363, %356 : i1
    %365 = comb.and %364, %353 {sv.namehint = "_ptw_already_back_T_26"} : i1
    %366 = comb.mux bin %361, %362, %365 {sv.namehint = "_ptw_already_back_T_27"} : i1
    %367 = hw.array_create %ptw_already_back_qual1_2_valididx_7, %ptw_already_back_qual1_2_valididx_6, %ptw_already_back_qual1_2_valididx_5, %ptw_already_back_qual1_2_valididx_4, %ptw_already_back_qual1_2_valididx_3, %ptw_already_back_qual1_2_valididx_2, %ptw_already_back_qual1_2_valididx_1, %ptw_already_back_qual1_2_valididx_0 : i1
    %368 = hw.array_get %367[%360] : !hw.array<8xi1>, i3
    %369 = comb.and bin %ptw_already_back_REG_2, %350, %366, %368 {sv.namehint = "ptw_already_back_2"} : i1
    %370 = comb.or bin %349, %369 {sv.namehint = "_io_tlbreplay_2_T_1"} : i1
    %371 = comb.xor bin %370, %true {sv.namehint = "_io_ptw_req_2_valid_T_2"} : i1
    %REG_2 = seq.firreg %io_requestor_2_req_valid clock %clock : i1
    %372 = comb.xor %REG_2, %true : i1
    %373 = comb.and %372, %req_out_v_2, %150, %371 : i1
    %374 = comb.xor bin %req_out_v_3, %true {sv.namehint = "_io_requestor_3_req_ready_T"} : i1
    %375 = comb.or bin %374, %452 {sv.namehint = "_io_requestor_3_req_ready_T_2"} : i1
    %376 = comb.extract %req_out_3_vaddr from 12 {sv.namehint = "miss_req_vpn"} : (i39) -> i27
    %377 = comb.extract %req_out_3_vaddr from 30 {sv.namehint = "_hit_hit0_T_1"} : (i39) -> i9
    %378 = comb.icmp bin eq %29, %377 {sv.namehint = "hit_hit0"} : i9
    %379 = comb.extract %req_out_3_vaddr from 21 {sv.namehint = "_hit_hit1_T_1"} : (i39) -> i9
    %380 = comb.icmp bin eq %32, %379 {sv.namehint = "hit_hit1"} : i9
    %381 = comb.extract %req_out_3_vaddr from 15 {sv.namehint = "_hit_hit2_T_1"} : (i39) -> i6
    %382 = comb.icmp bin eq %35, %381 {sv.namehint = "hit_hit2"} : i6
    %383 = comb.extract %req_out_3_vaddr from 12 {sv.namehint = "_hit_addr_low_hit_T"} : (i39) -> i3
    %384 = comb.and bin %382, %380, %378 {sv.namehint = "_hit_T_2"} : i1
    %385 = comb.xor %41, %true : i1
    %386 = comb.or %385, %380 : i1
    %387 = comb.and %386, %378 {sv.namehint = "_hit_T_5"} : i1
    %388 = comb.mux bin %39, %384, %387 {sv.namehint = "_hit_T_6"} : i1
    %389 = hw.array_get %46[%383] : !hw.array<8xi1>, i3
    %390 = comb.xor bin %io_flushPipe_3, %true {sv.namehint = "_new_coming_T_3"} : i1
    %391 = comb.and bin %8, %390 {sv.namehint = "_new_coming_T_4"} : i1
    %new_coming = seq.firreg %391 clock %clock reset async %reset, %false : i1
    %392 = comb.and bin %new_coming, %191 {sv.namehint = "miss_wire"} : i1
    %miss_v_valid = seq.firreg %396 clock %clock reset async %reset, %false : i1
    %393 = comb.or %392, %miss_v_valid : i1
    %394 = comb.or bin %io_flushPipe_3, %452 : i1
    %395 = comb.xor %394, %true : i1
    %396 = comb.and %395, %393 : i1
    %397 = comb.or bin %miss_v_valid, %392 {sv.namehint = "miss_v"} : i1
    %398 = comb.xor bin %mmu_flush_pipe_delay.io_out, %true {sv.namehint = "_miss_req_v_T_1"} : i1
    %399 = comb.and bin %397, %flush_mmu_delay.io_out, %398 {sv.namehint = "_miss_req_v_T_2"} : i1
    %400 = comb.or bin %392, %399 {sv.namehint = "_miss_req_v_T_3"} : i1
    %401 = comb.and bin %io_ptw_req_3_ready, %406 {sv.namehint = "_T_117"} : i1
    %miss_req_v_valid = seq.firreg %405 clock %clock reset async %reset, %false : i1
    %402 = comb.or %400, %miss_req_v_valid : i1
    %403 = comb.or bin %io_flushPipe_3, %401, %452 : i1
    %404 = comb.xor %403, %true : i1
    %405 = comb.and %404, %402 : i1
    %406 = comb.or bin %miss_req_v_valid, %400 {sv.namehint = ".io_ptw_req_3_valid.output"} : i1
    %407 = comb.and bin %397, %4 {sv.namehint = "_io_requestor_3_resp_valid_T"} : i1
    %408 = comb.xor bin %407, %true {sv.namehint = "_io_requestor_3_resp_valid_T_1"} : i1
    %409 = comb.and bin %req_out_v_3, %408 {sv.namehint = "_io_requestor_3_resp_valid_T_2"} : i1
    %410 = comb.and %io_ptw_resp_valid, %28, %388, %389, %req_out_v_3, %4 {sv.namehint = "_T_20"} : i1
    %411 = comb.xor %410, %true : i1
    %412 = comb.and %411, %191 : i1
    %413 = comb.extract %req_out_3_vaddr from 12 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_3"} : (i39) -> i18
    %414 = comb.concat %49, %413 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_4"} : i6, i18
    %415 = comb.extract %req_out_3_vaddr from 12 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_6"} : (i39) -> i9
    %416 = comb.concat %52, %415 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_7"} : i15, i9
    %417 = comb.extract %req_out_3_vaddr from 12 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_9"} : (i39) -> i3
    %418 = hw.array_get %55[%417] : !hw.array<8xi3>, i3
    %419 = comb.concat %io_ptw_resp_bits_entry_ppn, %418 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_10"} : i21, i3
    %420 = hw.array_create %c0_i24, %419, %416, %414 : i24
    %421 = hw.array_get %420[%io_ptw_resp_bits_entry_level] {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_16"} : !hw.array<4xi24>, i2
    %422 = comb.concat %421, %199 {sv.namehint = "_io_requestor_3_resp_bits_paddr_0_T_18"} : i24, i12
    %423 = comb.mux bin %410, %422, %201 : i36
    %424 = comb.xor bin %io_ptw_resp_bits_entry_perm_a, %true {sv.namehint = "_instrUpdate_T_12"} : i1
    %425 = comb.icmp bin eq %241, %c-2_i2 {sv.namehint = "_instrUpdate_T_14"} : i2
    %426 = comb.and bin %424, %425 {sv.namehint = "instrUpdate_4"} : i1
    %427 = comb.xor bin %io_ptw_resp_bits_entry_perm_u, %true {sv.namehint = "_modeCheck_T_37"} : i1
    %428 = comb.and bin %203, %427 {sv.namehint = "_modeCheck_T_38"} : i1
    %429 = comb.and bin %206, %io_ptw_resp_bits_entry_perm_u {sv.namehint = "_modeCheck_T_43"} : i1
    %430 = comb.or bin %428, %429 {sv.namehint = "_modeCheck_T_44"} : i1
    %431 = comb.xor bin %430, %true {sv.namehint = "modeCheck_4"} : i1
    %432 = comb.and bin %431, %io_ptw_resp_bits_entry_perm_x {sv.namehint = "_instrPermFail_T_4"} : i1
    %433 = comb.xor bin %432, %true {sv.namehint = "instrPermFail_4"} : i1
    %434 = comb.or bin %433, %io_ptw_resp_bits_pf {sv.namehint = "_instrPf_T_12"} : i1
    %435 = comb.icmp bin eq %241, %c-2_i2 {sv.namehint = "_instrPf_T_14"} : i2
    %436 = comb.and bin %434, %435 {sv.namehint = "instrPf_4"} : i1
    %437 = comb.xor bin %io_ptw_resp_bits_af, %true {sv.namehint = "_io_requestor_3_resp_bits_excp_0_pf_instr_T_6"} : i1
    %438 = comb.or bin %436, %426 {sv.namehint = "_io_requestor_3_resp_bits_excp_0_pf_instr_T_4"} : i1
    %439 = comb.and bin %438, %4, %437 {sv.namehint = "_io_requestor_3_resp_bits_excp_0_pf_instr_T_7"} : i1
    %440 = comb.mux bin %410, %439, %256 : i1
    %441 = comb.icmp bin eq %241, %c-2_i2 {sv.namehint = "_io_requestor_3_resp_bits_excp_0_af_instr_T_5"} : i2
    %442 = comb.and bin %io_ptw_resp_bits_af, %441, %4 {sv.namehint = "_io_requestor_3_resp_bits_excp_0_af_instr_T_7"} : i1
    %443 = comb.mux bin %410, %442, %258 : i1
    %444 = comb.xor bin %452, %true {sv.namehint = "_T_52"} : i1
    %445 = comb.or bin %397, %406 {sv.namehint = "_T_26"} : i1
    %446 = comb.xor bin %445, %true {sv.namehint = "_T_27"} : i1
    %447 = comb.or bin %req_out_v_3, %446 {sv.namehint = "_T_28"} : i1
    %REG_4 = seq.firreg %447 clock %clock reset async %reset, %true : i1
    %448 = comb.xor bin %reset, %true {sv.namehint = "_T_30"} : i1
    %449 = comb.xor %REG_4, %true : i1
    %450 = comb.and bin %448, %449 : i1
    %451 = comb.and bin %req_out_v_3, %io_flushPipe_3, %4 {sv.namehint = "_T_33"} : i1
    %452 = comb.or %451, %410, %409 : i1
    %453 = comb.or %451, %440 : i1
    %counter = seq.firreg %c0_i32 clock %clock reset async %reset, %c0_i32 : i32
    %454 = comb.xor bin %reset, %true {sv.namehint = "_T_38"} : i1
    %455 = comb.icmp bin ugt %counter, %c10000_i32 : i32
    %456 = comb.and bin %454, %455 : i1
    %counter_1 = seq.firreg %c0_i32 clock %clock reset async %reset, %c0_i32 : i32
    %457 = comb.xor bin %reset, %true {sv.namehint = "_T_44"} : i1
    %458 = comb.icmp bin ugt %counter_1, %c10000_i32 : i32
    %459 = comb.and bin %457, %458 : i1
    %counter_2 = seq.firreg %c0_i32 clock %clock reset async %reset, %c0_i32 : i32
    %460 = comb.xor bin %reset, %true {sv.namehint = "_T_50"} : i1
    %461 = comb.icmp bin ugt %counter_2, %c10000_i32 : i32
    %462 = comb.and bin %460, %461 : i1
    %463 = comb.and bin %req_out_v_3, %444 {sv.namehint = "_T_53"} : i1
    %counter_3 = seq.firreg %465 clock %clock reset async %reset, %c0_i32 : i32
    %464 = comb.add %counter_3, %c1_i32 {sv.namehint = "_counter_T_7"} : i32
    %465 = comb.mux bin %463, %464, %c0_i32 : i32
    %466 = comb.xor bin %reset, %true {sv.namehint = "_T_56"} : i1
    %467 = comb.icmp bin ugt %counter_3, %c10000_i32 : i32
    %468 = comb.and bin %466, %467 : i1
    sv.ifdef  "SYNTHESIS" {
    } else {
      sv.always posedge %clock {
        sv.if %450 {
          %ASSERT_VERBOSE_COND_ = sv.macro.ref< "ASSERT_VERBOSE_COND_"> : i1
          sv.if %ASSERT_VERBOSE_COND_ {
            sv.error "Assertion failed: when not req_out_v, should not set miss_v/miss_req_v\0A    at TLB.scala:237 assert(RegNext(req_out_v(idx) || !(miss_v || miss_req_v), true.B), \22when not req_out_v, should not set miss_v/miss_req_v\22)\0A"
          }
          %STOP_COND_ = sv.macro.ref< "STOP_COND_"> : i1
          sv.if %STOP_COND_ {
            sv.fatal 1
          }
        }
        sv.if %456 {
          %ASSERT_VERBOSE_COND_ = sv.macro.ref< "ASSERT_VERBOSE_COND_"> : i1
          sv.if %ASSERT_VERBOSE_COND_ {
            sv.error "Assertion failed: {q.name} port{i} long time no resp valid.\0A    at Misc.scala:99 assert(counter <= threshold.U, message)\0A"
          }
          %STOP_COND_ = sv.macro.ref< "STOP_COND_"> : i1
          sv.if %STOP_COND_ {
            sv.fatal 1
          }
        }
        sv.if %459 {
          %ASSERT_VERBOSE_COND_ = sv.macro.ref< "ASSERT_VERBOSE_COND_"> : i1
          sv.if %ASSERT_VERBOSE_COND_ {
            sv.error "Assertion failed: {q.name} port{i} long time no resp valid.\0A    at Misc.scala:99 assert(counter <= threshold.U, message)\0A"
          }
          %STOP_COND_ = sv.macro.ref< "STOP_COND_"> : i1
          sv.if %STOP_COND_ {
            sv.fatal 1
          }
        }
        sv.if %462 {
          %ASSERT_VERBOSE_COND_ = sv.macro.ref< "ASSERT_VERBOSE_COND_"> : i1
          sv.if %ASSERT_VERBOSE_COND_ {
            sv.error "Assertion failed: {q.name} port{i} long time no resp valid.\0A    at Misc.scala:99 assert(counter <= threshold.U, message)\0A"
          }
          %STOP_COND_ = sv.macro.ref< "STOP_COND_"> : i1
          sv.if %STOP_COND_ {
            sv.fatal 1
          }
        }
        sv.if %468 {
          %ASSERT_VERBOSE_COND_ = sv.macro.ref< "ASSERT_VERBOSE_COND_"> : i1
          sv.if %ASSERT_VERBOSE_COND_ {
            sv.error "Assertion failed: {q.name} port{i} long time no resp valid.\0A    at Misc.scala:99 assert(counter <= threshold.U, message)\0A"
          }
          %STOP_COND_ = sv.macro.ref< "STOP_COND_"> : i1
          sv.if %STOP_COND_ {
            sv.fatal 1
          }
        }
      }
    }
    hw.output %78, %68, %214, %215, %119, %109, %226, %227, %160, %150, %238, %239, %423, %412, %453, %443, %296, %259, %334, %297, %373, %335, %406, %376 : i36, i1, i1, i1, i36, i1, i1, i1, i36, i1, i1, i1, i36, i1, i1, i1, i1, i27, i1, i27, i1, i27, i1, i27
  }
}
