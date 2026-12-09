module {
  hw.generator.schema @FIRRTLMem, "FIRRTL_Memory", ["depth", "numReadPorts", "numWritePorts", "numReadWritePorts", "readLatency", "writeLatency", "width", "maskGran", "readUnderWrite", "writeUnderWrite", "writeClockIDs", "initFilename", "initIsBinary", "initIsInline"]
  hw.module.generated @mem_combMem, @FIRRTLMem(%R0_addr: i3, %R0_en: i1, %R0_clk: i1, %W0_addr: i3, %W0_en: i1, %W0_clk: i1, %W0_data: i17) -> (R0_data: i17) attributes {depth = 8 : i64, initFilename = "", initIsBinary = false, initIsInline = false, maskGran = 17 : ui32, numReadPorts = 1 : ui32, numReadWritePorts = 0 : ui32, numWritePorts = 1 : ui32, readLatency = 1 : ui32, readUnderWrite = 0 : i32, width = 17 : ui32, writeClockIDs = [0 : i32], writeLatency = 1 : ui32, writeUnderWrite = 1 : i32}
  hw.module.generated @mem_combMem_0, @FIRRTLMem(%R0_addr: i5, %R0_en: i1, %R0_clk: i1, %W0_addr: i5, %W0_en: i1, %W0_clk: i1, %W0_data: i17) -> (R0_data: i17) attributes {depth = 20 : i64, initFilename = "", initIsBinary = false, initIsInline = false, maskGran = 17 : ui32, numReadPorts = 1 : ui32, numReadWritePorts = 0 : ui32, numWritePorts = 1 : ui32, readLatency = 1 : ui32, readUnderWrite = 0 : i32, width = 17 : ui32, writeClockIDs = [0 : i32], writeLatency = 1 : ui32, writeUnderWrite = 1 : i32}
  hw.module private @MultiDimTime(%clock: i1, %reset: i1, %io_in: i1) -> (io_out_0: i2, io_out_1: i2, io_index_1: i18) {
    %c0_i15 = hw.constant 0 : i15
    %false = hw.constant false
    %c20_i16 = hw.constant 20 : i16
    %c1_i16 = hw.constant 1 : i16
    %true = hw.constant true
    %c0_i16 = hw.constant 0 : i16
    %c0_i2 = hw.constant 0 : i2
    %regs_0 = seq.firreg %12 clock %clock reset sync %reset, %c0_i16 : i16
    %regs_1 = seq.firreg %11 clock %clock reset sync %reset, %c0_i16 : i16
    %0 = comb.concat %c0_i15, %io_in : i15, i1
    %1 = comb.add %regs_0, %0 {sv.namehint = "_back_T_1"} : i16
    %2 = comb.icmp bin eq %1, %c1_i16 {sv.namehint = "back_0"} : i16
    %3 = comb.concat %c0_i15, %io_in : i15, i1
    %4 = comb.add %regs_1, %3 {sv.namehint = "_back_T_3"} : i16
    %5 = comb.icmp bin eq %4, %c20_i16 {sv.namehint = "back_1"} : i16
    %6 = comb.concat %c0_i2, %regs_1 : i2, i16
    %7 = comb.xor bin %2, %true {sv.namehint = "_io_out_1_T"} : i1
    %8 = comb.xor bin %5, %true {sv.namehint = "_io_out_1_T_2"} : i1
    %9 = comb.concat %7, %8 {sv.namehint = "_io_out_1_T_3"} : i1, i1
    %10 = comb.mux bin %5, %c0_i16, %4 : i16
    %11 = comb.mux bin %2, %10, %regs_1 : i16
    %12 = comb.mux bin %2, %c0_i16, %1 : i16
    %13 = comb.concat %false, %io_in : i1, i1
    %14 = comb.mux bin %2, %c0_i2, %13 : i2
    hw.output %14, %9, %6 : i2, i2, i18
  }
  hw.module private @ComputeCell_Latency(%clock: i1, %reset: i1, %io_data_2_in: i16, %io_data_1_in: i16, %io_data_0_in: i16) -> (io_data_0_out: i16) {
    %c0_i16 = hw.constant 0 : i16
    %delay_a_0 = seq.firreg %io_data_1_in clock %clock reset sync %reset, %c0_i16 : i16
    %delay_b_0 = seq.firreg %io_data_2_in clock %clock reset sync %reset, %c0_i16 : i16
    %delay_c_0 = seq.firreg %io_data_0_in clock %clock reset sync %reset, %c0_i16 : i16
    %0 = comb.mul %delay_a_0, %delay_b_0 : i16
    %1 = comb.add %delay_c_0, %0 {sv.namehint = "vec_c_out_0"} : i16
    hw.output %1 : i16
  }
  hw.module private @Queue(%clock: i1, %reset: i1, %io_enq_valid: i1, %io_enq_bits: i16, %io_deq_ready: i1) -> (io_deq_valid: i1, io_deq_bits: i16) {
    %true = hw.constant true
    %false = hw.constant false
    %ram = seq.firreg %5 clock %clock : i16
    %maybe_full = seq.firreg %3 clock %clock reset sync %reset, %false {sv.namehint = ".io_deq_valid.output"} : i1
    %0 = comb.and bin %4, %io_enq_valid {sv.namehint = "do_enq"} : i1
    %1 = comb.and bin %io_deq_ready, %maybe_full {sv.namehint = "do_deq"} : i1
    %2 = comb.icmp bin ne %0, %1 {sv.namehint = "_T"} : i1
    %3 = comb.mux bin %2, %0, %maybe_full : i1
    %4 = comb.xor bin %maybe_full, %true {sv.namehint = "_io_enq_ready_T"} : i1
    %5 = comb.mux bin %0, %io_enq_bits, %ram : i16
    hw.output %maybe_full, %ram : i1, i16
  }
  hw.module private @StationaryOutput(%clock: i1, %reset: i1, %io_port_in_valid: i1, %io_port_in_bits: i16, %io_from_cell_valid: i1, %io_from_cell_bits: i16, %io_sig_stat2trans: i1) -> (io_port_out_valid: i1, io_port_out_bits: i16, io_to_cell_bits: i16) {
    %true = hw.constant true
    %false = hw.constant false
    %c0_i16 = hw.constant 0 : i16
    %Queue.io_deq_valid, %Queue.io_deq_bits = hw.instance "Queue" @Queue(clock: %clock: i1, reset: %reset: i1, io_enq_valid: %0: i1, io_enq_bits: %io_from_cell_bits: i16, io_deq_ready: %1: i1) -> (io_deq_valid: i1, io_deq_bits: i16)
    %move_valid = seq.firreg %2 clock %clock reset sync %reset, %false : i1
    %move_bits = seq.firreg %3 clock %clock reset sync %reset, %c0_i16 : i16
    %reg_stat2trans = seq.firreg %io_sig_stat2trans clock %clock reset sync %reset, %false : i1
    %0 = comb.and bin %reg_stat2trans, %io_from_cell_valid {sv.namehint = "_T"} : i1
    %1 = comb.xor bin %io_port_in_valid, %true {sv.namehint = "_T_2"} : i1
    %2 = comb.mux bin %io_port_in_valid, %io_port_in_valid, %Queue.io_deq_valid : i1
    %3 = comb.mux bin %io_port_in_valid, %io_port_in_bits, %Queue.io_deq_bits : i16
    %4 = comb.mux bin %reg_stat2trans, %c0_i16, %io_from_cell_bits {sv.namehint = "_io_to_cell_bits_T"} : i16
    hw.output %move_valid, %move_bits, %4 : i1, i16, i16
  }
  hw.module private @SystolicInput(%clock: i1, %reset: i1, %io_port_in_bits: i16) -> (io_port_out_bits: i16, io_to_cell_bits: i16) {
    %c0_i16 = hw.constant 0 : i16
    %reg_0_bits = seq.firreg %io_port_in_bits clock %clock reset sync %reset, %c0_i16 : i16
    %to_cell_delay1_bits = seq.firreg %reg_0_bits clock %clock reset sync %reset, %c0_i16 : i16
    %to_cell_delay2_bits = seq.firreg %to_cell_delay1_bits clock %clock reset sync %reset, %c0_i16 : i16
    hw.output %reg_0_bits, %to_cell_delay2_bits : i16, i16
  }
  hw.module private @PE(%clock: i1, %reset: i1, %io_data_2_in_bits: i16, %io_data_1_in_bits: i16, %io_data_0_in_valid: i1, %io_data_0_in_bits: i16, %io_sig_stat2trans: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16) {
    %true = hw.constant true
    %ComputeCell_Latency.io_data_0_out = hw.instance "ComputeCell_Latency" @ComputeCell_Latency(clock: %clock: i1, reset: %reset: i1, io_data_2_in: %SystolicInput_1.io_to_cell_bits: i16, io_data_1_in: %SystolicInput.io_to_cell_bits: i16, io_data_0_in: %StationaryOutput.io_to_cell_bits: i16) -> (io_data_0_out: i16)
    %StationaryOutput.io_port_out_valid, %StationaryOutput.io_port_out_bits, %StationaryOutput.io_to_cell_bits = hw.instance "StationaryOutput" @StationaryOutput(clock: %clock: i1, reset: %reset: i1, io_port_in_valid: %io_data_0_in_valid: i1, io_port_in_bits: %io_data_0_in_bits: i16, io_from_cell_valid: %true: i1, io_from_cell_bits: %ComputeCell_Latency.io_data_0_out: i16, io_sig_stat2trans: %io_sig_stat2trans: i1) -> (io_port_out_valid: i1, io_port_out_bits: i16, io_to_cell_bits: i16)
    %SystolicInput.io_port_out_bits, %SystolicInput.io_to_cell_bits = hw.instance "SystolicInput" @SystolicInput(clock: %clock: i1, reset: %reset: i1, io_port_in_bits: %io_data_1_in_bits: i16) -> (io_port_out_bits: i16, io_to_cell_bits: i16)
    %SystolicInput_1.io_port_out_bits, %SystolicInput_1.io_to_cell_bits = hw.instance "SystolicInput_1" @SystolicInput(clock: %clock: i1, reset: %reset: i1, io_port_in_bits: %io_data_2_in_bits: i16) -> (io_port_out_bits: i16, io_to_cell_bits: i16)
    hw.output %SystolicInput_1.io_port_out_bits, %SystolicInput.io_port_out_bits, %StationaryOutput.io_port_out_valid, %StationaryOutput.io_port_out_bits : i16, i16, i1, i16
  }
  hw.module private @PENetwork(%io_to_pes_0_out_valid: i1, %io_to_pes_0_out_bits: i16, %io_to_pes_1_out_valid: i1, %io_to_pes_1_out_bits: i16, %io_to_pes_2_out_valid: i1, %io_to_pes_2_out_bits: i16, %io_to_pes_3_out_valid: i1, %io_to_pes_3_out_bits: i16, %io_to_pes_4_out_valid: i1, %io_to_pes_4_out_bits: i16, %io_to_pes_5_out_valid: i1, %io_to_pes_5_out_bits: i16, %io_to_pes_6_out_valid: i1, %io_to_pes_6_out_bits: i16, %io_to_pes_7_out_valid: i1, %io_to_pes_7_out_bits: i16) -> (io_to_pes_1_in_valid: i1, io_to_pes_1_in_bits: i16, io_to_pes_2_in_valid: i1, io_to_pes_2_in_bits: i16, io_to_pes_3_in_valid: i1, io_to_pes_3_in_bits: i16, io_to_pes_4_in_valid: i1, io_to_pes_4_in_bits: i16, io_to_pes_5_in_valid: i1, io_to_pes_5_in_bits: i16, io_to_pes_6_in_valid: i1, io_to_pes_6_in_bits: i16, io_to_pes_7_in_valid: i1, io_to_pes_7_in_bits: i16, io_to_mem_valid: i1, io_to_mem_bits: i16) {
    hw.output %io_to_pes_0_out_valid, %io_to_pes_0_out_bits, %io_to_pes_1_out_valid, %io_to_pes_1_out_bits, %io_to_pes_2_out_valid, %io_to_pes_2_out_bits, %io_to_pes_3_out_valid, %io_to_pes_3_out_bits, %io_to_pes_4_out_valid, %io_to_pes_4_out_bits, %io_to_pes_5_out_valid, %io_to_pes_5_out_bits, %io_to_pes_6_out_valid, %io_to_pes_6_out_bits, %io_to_pes_7_out_valid, %io_to_pes_7_out_bits : i1, i16, i1, i16, i1, i16, i1, i16, i1, i16, i1, i16, i1, i16, i1, i16
  }
  hw.module private @PENetwork_8(%io_to_pes_0_out_bits: i16, %io_to_pes_1_out_bits: i16, %io_to_pes_2_out_bits: i16, %io_to_pes_3_out_bits: i16, %io_to_pes_4_out_bits: i16, %io_to_pes_5_out_bits: i16, %io_to_pes_6_out_bits: i16, %io_to_mem_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16) {
    hw.output %io_to_mem_bits, %io_to_pes_0_out_bits, %io_to_pes_1_out_bits, %io_to_pes_2_out_bits, %io_to_pes_3_out_bits, %io_to_pes_4_out_bits, %io_to_pes_5_out_bits, %io_to_pes_6_out_bits : i16, i16, i16, i16, i16, i16, i16, i16
  }
  hw.module private @Reduction_Dummy(%io_in_a: i16, %io_in_b: i16) -> (io_out: i16) {
    %0 = comb.add %io_in_a, %io_in_b {sv.namehint = "vec_c_0"} : i16
    hw.output %0 : i16
  }
  hw.module private @MultiDimMem(%clock: i1, %reset: i1, %io_rd_addr_valid: i1, %io_rd_addr_bits_0: i2, %io_rd_addr_bits_1: i2, %io_wr_addr_valid: i1, %io_wr_addr_bits_0: i2, %io_wr_addr_bits_1: i2, %io_wr_data_valid: i1, %io_wr_data_bits: i16) -> (io_rd_data_valid: i1, io_rd_data_bits: i16) {
    %false = hw.constant false
    %c1_i16 = hw.constant 1 : i16
    %c1_i2 = hw.constant 1 : i2
    %c0_i2 = hw.constant 0 : i2
    %c0_i16 = hw.constant 0 : i16
    %mem_ext.R0_data = hw.instance "mem_ext" @mem_combMem(R0_addr: %12: i3, R0_en: %rd_addr_reg_valid: i1, R0_clk: %clock: i1, W0_addr: %25: i3, W0_en: %wr_valid_3: i1, W0_clk: %clock: i1, W0_data: %26: i17) -> (R0_data: i17)
    %rd_addr_reg_valid = seq.firreg %io_rd_addr_valid clock %clock reset sync %reset, %false : i1
    %rd_addr_reg_bits_1 = seq.firreg %9 clock %clock reset sync %reset, %c0_i16 : i16
    %rd_addr_reg_bits_0 = seq.firreg %4 clock %clock reset sync %reset, %c0_i16 : i16
    %0 = comb.add %rd_addr_reg_bits_0, %c1_i16 {sv.namehint = "_rd_part_addr_T_1"} : i16
    %1 = comb.icmp bin eq %io_rd_addr_bits_0, %c0_i2 {sv.namehint = "_rd_part_addr_T_2"} : i2
    %2 = comb.mux bin %1, %c0_i16, %rd_addr_reg_bits_0 {sv.namehint = "_rd_part_addr_T_3"} : i16
    %3 = comb.icmp bin eq %io_rd_addr_bits_0, %c1_i2 {sv.namehint = "_rd_part_addr_T_4"} : i2
    %4 = comb.mux bin %3, %0, %2 {sv.namehint = "rd_part_addr_0"} : i16
    %5 = comb.add %rd_addr_reg_bits_1, %c1_i16 {sv.namehint = "_rd_part_addr_T_6"} : i16
    %6 = comb.icmp bin eq %io_rd_addr_bits_1, %c0_i2 {sv.namehint = "_rd_part_addr_T_7"} : i2
    %7 = comb.mux bin %6, %c0_i16, %rd_addr_reg_bits_1 {sv.namehint = "_rd_part_addr_T_8"} : i16
    %8 = comb.icmp bin eq %io_rd_addr_bits_1, %c1_i2 {sv.namehint = "_rd_part_addr_T_9"} : i2
    %9 = comb.mux bin %8, %5, %7 {sv.namehint = "rd_part_addr_1"} : i16
    %10 = comb.extract %rd_addr_reg_bits_0 from 0 : (i16) -> i3
    %11 = comb.extract %rd_addr_reg_bits_1 from 0 : (i16) -> i3
    %12 = comb.add %10, %11 {sv.namehint = "_mem_output_T_1"} : i3
    %mem_req_valid = seq.firreg %rd_addr_reg_valid clock %clock reset sync %reset, %false : i1
    %wr_addr_reg_valid = seq.firreg %io_wr_addr_valid clock %clock reset sync %reset, %false : i1
    %wr_addr_reg_bits_1 = seq.firreg %22 clock %clock reset sync %reset, %c0_i16 : i16
    %wr_addr_reg_bits_0 = seq.firreg %17 clock %clock reset sync %reset, %c0_i16 : i16
    %13 = comb.add %wr_addr_reg_bits_0, %c1_i16 {sv.namehint = "_wr_part_addr_T_1"} : i16
    %14 = comb.icmp bin eq %io_wr_addr_bits_0, %c0_i2 {sv.namehint = "_wr_part_addr_T_2"} : i2
    %15 = comb.mux bin %14, %c0_i16, %wr_addr_reg_bits_0 {sv.namehint = "_wr_part_addr_T_3"} : i16
    %16 = comb.icmp bin eq %io_wr_addr_bits_0, %c1_i2 {sv.namehint = "_wr_part_addr_T_4"} : i2
    %17 = comb.mux bin %16, %13, %15 {sv.namehint = "wr_part_addr_0"} : i16
    %18 = comb.add %wr_addr_reg_bits_1, %c1_i16 {sv.namehint = "_wr_part_addr_T_6"} : i16
    %19 = comb.icmp bin eq %io_wr_addr_bits_1, %c0_i2 {sv.namehint = "_wr_part_addr_T_7"} : i2
    %20 = comb.mux bin %19, %c0_i16, %wr_addr_reg_bits_1 {sv.namehint = "_wr_part_addr_T_8"} : i16
    %21 = comb.icmp bin eq %io_wr_addr_bits_1, %c1_i2 {sv.namehint = "_wr_part_addr_T_9"} : i2
    %22 = comb.mux bin %21, %18, %20 {sv.namehint = "wr_part_addr_1"} : i16
    %23 = comb.add %wr_addr_reg_bits_0, %wr_addr_reg_bits_1 {sv.namehint = "mem_wr_addr"} : i16
    %wr_data_1_valid = seq.firreg %io_wr_data_valid clock %clock reset sync %reset, %false : i1
    %wr_data_1_bits = seq.firreg %io_wr_data_bits clock %clock reset sync %reset, %c0_i16 : i16
    %wr_data_2_valid = seq.firreg %wr_data_1_valid clock %clock reset sync %reset, %false : i1
    %wr_data_2_bits = seq.firreg %wr_data_1_bits clock %clock reset sync %reset, %c0_i16 : i16
    %wr_addr_2 = seq.firreg %23 clock %clock reset sync %reset, %c0_i16 : i16
    %Reduction_Dummy.io_out = hw.instance "Reduction_Dummy" @Reduction_Dummy(io_in_a: %24: i16, io_in_b: %wr_data_2_bits: i16) -> (io_out: i16)
    %24 = comb.extract %mem_ext.R0_data from 0 {sv.namehint = "_io_rd_data_bits_T"} : (i17) -> i16
    %wr_data_final = seq.firreg %wr_data_2_bits clock %clock : i16
    %wr_addr_3 = seq.firreg %wr_addr_2 clock %clock reset sync %reset, %c0_i16 : i16
    %wr_valid_3 = seq.firreg %wr_data_2_valid clock %clock : i1
    %25 = comb.extract %wr_addr_3 from 0 {sv.namehint = "_T_4"} : (i16) -> i3
    %26 = comb.concat %wr_valid_3, %wr_data_final : i1, i16
    %27 = comb.extract %mem_ext.R0_data from 16 {sv.namehint = "_io_rd_data_valid_T"} : (i17) -> i1
    %28 = comb.and bin %mem_req_valid, %27 {sv.namehint = "_io_rd_data_valid_T_1"} : i1
    %io_rd_data_valid_REG = seq.firreg %28 clock %clock : i1
    %29 = comb.mux bin %mem_req_valid, %24, %c0_i16 {sv.namehint = "_io_rd_data_bits_T_1"} : i16
    %io_rd_data_bits_REG = seq.firreg %29 clock %clock : i16
    hw.output %io_rd_data_valid_REG, %io_rd_data_bits_REG : i1, i16
  }
  hw.module private @MultiDimTime_4(%clock: i1, %reset: i1, %io_in: i1) -> (io_out_0: i2, io_out_1: i2) {
    %c0_i15 = hw.constant 0 : i15
    %false = hw.constant false
    %c8_i16 = hw.constant 8 : i16
    %c1_i16 = hw.constant 1 : i16
    %true = hw.constant true
    %c0_i16 = hw.constant 0 : i16
    %c0_i2 = hw.constant 0 : i2
    %regs_0 = seq.firreg %11 clock %clock reset sync %reset, %c0_i16 : i16
    %regs_1 = seq.firreg %10 clock %clock reset sync %reset, %c0_i16 : i16
    %0 = comb.concat %c0_i15, %io_in : i15, i1
    %1 = comb.add %regs_0, %0 {sv.namehint = "_back_T_1"} : i16
    %2 = comb.icmp bin eq %1, %c1_i16 {sv.namehint = "back_0"} : i16
    %3 = comb.concat %c0_i15, %io_in : i15, i1
    %4 = comb.add %regs_1, %3 {sv.namehint = "_back_T_3"} : i16
    %5 = comb.icmp bin eq %4, %c8_i16 {sv.namehint = "back_1"} : i16
    %6 = comb.xor bin %2, %true {sv.namehint = "_io_out_1_T"} : i1
    %7 = comb.xor bin %5, %true {sv.namehint = "_io_out_1_T_2"} : i1
    %8 = comb.concat %6, %7 {sv.namehint = "_io_out_1_T_3"} : i1, i1
    %9 = comb.mux bin %5, %c0_i16, %4 : i16
    %10 = comb.mux bin %2, %9, %regs_1 : i16
    %11 = comb.mux bin %2, %c0_i16, %1 : i16
    %12 = comb.concat %false, %io_in : i1, i1
    %13 = comb.mux bin %2, %c0_i2, %12 : i2
    hw.output %13, %8 : i2, i2
  }
  hw.module private @MemController(%clock: i1, %reset: i1, %io_rd_valid: i1, %io_wr_valid: i1, %io_wr_data_valid: i1, %io_wr_data_bits: i16) -> (io_rd_data_valid: i1, io_rd_data_bits: i16) {
    %MultiDimMem.io_rd_data_valid, %MultiDimMem.io_rd_data_bits = hw.instance "MultiDimMem" @MultiDimMem(clock: %clock: i1, reset: %reset: i1, io_rd_addr_valid: %io_rd_valid: i1, io_rd_addr_bits_0: %MultiDimTime_1.io_out_0: i2, io_rd_addr_bits_1: %MultiDimTime_1.io_out_1: i2, io_wr_addr_valid: %io_wr_valid: i1, io_wr_addr_bits_0: %MultiDimTime.io_out_0: i2, io_wr_addr_bits_1: %MultiDimTime.io_out_1: i2, io_wr_data_valid: %io_wr_data_valid: i1, io_wr_data_bits: %io_wr_data_bits: i16) -> (io_rd_data_valid: i1, io_rd_data_bits: i16)
    %MultiDimTime.io_out_0, %MultiDimTime.io_out_1 = hw.instance "MultiDimTime" @MultiDimTime_4(clock: %clock: i1, reset: %reset: i1, io_in: %io_wr_valid: i1) -> (io_out_0: i2, io_out_1: i2)
    %MultiDimTime_1.io_out_0, %MultiDimTime_1.io_out_1 = hw.instance "MultiDimTime_1" @MultiDimTime_4(clock: %clock: i1, reset: %reset: i1, io_in: %io_rd_valid: i1) -> (io_out_0: i2, io_out_1: i2)
    hw.output %MultiDimMem.io_rd_data_valid, %MultiDimMem.io_rd_data_bits : i1, i16
  }
  hw.module private @MultiDimMem_8(%clock: i1, %reset: i1, %io_rd_addr_valid: i1, %io_rd_addr_bits_0: i2, %io_rd_addr_bits_1: i2, %io_wr_addr_valid: i1, %io_wr_addr_bits_0: i2, %io_wr_addr_bits_1: i2, %io_wr_data_valid: i1, %io_wr_data_bits: i16) -> (io_rd_data_bits: i16) {
    %false = hw.constant false
    %c1_i16 = hw.constant 1 : i16
    %c1_i2 = hw.constant 1 : i2
    %c0_i2 = hw.constant 0 : i2
    %c0_i16 = hw.constant 0 : i16
    %mem_ext.R0_data = hw.instance "mem_ext" @mem_combMem_0(R0_addr: %12: i5, R0_en: %rd_addr_reg_valid: i1, R0_clk: %clock: i1, W0_addr: %25: i5, W0_en: %wr_valid_3: i1, W0_clk: %clock: i1, W0_data: %26: i17) -> (R0_data: i17)
    %rd_addr_reg_valid = seq.firreg %io_rd_addr_valid clock %clock reset sync %reset, %false : i1
    %rd_addr_reg_bits_1 = seq.firreg %9 clock %clock reset sync %reset, %c0_i16 : i16
    %rd_addr_reg_bits_0 = seq.firreg %4 clock %clock reset sync %reset, %c0_i16 : i16
    %0 = comb.add %rd_addr_reg_bits_0, %c1_i16 {sv.namehint = "_rd_part_addr_T_1"} : i16
    %1 = comb.icmp bin eq %io_rd_addr_bits_0, %c0_i2 {sv.namehint = "_rd_part_addr_T_2"} : i2
    %2 = comb.mux bin %1, %c0_i16, %rd_addr_reg_bits_0 {sv.namehint = "_rd_part_addr_T_3"} : i16
    %3 = comb.icmp bin eq %io_rd_addr_bits_0, %c1_i2 {sv.namehint = "_rd_part_addr_T_4"} : i2
    %4 = comb.mux bin %3, %0, %2 {sv.namehint = "rd_part_addr_0"} : i16
    %5 = comb.add %rd_addr_reg_bits_1, %c1_i16 {sv.namehint = "_rd_part_addr_T_6"} : i16
    %6 = comb.icmp bin eq %io_rd_addr_bits_1, %c0_i2 {sv.namehint = "_rd_part_addr_T_7"} : i2
    %7 = comb.mux bin %6, %c0_i16, %rd_addr_reg_bits_1 {sv.namehint = "_rd_part_addr_T_8"} : i16
    %8 = comb.icmp bin eq %io_rd_addr_bits_1, %c1_i2 {sv.namehint = "_rd_part_addr_T_9"} : i2
    %9 = comb.mux bin %8, %5, %7 {sv.namehint = "rd_part_addr_1"} : i16
    %10 = comb.extract %rd_addr_reg_bits_0 from 0 : (i16) -> i5
    %11 = comb.extract %rd_addr_reg_bits_1 from 0 : (i16) -> i5
    %12 = comb.add %10, %11 {sv.namehint = "_mem_output_T_1"} : i5
    %mem_req_valid = seq.firreg %rd_addr_reg_valid clock %clock reset sync %reset, %false : i1
    %wr_addr_reg_valid = seq.firreg %io_wr_addr_valid clock %clock reset sync %reset, %false : i1
    %wr_addr_reg_bits_1 = seq.firreg %22 clock %clock reset sync %reset, %c0_i16 : i16
    %wr_addr_reg_bits_0 = seq.firreg %17 clock %clock reset sync %reset, %c0_i16 : i16
    %13 = comb.add %wr_addr_reg_bits_0, %c1_i16 {sv.namehint = "_wr_part_addr_T_1"} : i16
    %14 = comb.icmp bin eq %io_wr_addr_bits_0, %c0_i2 {sv.namehint = "_wr_part_addr_T_2"} : i2
    %15 = comb.mux bin %14, %c0_i16, %wr_addr_reg_bits_0 {sv.namehint = "_wr_part_addr_T_3"} : i16
    %16 = comb.icmp bin eq %io_wr_addr_bits_0, %c1_i2 {sv.namehint = "_wr_part_addr_T_4"} : i2
    %17 = comb.mux bin %16, %13, %15 {sv.namehint = "wr_part_addr_0"} : i16
    %18 = comb.add %wr_addr_reg_bits_1, %c1_i16 {sv.namehint = "_wr_part_addr_T_6"} : i16
    %19 = comb.icmp bin eq %io_wr_addr_bits_1, %c0_i2 {sv.namehint = "_wr_part_addr_T_7"} : i2
    %20 = comb.mux bin %19, %c0_i16, %wr_addr_reg_bits_1 {sv.namehint = "_wr_part_addr_T_8"} : i16
    %21 = comb.icmp bin eq %io_wr_addr_bits_1, %c1_i2 {sv.namehint = "_wr_part_addr_T_9"} : i2
    %22 = comb.mux bin %21, %18, %20 {sv.namehint = "wr_part_addr_1"} : i16
    %23 = comb.add %wr_addr_reg_bits_0, %wr_addr_reg_bits_1 {sv.namehint = "mem_wr_addr"} : i16
    %wr_data_1_valid = seq.firreg %io_wr_data_valid clock %clock reset sync %reset, %false : i1
    %wr_data_1_bits = seq.firreg %io_wr_data_bits clock %clock reset sync %reset, %c0_i16 : i16
    %wr_data_2_valid = seq.firreg %wr_data_1_valid clock %clock reset sync %reset, %false : i1
    %wr_data_2_bits = seq.firreg %wr_data_1_bits clock %clock reset sync %reset, %c0_i16 : i16
    %wr_addr_2 = seq.firreg %23 clock %clock reset sync %reset, %c0_i16 : i16
    %Reduction_Dummy.io_out = hw.instance "Reduction_Dummy" @Reduction_Dummy(io_in_a: %24: i16, io_in_b: %wr_data_2_bits: i16) -> (io_out: i16)
    %24 = comb.extract %mem_ext.R0_data from 0 {sv.namehint = "_io_rd_data_bits_T"} : (i17) -> i16
    %wr_data_final = seq.firreg %wr_data_2_bits clock %clock : i16
    %wr_addr_3 = seq.firreg %wr_addr_2 clock %clock reset sync %reset, %c0_i16 : i16
    %wr_valid_3 = seq.firreg %wr_data_2_valid clock %clock : i1
    %25 = comb.extract %wr_addr_3 from 0 {sv.namehint = "_T_4"} : (i16) -> i5
    %26 = comb.concat %wr_valid_3, %wr_data_final : i1, i16
    %27 = comb.mux bin %mem_req_valid, %24, %c0_i16 {sv.namehint = "_io_rd_data_bits_T_1"} : i16
    %io_rd_data_bits_REG = seq.firreg %27 clock %clock : i16
    hw.output %io_rd_data_bits_REG : i16
  }
  hw.module private @MemController_8(%clock: i1, %reset: i1, %io_rd_valid: i1, %io_wr_valid: i1, %io_wr_data_valid: i1, %io_wr_data_bits: i16) -> (io_rd_data_bits: i16) {
    %MultiDimMem.io_rd_data_bits = hw.instance "MultiDimMem" @MultiDimMem_8(clock: %clock: i1, reset: %reset: i1, io_rd_addr_valid: %io_rd_valid: i1, io_rd_addr_bits_0: %MultiDimTime_1.io_out_0: i2, io_rd_addr_bits_1: %MultiDimTime_1.io_out_1: i2, io_wr_addr_valid: %io_wr_valid: i1, io_wr_addr_bits_0: %MultiDimTime.io_out_0: i2, io_wr_addr_bits_1: %MultiDimTime.io_out_1: i2, io_wr_data_valid: %io_wr_data_valid: i1, io_wr_data_bits: %io_wr_data_bits: i16) -> (io_rd_data_bits: i16)
    %MultiDimTime.io_out_0, %MultiDimTime.io_out_1, %MultiDimTime.io_index_1 = hw.instance "MultiDimTime" @MultiDimTime(clock: %clock: i1, reset: %reset: i1, io_in: %io_wr_valid: i1) -> (io_out_0: i2, io_out_1: i2, io_index_1: i18)
    %MultiDimTime_1.io_out_0, %MultiDimTime_1.io_out_1, %MultiDimTime_1.io_index_1 = hw.instance "MultiDimTime_1" @MultiDimTime(clock: %clock: i1, reset: %reset: i1, io_in: %io_rd_valid: i1) -> (io_out_0: i2, io_out_1: i2, io_index_1: i18)
    hw.output %MultiDimMem.io_rd_data_bits : i16
  }
  hw.module @PEArray(%clock: i1, %reset: i1, %io_data_2_in_0_valid: i1, %io_data_2_in_0_bits_valid: i1, %io_data_2_in_0_bits_bits: i16, %io_data_2_in_1_valid: i1, %io_data_2_in_1_bits_valid: i1, %io_data_2_in_1_bits_bits: i16, %io_data_2_in_2_valid: i1, %io_data_2_in_2_bits_valid: i1, %io_data_2_in_2_bits_bits: i16, %io_data_2_in_3_valid: i1, %io_data_2_in_3_bits_valid: i1, %io_data_2_in_3_bits_bits: i16, %io_data_2_in_4_valid: i1, %io_data_2_in_4_bits_valid: i1, %io_data_2_in_4_bits_bits: i16, %io_data_2_in_5_valid: i1, %io_data_2_in_5_bits_valid: i1, %io_data_2_in_5_bits_bits: i16, %io_data_2_in_6_valid: i1, %io_data_2_in_6_bits_valid: i1, %io_data_2_in_6_bits_bits: i16, %io_data_2_in_7_valid: i1, %io_data_2_in_7_bits_valid: i1, %io_data_2_in_7_bits_bits: i16, %io_data_1_in_0_valid: i1, %io_data_1_in_0_bits_valid: i1, %io_data_1_in_0_bits_bits: i16, %io_data_1_in_1_valid: i1, %io_data_1_in_1_bits_valid: i1, %io_data_1_in_1_bits_bits: i16, %io_data_1_in_2_valid: i1, %io_data_1_in_2_bits_valid: i1, %io_data_1_in_2_bits_bits: i16, %io_data_1_in_3_valid: i1, %io_data_1_in_3_bits_valid: i1, %io_data_1_in_3_bits_bits: i16, %io_data_1_in_4_valid: i1, %io_data_1_in_4_bits_valid: i1, %io_data_1_in_4_bits_bits: i16, %io_data_1_in_5_valid: i1, %io_data_1_in_5_bits_valid: i1, %io_data_1_in_5_bits_bits: i16, %io_data_1_in_6_valid: i1, %io_data_1_in_6_bits_valid: i1, %io_data_1_in_6_bits_bits: i16, %io_data_1_in_7_valid: i1, %io_data_1_in_7_bits_valid: i1, %io_data_1_in_7_bits_bits: i16, %io_exec_valid: i1, %io_out_valid: i1) -> (io_data_0_out_0_valid: i1, io_data_0_out_0_bits: i16, io_data_0_out_1_valid: i1, io_data_0_out_1_bits: i16, io_data_0_out_2_valid: i1, io_data_0_out_2_bits: i16, io_data_0_out_3_valid: i1, io_data_0_out_3_bits: i16, io_data_0_out_4_valid: i1, io_data_0_out_4_bits: i16, io_data_0_out_5_valid: i1, io_data_0_out_5_bits: i16, io_data_0_out_6_valid: i1, io_data_0_out_6_bits: i16, io_data_0_out_7_valid: i1, io_data_0_out_7_bits: i16) {
    %c15_i18 = hw.constant 15 : i18
    %c14_i18 = hw.constant 14 : i18
    %c13_i18 = hw.constant 13 : i18
    %c12_i18 = hw.constant 12 : i18
    %c11_i18 = hw.constant 11 : i18
    %c10_i18 = hw.constant 10 : i18
    %c9_i18 = hw.constant 9 : i18
    %c8_i18 = hw.constant 8 : i18
    %c7_i18 = hw.constant 7 : i18
    %c6_i18 = hw.constant 6 : i18
    %c5_i18 = hw.constant 5 : i18
    %c4_i18 = hw.constant 4 : i18
    %c3_i18 = hw.constant 3 : i18
    %c2_i18 = hw.constant 2 : i18
    %c1_i18 = hw.constant 1 : i18
    %false = hw.constant false
    %c0_i16 = hw.constant 0 : i16
    %MultiDimTime.io_out_0, %MultiDimTime.io_out_1, %MultiDimTime.io_index_1 = hw.instance "MultiDimTime" @MultiDimTime(clock: %clock: i1, reset: %reset: i1, io_in: %io_exec_valid: i1) -> (io_out_0: i2, io_out_1: i2, io_index_1: i18)
    %PE.io_data_2_out_bits, %PE.io_data_1_out_bits, %PE.io_data_0_out_valid, %PE.io_data_0_out_bits = hw.instance "PE" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_16.io_to_pes_0_in_bits: i16, io_data_1_in_bits: %PENetwork_8.io_to_pes_0_in_bits: i16, io_data_0_in_valid: %false: i1, io_data_0_in_bits: %c0_i16: i16, io_sig_stat2trans: %shiftreg_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_1.io_data_2_out_bits, %PE_1.io_data_1_out_bits, %PE_1.io_data_0_out_valid, %PE_1.io_data_0_out_bits = hw.instance "PE_1" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_17.io_to_pes_0_in_bits: i16, io_data_1_in_bits: %PENetwork_8.io_to_pes_1_in_bits: i16, io_data_0_in_valid: %PENetwork.io_to_pes_1_in_valid: i1, io_data_0_in_bits: %PENetwork.io_to_pes_1_in_bits: i16, io_sig_stat2trans: %shiftreg_1_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_2.io_data_2_out_bits, %PE_2.io_data_1_out_bits, %PE_2.io_data_0_out_valid, %PE_2.io_data_0_out_bits = hw.instance "PE_2" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_18.io_to_pes_0_in_bits: i16, io_data_1_in_bits: %PENetwork_8.io_to_pes_2_in_bits: i16, io_data_0_in_valid: %PENetwork.io_to_pes_2_in_valid: i1, io_data_0_in_bits: %PENetwork.io_to_pes_2_in_bits: i16, io_sig_stat2trans: %shiftreg_2_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_3.io_data_2_out_bits, %PE_3.io_data_1_out_bits, %PE_3.io_data_0_out_valid, %PE_3.io_data_0_out_bits = hw.instance "PE_3" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_19.io_to_pes_0_in_bits: i16, io_data_1_in_bits: %PENetwork_8.io_to_pes_3_in_bits: i16, io_data_0_in_valid: %PENetwork.io_to_pes_3_in_valid: i1, io_data_0_in_bits: %PENetwork.io_to_pes_3_in_bits: i16, io_sig_stat2trans: %shiftreg_3_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_4.io_data_2_out_bits, %PE_4.io_data_1_out_bits, %PE_4.io_data_0_out_valid, %PE_4.io_data_0_out_bits = hw.instance "PE_4" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_20.io_to_pes_0_in_bits: i16, io_data_1_in_bits: %PENetwork_8.io_to_pes_4_in_bits: i16, io_data_0_in_valid: %PENetwork.io_to_pes_4_in_valid: i1, io_data_0_in_bits: %PENetwork.io_to_pes_4_in_bits: i16, io_sig_stat2trans: %shiftreg_4_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_5.io_data_2_out_bits, %PE_5.io_data_1_out_bits, %PE_5.io_data_0_out_valid, %PE_5.io_data_0_out_bits = hw.instance "PE_5" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_21.io_to_pes_0_in_bits: i16, io_data_1_in_bits: %PENetwork_8.io_to_pes_5_in_bits: i16, io_data_0_in_valid: %PENetwork.io_to_pes_5_in_valid: i1, io_data_0_in_bits: %PENetwork.io_to_pes_5_in_bits: i16, io_sig_stat2trans: %shiftreg_5_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_6.io_data_2_out_bits, %PE_6.io_data_1_out_bits, %PE_6.io_data_0_out_valid, %PE_6.io_data_0_out_bits = hw.instance "PE_6" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_22.io_to_pes_0_in_bits: i16, io_data_1_in_bits: %PENetwork_8.io_to_pes_6_in_bits: i16, io_data_0_in_valid: %PENetwork.io_to_pes_6_in_valid: i1, io_data_0_in_bits: %PENetwork.io_to_pes_6_in_bits: i16, io_sig_stat2trans: %shiftreg_6_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_7.io_data_2_out_bits, %PE_7.io_data_1_out_bits, %PE_7.io_data_0_out_valid, %PE_7.io_data_0_out_bits = hw.instance "PE_7" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_23.io_to_pes_0_in_bits: i16, io_data_1_in_bits: %PENetwork_8.io_to_pes_7_in_bits: i16, io_data_0_in_valid: %PENetwork.io_to_pes_7_in_valid: i1, io_data_0_in_bits: %PENetwork.io_to_pes_7_in_bits: i16, io_sig_stat2trans: %shiftreg_7_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_8.io_data_2_out_bits, %PE_8.io_data_1_out_bits, %PE_8.io_data_0_out_valid, %PE_8.io_data_0_out_bits = hw.instance "PE_8" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_16.io_to_pes_1_in_bits: i16, io_data_1_in_bits: %PENetwork_9.io_to_pes_0_in_bits: i16, io_data_0_in_valid: %false: i1, io_data_0_in_bits: %c0_i16: i16, io_sig_stat2trans: %shiftreg_8_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_9.io_data_2_out_bits, %PE_9.io_data_1_out_bits, %PE_9.io_data_0_out_valid, %PE_9.io_data_0_out_bits = hw.instance "PE_9" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_17.io_to_pes_1_in_bits: i16, io_data_1_in_bits: %PENetwork_9.io_to_pes_1_in_bits: i16, io_data_0_in_valid: %PENetwork_1.io_to_pes_1_in_valid: i1, io_data_0_in_bits: %PENetwork_1.io_to_pes_1_in_bits: i16, io_sig_stat2trans: %shiftreg_9_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_10.io_data_2_out_bits, %PE_10.io_data_1_out_bits, %PE_10.io_data_0_out_valid, %PE_10.io_data_0_out_bits = hw.instance "PE_10" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_18.io_to_pes_1_in_bits: i16, io_data_1_in_bits: %PENetwork_9.io_to_pes_2_in_bits: i16, io_data_0_in_valid: %PENetwork_1.io_to_pes_2_in_valid: i1, io_data_0_in_bits: %PENetwork_1.io_to_pes_2_in_bits: i16, io_sig_stat2trans: %shiftreg_10_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_11.io_data_2_out_bits, %PE_11.io_data_1_out_bits, %PE_11.io_data_0_out_valid, %PE_11.io_data_0_out_bits = hw.instance "PE_11" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_19.io_to_pes_1_in_bits: i16, io_data_1_in_bits: %PENetwork_9.io_to_pes_3_in_bits: i16, io_data_0_in_valid: %PENetwork_1.io_to_pes_3_in_valid: i1, io_data_0_in_bits: %PENetwork_1.io_to_pes_3_in_bits: i16, io_sig_stat2trans: %shiftreg_11_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_12.io_data_2_out_bits, %PE_12.io_data_1_out_bits, %PE_12.io_data_0_out_valid, %PE_12.io_data_0_out_bits = hw.instance "PE_12" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_20.io_to_pes_1_in_bits: i16, io_data_1_in_bits: %PENetwork_9.io_to_pes_4_in_bits: i16, io_data_0_in_valid: %PENetwork_1.io_to_pes_4_in_valid: i1, io_data_0_in_bits: %PENetwork_1.io_to_pes_4_in_bits: i16, io_sig_stat2trans: %shiftreg_12_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_13.io_data_2_out_bits, %PE_13.io_data_1_out_bits, %PE_13.io_data_0_out_valid, %PE_13.io_data_0_out_bits = hw.instance "PE_13" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_21.io_to_pes_1_in_bits: i16, io_data_1_in_bits: %PENetwork_9.io_to_pes_5_in_bits: i16, io_data_0_in_valid: %PENetwork_1.io_to_pes_5_in_valid: i1, io_data_0_in_bits: %PENetwork_1.io_to_pes_5_in_bits: i16, io_sig_stat2trans: %shiftreg_13_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_14.io_data_2_out_bits, %PE_14.io_data_1_out_bits, %PE_14.io_data_0_out_valid, %PE_14.io_data_0_out_bits = hw.instance "PE_14" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_22.io_to_pes_1_in_bits: i16, io_data_1_in_bits: %PENetwork_9.io_to_pes_6_in_bits: i16, io_data_0_in_valid: %PENetwork_1.io_to_pes_6_in_valid: i1, io_data_0_in_bits: %PENetwork_1.io_to_pes_6_in_bits: i16, io_sig_stat2trans: %shiftreg_14_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_15.io_data_2_out_bits, %PE_15.io_data_1_out_bits, %PE_15.io_data_0_out_valid, %PE_15.io_data_0_out_bits = hw.instance "PE_15" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_23.io_to_pes_1_in_bits: i16, io_data_1_in_bits: %PENetwork_9.io_to_pes_7_in_bits: i16, io_data_0_in_valid: %PENetwork_1.io_to_pes_7_in_valid: i1, io_data_0_in_bits: %PENetwork_1.io_to_pes_7_in_bits: i16, io_sig_stat2trans: %shiftreg_15_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_16.io_data_2_out_bits, %PE_16.io_data_1_out_bits, %PE_16.io_data_0_out_valid, %PE_16.io_data_0_out_bits = hw.instance "PE_16" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_16.io_to_pes_2_in_bits: i16, io_data_1_in_bits: %PENetwork_10.io_to_pes_0_in_bits: i16, io_data_0_in_valid: %false: i1, io_data_0_in_bits: %c0_i16: i16, io_sig_stat2trans: %shiftreg_16_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_17.io_data_2_out_bits, %PE_17.io_data_1_out_bits, %PE_17.io_data_0_out_valid, %PE_17.io_data_0_out_bits = hw.instance "PE_17" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_17.io_to_pes_2_in_bits: i16, io_data_1_in_bits: %PENetwork_10.io_to_pes_1_in_bits: i16, io_data_0_in_valid: %PENetwork_2.io_to_pes_1_in_valid: i1, io_data_0_in_bits: %PENetwork_2.io_to_pes_1_in_bits: i16, io_sig_stat2trans: %shiftreg_17_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_18.io_data_2_out_bits, %PE_18.io_data_1_out_bits, %PE_18.io_data_0_out_valid, %PE_18.io_data_0_out_bits = hw.instance "PE_18" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_18.io_to_pes_2_in_bits: i16, io_data_1_in_bits: %PENetwork_10.io_to_pes_2_in_bits: i16, io_data_0_in_valid: %PENetwork_2.io_to_pes_2_in_valid: i1, io_data_0_in_bits: %PENetwork_2.io_to_pes_2_in_bits: i16, io_sig_stat2trans: %shiftreg_18_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_19.io_data_2_out_bits, %PE_19.io_data_1_out_bits, %PE_19.io_data_0_out_valid, %PE_19.io_data_0_out_bits = hw.instance "PE_19" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_19.io_to_pes_2_in_bits: i16, io_data_1_in_bits: %PENetwork_10.io_to_pes_3_in_bits: i16, io_data_0_in_valid: %PENetwork_2.io_to_pes_3_in_valid: i1, io_data_0_in_bits: %PENetwork_2.io_to_pes_3_in_bits: i16, io_sig_stat2trans: %shiftreg_19_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_20.io_data_2_out_bits, %PE_20.io_data_1_out_bits, %PE_20.io_data_0_out_valid, %PE_20.io_data_0_out_bits = hw.instance "PE_20" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_20.io_to_pes_2_in_bits: i16, io_data_1_in_bits: %PENetwork_10.io_to_pes_4_in_bits: i16, io_data_0_in_valid: %PENetwork_2.io_to_pes_4_in_valid: i1, io_data_0_in_bits: %PENetwork_2.io_to_pes_4_in_bits: i16, io_sig_stat2trans: %shiftreg_20_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_21.io_data_2_out_bits, %PE_21.io_data_1_out_bits, %PE_21.io_data_0_out_valid, %PE_21.io_data_0_out_bits = hw.instance "PE_21" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_21.io_to_pes_2_in_bits: i16, io_data_1_in_bits: %PENetwork_10.io_to_pes_5_in_bits: i16, io_data_0_in_valid: %PENetwork_2.io_to_pes_5_in_valid: i1, io_data_0_in_bits: %PENetwork_2.io_to_pes_5_in_bits: i16, io_sig_stat2trans: %shiftreg_21_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_22.io_data_2_out_bits, %PE_22.io_data_1_out_bits, %PE_22.io_data_0_out_valid, %PE_22.io_data_0_out_bits = hw.instance "PE_22" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_22.io_to_pes_2_in_bits: i16, io_data_1_in_bits: %PENetwork_10.io_to_pes_6_in_bits: i16, io_data_0_in_valid: %PENetwork_2.io_to_pes_6_in_valid: i1, io_data_0_in_bits: %PENetwork_2.io_to_pes_6_in_bits: i16, io_sig_stat2trans: %shiftreg_22_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_23.io_data_2_out_bits, %PE_23.io_data_1_out_bits, %PE_23.io_data_0_out_valid, %PE_23.io_data_0_out_bits = hw.instance "PE_23" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_23.io_to_pes_2_in_bits: i16, io_data_1_in_bits: %PENetwork_10.io_to_pes_7_in_bits: i16, io_data_0_in_valid: %PENetwork_2.io_to_pes_7_in_valid: i1, io_data_0_in_bits: %PENetwork_2.io_to_pes_7_in_bits: i16, io_sig_stat2trans: %shiftreg_23_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_24.io_data_2_out_bits, %PE_24.io_data_1_out_bits, %PE_24.io_data_0_out_valid, %PE_24.io_data_0_out_bits = hw.instance "PE_24" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_16.io_to_pes_3_in_bits: i16, io_data_1_in_bits: %PENetwork_11.io_to_pes_0_in_bits: i16, io_data_0_in_valid: %false: i1, io_data_0_in_bits: %c0_i16: i16, io_sig_stat2trans: %shiftreg_24_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_25.io_data_2_out_bits, %PE_25.io_data_1_out_bits, %PE_25.io_data_0_out_valid, %PE_25.io_data_0_out_bits = hw.instance "PE_25" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_17.io_to_pes_3_in_bits: i16, io_data_1_in_bits: %PENetwork_11.io_to_pes_1_in_bits: i16, io_data_0_in_valid: %PENetwork_3.io_to_pes_1_in_valid: i1, io_data_0_in_bits: %PENetwork_3.io_to_pes_1_in_bits: i16, io_sig_stat2trans: %shiftreg_25_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_26.io_data_2_out_bits, %PE_26.io_data_1_out_bits, %PE_26.io_data_0_out_valid, %PE_26.io_data_0_out_bits = hw.instance "PE_26" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_18.io_to_pes_3_in_bits: i16, io_data_1_in_bits: %PENetwork_11.io_to_pes_2_in_bits: i16, io_data_0_in_valid: %PENetwork_3.io_to_pes_2_in_valid: i1, io_data_0_in_bits: %PENetwork_3.io_to_pes_2_in_bits: i16, io_sig_stat2trans: %shiftreg_26_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_27.io_data_2_out_bits, %PE_27.io_data_1_out_bits, %PE_27.io_data_0_out_valid, %PE_27.io_data_0_out_bits = hw.instance "PE_27" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_19.io_to_pes_3_in_bits: i16, io_data_1_in_bits: %PENetwork_11.io_to_pes_3_in_bits: i16, io_data_0_in_valid: %PENetwork_3.io_to_pes_3_in_valid: i1, io_data_0_in_bits: %PENetwork_3.io_to_pes_3_in_bits: i16, io_sig_stat2trans: %shiftreg_27_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_28.io_data_2_out_bits, %PE_28.io_data_1_out_bits, %PE_28.io_data_0_out_valid, %PE_28.io_data_0_out_bits = hw.instance "PE_28" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_20.io_to_pes_3_in_bits: i16, io_data_1_in_bits: %PENetwork_11.io_to_pes_4_in_bits: i16, io_data_0_in_valid: %PENetwork_3.io_to_pes_4_in_valid: i1, io_data_0_in_bits: %PENetwork_3.io_to_pes_4_in_bits: i16, io_sig_stat2trans: %shiftreg_28_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_29.io_data_2_out_bits, %PE_29.io_data_1_out_bits, %PE_29.io_data_0_out_valid, %PE_29.io_data_0_out_bits = hw.instance "PE_29" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_21.io_to_pes_3_in_bits: i16, io_data_1_in_bits: %PENetwork_11.io_to_pes_5_in_bits: i16, io_data_0_in_valid: %PENetwork_3.io_to_pes_5_in_valid: i1, io_data_0_in_bits: %PENetwork_3.io_to_pes_5_in_bits: i16, io_sig_stat2trans: %shiftreg_29_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_30.io_data_2_out_bits, %PE_30.io_data_1_out_bits, %PE_30.io_data_0_out_valid, %PE_30.io_data_0_out_bits = hw.instance "PE_30" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_22.io_to_pes_3_in_bits: i16, io_data_1_in_bits: %PENetwork_11.io_to_pes_6_in_bits: i16, io_data_0_in_valid: %PENetwork_3.io_to_pes_6_in_valid: i1, io_data_0_in_bits: %PENetwork_3.io_to_pes_6_in_bits: i16, io_sig_stat2trans: %shiftreg_30_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_31.io_data_2_out_bits, %PE_31.io_data_1_out_bits, %PE_31.io_data_0_out_valid, %PE_31.io_data_0_out_bits = hw.instance "PE_31" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_23.io_to_pes_3_in_bits: i16, io_data_1_in_bits: %PENetwork_11.io_to_pes_7_in_bits: i16, io_data_0_in_valid: %PENetwork_3.io_to_pes_7_in_valid: i1, io_data_0_in_bits: %PENetwork_3.io_to_pes_7_in_bits: i16, io_sig_stat2trans: %shiftreg_31_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_32.io_data_2_out_bits, %PE_32.io_data_1_out_bits, %PE_32.io_data_0_out_valid, %PE_32.io_data_0_out_bits = hw.instance "PE_32" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_16.io_to_pes_4_in_bits: i16, io_data_1_in_bits: %PENetwork_12.io_to_pes_0_in_bits: i16, io_data_0_in_valid: %false: i1, io_data_0_in_bits: %c0_i16: i16, io_sig_stat2trans: %shiftreg_32_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_33.io_data_2_out_bits, %PE_33.io_data_1_out_bits, %PE_33.io_data_0_out_valid, %PE_33.io_data_0_out_bits = hw.instance "PE_33" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_17.io_to_pes_4_in_bits: i16, io_data_1_in_bits: %PENetwork_12.io_to_pes_1_in_bits: i16, io_data_0_in_valid: %PENetwork_4.io_to_pes_1_in_valid: i1, io_data_0_in_bits: %PENetwork_4.io_to_pes_1_in_bits: i16, io_sig_stat2trans: %shiftreg_33_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_34.io_data_2_out_bits, %PE_34.io_data_1_out_bits, %PE_34.io_data_0_out_valid, %PE_34.io_data_0_out_bits = hw.instance "PE_34" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_18.io_to_pes_4_in_bits: i16, io_data_1_in_bits: %PENetwork_12.io_to_pes_2_in_bits: i16, io_data_0_in_valid: %PENetwork_4.io_to_pes_2_in_valid: i1, io_data_0_in_bits: %PENetwork_4.io_to_pes_2_in_bits: i16, io_sig_stat2trans: %shiftreg_34_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_35.io_data_2_out_bits, %PE_35.io_data_1_out_bits, %PE_35.io_data_0_out_valid, %PE_35.io_data_0_out_bits = hw.instance "PE_35" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_19.io_to_pes_4_in_bits: i16, io_data_1_in_bits: %PENetwork_12.io_to_pes_3_in_bits: i16, io_data_0_in_valid: %PENetwork_4.io_to_pes_3_in_valid: i1, io_data_0_in_bits: %PENetwork_4.io_to_pes_3_in_bits: i16, io_sig_stat2trans: %shiftreg_35_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_36.io_data_2_out_bits, %PE_36.io_data_1_out_bits, %PE_36.io_data_0_out_valid, %PE_36.io_data_0_out_bits = hw.instance "PE_36" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_20.io_to_pes_4_in_bits: i16, io_data_1_in_bits: %PENetwork_12.io_to_pes_4_in_bits: i16, io_data_0_in_valid: %PENetwork_4.io_to_pes_4_in_valid: i1, io_data_0_in_bits: %PENetwork_4.io_to_pes_4_in_bits: i16, io_sig_stat2trans: %shiftreg_36_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_37.io_data_2_out_bits, %PE_37.io_data_1_out_bits, %PE_37.io_data_0_out_valid, %PE_37.io_data_0_out_bits = hw.instance "PE_37" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_21.io_to_pes_4_in_bits: i16, io_data_1_in_bits: %PENetwork_12.io_to_pes_5_in_bits: i16, io_data_0_in_valid: %PENetwork_4.io_to_pes_5_in_valid: i1, io_data_0_in_bits: %PENetwork_4.io_to_pes_5_in_bits: i16, io_sig_stat2trans: %shiftreg_37_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_38.io_data_2_out_bits, %PE_38.io_data_1_out_bits, %PE_38.io_data_0_out_valid, %PE_38.io_data_0_out_bits = hw.instance "PE_38" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_22.io_to_pes_4_in_bits: i16, io_data_1_in_bits: %PENetwork_12.io_to_pes_6_in_bits: i16, io_data_0_in_valid: %PENetwork_4.io_to_pes_6_in_valid: i1, io_data_0_in_bits: %PENetwork_4.io_to_pes_6_in_bits: i16, io_sig_stat2trans: %shiftreg_38_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_39.io_data_2_out_bits, %PE_39.io_data_1_out_bits, %PE_39.io_data_0_out_valid, %PE_39.io_data_0_out_bits = hw.instance "PE_39" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_23.io_to_pes_4_in_bits: i16, io_data_1_in_bits: %PENetwork_12.io_to_pes_7_in_bits: i16, io_data_0_in_valid: %PENetwork_4.io_to_pes_7_in_valid: i1, io_data_0_in_bits: %PENetwork_4.io_to_pes_7_in_bits: i16, io_sig_stat2trans: %shiftreg_39_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_40.io_data_2_out_bits, %PE_40.io_data_1_out_bits, %PE_40.io_data_0_out_valid, %PE_40.io_data_0_out_bits = hw.instance "PE_40" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_16.io_to_pes_5_in_bits: i16, io_data_1_in_bits: %PENetwork_13.io_to_pes_0_in_bits: i16, io_data_0_in_valid: %false: i1, io_data_0_in_bits: %c0_i16: i16, io_sig_stat2trans: %shiftreg_40_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_41.io_data_2_out_bits, %PE_41.io_data_1_out_bits, %PE_41.io_data_0_out_valid, %PE_41.io_data_0_out_bits = hw.instance "PE_41" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_17.io_to_pes_5_in_bits: i16, io_data_1_in_bits: %PENetwork_13.io_to_pes_1_in_bits: i16, io_data_0_in_valid: %PENetwork_5.io_to_pes_1_in_valid: i1, io_data_0_in_bits: %PENetwork_5.io_to_pes_1_in_bits: i16, io_sig_stat2trans: %shiftreg_41_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_42.io_data_2_out_bits, %PE_42.io_data_1_out_bits, %PE_42.io_data_0_out_valid, %PE_42.io_data_0_out_bits = hw.instance "PE_42" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_18.io_to_pes_5_in_bits: i16, io_data_1_in_bits: %PENetwork_13.io_to_pes_2_in_bits: i16, io_data_0_in_valid: %PENetwork_5.io_to_pes_2_in_valid: i1, io_data_0_in_bits: %PENetwork_5.io_to_pes_2_in_bits: i16, io_sig_stat2trans: %shiftreg_42_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_43.io_data_2_out_bits, %PE_43.io_data_1_out_bits, %PE_43.io_data_0_out_valid, %PE_43.io_data_0_out_bits = hw.instance "PE_43" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_19.io_to_pes_5_in_bits: i16, io_data_1_in_bits: %PENetwork_13.io_to_pes_3_in_bits: i16, io_data_0_in_valid: %PENetwork_5.io_to_pes_3_in_valid: i1, io_data_0_in_bits: %PENetwork_5.io_to_pes_3_in_bits: i16, io_sig_stat2trans: %shiftreg_43_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_44.io_data_2_out_bits, %PE_44.io_data_1_out_bits, %PE_44.io_data_0_out_valid, %PE_44.io_data_0_out_bits = hw.instance "PE_44" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_20.io_to_pes_5_in_bits: i16, io_data_1_in_bits: %PENetwork_13.io_to_pes_4_in_bits: i16, io_data_0_in_valid: %PENetwork_5.io_to_pes_4_in_valid: i1, io_data_0_in_bits: %PENetwork_5.io_to_pes_4_in_bits: i16, io_sig_stat2trans: %shiftreg_44_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_45.io_data_2_out_bits, %PE_45.io_data_1_out_bits, %PE_45.io_data_0_out_valid, %PE_45.io_data_0_out_bits = hw.instance "PE_45" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_21.io_to_pes_5_in_bits: i16, io_data_1_in_bits: %PENetwork_13.io_to_pes_5_in_bits: i16, io_data_0_in_valid: %PENetwork_5.io_to_pes_5_in_valid: i1, io_data_0_in_bits: %PENetwork_5.io_to_pes_5_in_bits: i16, io_sig_stat2trans: %shiftreg_45_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_46.io_data_2_out_bits, %PE_46.io_data_1_out_bits, %PE_46.io_data_0_out_valid, %PE_46.io_data_0_out_bits = hw.instance "PE_46" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_22.io_to_pes_5_in_bits: i16, io_data_1_in_bits: %PENetwork_13.io_to_pes_6_in_bits: i16, io_data_0_in_valid: %PENetwork_5.io_to_pes_6_in_valid: i1, io_data_0_in_bits: %PENetwork_5.io_to_pes_6_in_bits: i16, io_sig_stat2trans: %shiftreg_46_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_47.io_data_2_out_bits, %PE_47.io_data_1_out_bits, %PE_47.io_data_0_out_valid, %PE_47.io_data_0_out_bits = hw.instance "PE_47" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_23.io_to_pes_5_in_bits: i16, io_data_1_in_bits: %PENetwork_13.io_to_pes_7_in_bits: i16, io_data_0_in_valid: %PENetwork_5.io_to_pes_7_in_valid: i1, io_data_0_in_bits: %PENetwork_5.io_to_pes_7_in_bits: i16, io_sig_stat2trans: %shiftreg_47_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_48.io_data_2_out_bits, %PE_48.io_data_1_out_bits, %PE_48.io_data_0_out_valid, %PE_48.io_data_0_out_bits = hw.instance "PE_48" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_16.io_to_pes_6_in_bits: i16, io_data_1_in_bits: %PENetwork_14.io_to_pes_0_in_bits: i16, io_data_0_in_valid: %false: i1, io_data_0_in_bits: %c0_i16: i16, io_sig_stat2trans: %shiftreg_48_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_49.io_data_2_out_bits, %PE_49.io_data_1_out_bits, %PE_49.io_data_0_out_valid, %PE_49.io_data_0_out_bits = hw.instance "PE_49" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_17.io_to_pes_6_in_bits: i16, io_data_1_in_bits: %PENetwork_14.io_to_pes_1_in_bits: i16, io_data_0_in_valid: %PENetwork_6.io_to_pes_1_in_valid: i1, io_data_0_in_bits: %PENetwork_6.io_to_pes_1_in_bits: i16, io_sig_stat2trans: %shiftreg_49_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_50.io_data_2_out_bits, %PE_50.io_data_1_out_bits, %PE_50.io_data_0_out_valid, %PE_50.io_data_0_out_bits = hw.instance "PE_50" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_18.io_to_pes_6_in_bits: i16, io_data_1_in_bits: %PENetwork_14.io_to_pes_2_in_bits: i16, io_data_0_in_valid: %PENetwork_6.io_to_pes_2_in_valid: i1, io_data_0_in_bits: %PENetwork_6.io_to_pes_2_in_bits: i16, io_sig_stat2trans: %shiftreg_50_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_51.io_data_2_out_bits, %PE_51.io_data_1_out_bits, %PE_51.io_data_0_out_valid, %PE_51.io_data_0_out_bits = hw.instance "PE_51" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_19.io_to_pes_6_in_bits: i16, io_data_1_in_bits: %PENetwork_14.io_to_pes_3_in_bits: i16, io_data_0_in_valid: %PENetwork_6.io_to_pes_3_in_valid: i1, io_data_0_in_bits: %PENetwork_6.io_to_pes_3_in_bits: i16, io_sig_stat2trans: %shiftreg_51_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_52.io_data_2_out_bits, %PE_52.io_data_1_out_bits, %PE_52.io_data_0_out_valid, %PE_52.io_data_0_out_bits = hw.instance "PE_52" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_20.io_to_pes_6_in_bits: i16, io_data_1_in_bits: %PENetwork_14.io_to_pes_4_in_bits: i16, io_data_0_in_valid: %PENetwork_6.io_to_pes_4_in_valid: i1, io_data_0_in_bits: %PENetwork_6.io_to_pes_4_in_bits: i16, io_sig_stat2trans: %shiftreg_52_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_53.io_data_2_out_bits, %PE_53.io_data_1_out_bits, %PE_53.io_data_0_out_valid, %PE_53.io_data_0_out_bits = hw.instance "PE_53" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_21.io_to_pes_6_in_bits: i16, io_data_1_in_bits: %PENetwork_14.io_to_pes_5_in_bits: i16, io_data_0_in_valid: %PENetwork_6.io_to_pes_5_in_valid: i1, io_data_0_in_bits: %PENetwork_6.io_to_pes_5_in_bits: i16, io_sig_stat2trans: %shiftreg_53_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_54.io_data_2_out_bits, %PE_54.io_data_1_out_bits, %PE_54.io_data_0_out_valid, %PE_54.io_data_0_out_bits = hw.instance "PE_54" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_22.io_to_pes_6_in_bits: i16, io_data_1_in_bits: %PENetwork_14.io_to_pes_6_in_bits: i16, io_data_0_in_valid: %PENetwork_6.io_to_pes_6_in_valid: i1, io_data_0_in_bits: %PENetwork_6.io_to_pes_6_in_bits: i16, io_sig_stat2trans: %shiftreg_54_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_55.io_data_2_out_bits, %PE_55.io_data_1_out_bits, %PE_55.io_data_0_out_valid, %PE_55.io_data_0_out_bits = hw.instance "PE_55" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_23.io_to_pes_6_in_bits: i16, io_data_1_in_bits: %PENetwork_14.io_to_pes_7_in_bits: i16, io_data_0_in_valid: %PENetwork_6.io_to_pes_7_in_valid: i1, io_data_0_in_bits: %PENetwork_6.io_to_pes_7_in_bits: i16, io_sig_stat2trans: %shiftreg_55_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_56.io_data_2_out_bits, %PE_56.io_data_1_out_bits, %PE_56.io_data_0_out_valid, %PE_56.io_data_0_out_bits = hw.instance "PE_56" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_16.io_to_pes_7_in_bits: i16, io_data_1_in_bits: %PENetwork_15.io_to_pes_0_in_bits: i16, io_data_0_in_valid: %false: i1, io_data_0_in_bits: %c0_i16: i16, io_sig_stat2trans: %shiftreg_56_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_57.io_data_2_out_bits, %PE_57.io_data_1_out_bits, %PE_57.io_data_0_out_valid, %PE_57.io_data_0_out_bits = hw.instance "PE_57" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_17.io_to_pes_7_in_bits: i16, io_data_1_in_bits: %PENetwork_15.io_to_pes_1_in_bits: i16, io_data_0_in_valid: %PENetwork_7.io_to_pes_1_in_valid: i1, io_data_0_in_bits: %PENetwork_7.io_to_pes_1_in_bits: i16, io_sig_stat2trans: %shiftreg_57_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_58.io_data_2_out_bits, %PE_58.io_data_1_out_bits, %PE_58.io_data_0_out_valid, %PE_58.io_data_0_out_bits = hw.instance "PE_58" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_18.io_to_pes_7_in_bits: i16, io_data_1_in_bits: %PENetwork_15.io_to_pes_2_in_bits: i16, io_data_0_in_valid: %PENetwork_7.io_to_pes_2_in_valid: i1, io_data_0_in_bits: %PENetwork_7.io_to_pes_2_in_bits: i16, io_sig_stat2trans: %shiftreg_58_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_59.io_data_2_out_bits, %PE_59.io_data_1_out_bits, %PE_59.io_data_0_out_valid, %PE_59.io_data_0_out_bits = hw.instance "PE_59" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_19.io_to_pes_7_in_bits: i16, io_data_1_in_bits: %PENetwork_15.io_to_pes_3_in_bits: i16, io_data_0_in_valid: %PENetwork_7.io_to_pes_3_in_valid: i1, io_data_0_in_bits: %PENetwork_7.io_to_pes_3_in_bits: i16, io_sig_stat2trans: %shiftreg_59_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_60.io_data_2_out_bits, %PE_60.io_data_1_out_bits, %PE_60.io_data_0_out_valid, %PE_60.io_data_0_out_bits = hw.instance "PE_60" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_20.io_to_pes_7_in_bits: i16, io_data_1_in_bits: %PENetwork_15.io_to_pes_4_in_bits: i16, io_data_0_in_valid: %PENetwork_7.io_to_pes_4_in_valid: i1, io_data_0_in_bits: %PENetwork_7.io_to_pes_4_in_bits: i16, io_sig_stat2trans: %shiftreg_60_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_61.io_data_2_out_bits, %PE_61.io_data_1_out_bits, %PE_61.io_data_0_out_valid, %PE_61.io_data_0_out_bits = hw.instance "PE_61" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_21.io_to_pes_7_in_bits: i16, io_data_1_in_bits: %PENetwork_15.io_to_pes_5_in_bits: i16, io_data_0_in_valid: %PENetwork_7.io_to_pes_5_in_valid: i1, io_data_0_in_bits: %PENetwork_7.io_to_pes_5_in_bits: i16, io_sig_stat2trans: %shiftreg_61_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_62.io_data_2_out_bits, %PE_62.io_data_1_out_bits, %PE_62.io_data_0_out_valid, %PE_62.io_data_0_out_bits = hw.instance "PE_62" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_22.io_to_pes_7_in_bits: i16, io_data_1_in_bits: %PENetwork_15.io_to_pes_6_in_bits: i16, io_data_0_in_valid: %PENetwork_7.io_to_pes_6_in_valid: i1, io_data_0_in_bits: %PENetwork_7.io_to_pes_6_in_bits: i16, io_sig_stat2trans: %shiftreg_62_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PE_63.io_data_2_out_bits, %PE_63.io_data_1_out_bits, %PE_63.io_data_0_out_valid, %PE_63.io_data_0_out_bits = hw.instance "PE_63" @PE(clock: %clock: i1, reset: %reset: i1, io_data_2_in_bits: %PENetwork_23.io_to_pes_7_in_bits: i16, io_data_1_in_bits: %PENetwork_15.io_to_pes_7_in_bits: i16, io_data_0_in_valid: %PENetwork_7.io_to_pes_7_in_valid: i1, io_data_0_in_bits: %PENetwork_7.io_to_pes_7_in_bits: i16, io_sig_stat2trans: %shiftreg_63_3: i1) -> (io_data_2_out_bits: i16, io_data_1_out_bits: i16, io_data_0_out_valid: i1, io_data_0_out_bits: i16)
    %PENetwork.io_to_pes_1_in_valid, %PENetwork.io_to_pes_1_in_bits, %PENetwork.io_to_pes_2_in_valid, %PENetwork.io_to_pes_2_in_bits, %PENetwork.io_to_pes_3_in_valid, %PENetwork.io_to_pes_3_in_bits, %PENetwork.io_to_pes_4_in_valid, %PENetwork.io_to_pes_4_in_bits, %PENetwork.io_to_pes_5_in_valid, %PENetwork.io_to_pes_5_in_bits, %PENetwork.io_to_pes_6_in_valid, %PENetwork.io_to_pes_6_in_bits, %PENetwork.io_to_pes_7_in_valid, %PENetwork.io_to_pes_7_in_bits, %PENetwork.io_to_mem_valid, %PENetwork.io_to_mem_bits = hw.instance "PENetwork" @PENetwork(io_to_pes_0_out_valid: %PE.io_data_0_out_valid: i1, io_to_pes_0_out_bits: %PE.io_data_0_out_bits: i16, io_to_pes_1_out_valid: %PE_1.io_data_0_out_valid: i1, io_to_pes_1_out_bits: %PE_1.io_data_0_out_bits: i16, io_to_pes_2_out_valid: %PE_2.io_data_0_out_valid: i1, io_to_pes_2_out_bits: %PE_2.io_data_0_out_bits: i16, io_to_pes_3_out_valid: %PE_3.io_data_0_out_valid: i1, io_to_pes_3_out_bits: %PE_3.io_data_0_out_bits: i16, io_to_pes_4_out_valid: %PE_4.io_data_0_out_valid: i1, io_to_pes_4_out_bits: %PE_4.io_data_0_out_bits: i16, io_to_pes_5_out_valid: %PE_5.io_data_0_out_valid: i1, io_to_pes_5_out_bits: %PE_5.io_data_0_out_bits: i16, io_to_pes_6_out_valid: %PE_6.io_data_0_out_valid: i1, io_to_pes_6_out_bits: %PE_6.io_data_0_out_bits: i16, io_to_pes_7_out_valid: %PE_7.io_data_0_out_valid: i1, io_to_pes_7_out_bits: %PE_7.io_data_0_out_bits: i16) -> (io_to_pes_1_in_valid: i1, io_to_pes_1_in_bits: i16, io_to_pes_2_in_valid: i1, io_to_pes_2_in_bits: i16, io_to_pes_3_in_valid: i1, io_to_pes_3_in_bits: i16, io_to_pes_4_in_valid: i1, io_to_pes_4_in_bits: i16, io_to_pes_5_in_valid: i1, io_to_pes_5_in_bits: i16, io_to_pes_6_in_valid: i1, io_to_pes_6_in_bits: i16, io_to_pes_7_in_valid: i1, io_to_pes_7_in_bits: i16, io_to_mem_valid: i1, io_to_mem_bits: i16)
    %PENetwork_1.io_to_pes_1_in_valid, %PENetwork_1.io_to_pes_1_in_bits, %PENetwork_1.io_to_pes_2_in_valid, %PENetwork_1.io_to_pes_2_in_bits, %PENetwork_1.io_to_pes_3_in_valid, %PENetwork_1.io_to_pes_3_in_bits, %PENetwork_1.io_to_pes_4_in_valid, %PENetwork_1.io_to_pes_4_in_bits, %PENetwork_1.io_to_pes_5_in_valid, %PENetwork_1.io_to_pes_5_in_bits, %PENetwork_1.io_to_pes_6_in_valid, %PENetwork_1.io_to_pes_6_in_bits, %PENetwork_1.io_to_pes_7_in_valid, %PENetwork_1.io_to_pes_7_in_bits, %PENetwork_1.io_to_mem_valid, %PENetwork_1.io_to_mem_bits = hw.instance "PENetwork_1" @PENetwork(io_to_pes_0_out_valid: %PE_8.io_data_0_out_valid: i1, io_to_pes_0_out_bits: %PE_8.io_data_0_out_bits: i16, io_to_pes_1_out_valid: %PE_9.io_data_0_out_valid: i1, io_to_pes_1_out_bits: %PE_9.io_data_0_out_bits: i16, io_to_pes_2_out_valid: %PE_10.io_data_0_out_valid: i1, io_to_pes_2_out_bits: %PE_10.io_data_0_out_bits: i16, io_to_pes_3_out_valid: %PE_11.io_data_0_out_valid: i1, io_to_pes_3_out_bits: %PE_11.io_data_0_out_bits: i16, io_to_pes_4_out_valid: %PE_12.io_data_0_out_valid: i1, io_to_pes_4_out_bits: %PE_12.io_data_0_out_bits: i16, io_to_pes_5_out_valid: %PE_13.io_data_0_out_valid: i1, io_to_pes_5_out_bits: %PE_13.io_data_0_out_bits: i16, io_to_pes_6_out_valid: %PE_14.io_data_0_out_valid: i1, io_to_pes_6_out_bits: %PE_14.io_data_0_out_bits: i16, io_to_pes_7_out_valid: %PE_15.io_data_0_out_valid: i1, io_to_pes_7_out_bits: %PE_15.io_data_0_out_bits: i16) -> (io_to_pes_1_in_valid: i1, io_to_pes_1_in_bits: i16, io_to_pes_2_in_valid: i1, io_to_pes_2_in_bits: i16, io_to_pes_3_in_valid: i1, io_to_pes_3_in_bits: i16, io_to_pes_4_in_valid: i1, io_to_pes_4_in_bits: i16, io_to_pes_5_in_valid: i1, io_to_pes_5_in_bits: i16, io_to_pes_6_in_valid: i1, io_to_pes_6_in_bits: i16, io_to_pes_7_in_valid: i1, io_to_pes_7_in_bits: i16, io_to_mem_valid: i1, io_to_mem_bits: i16)
    %PENetwork_2.io_to_pes_1_in_valid, %PENetwork_2.io_to_pes_1_in_bits, %PENetwork_2.io_to_pes_2_in_valid, %PENetwork_2.io_to_pes_2_in_bits, %PENetwork_2.io_to_pes_3_in_valid, %PENetwork_2.io_to_pes_3_in_bits, %PENetwork_2.io_to_pes_4_in_valid, %PENetwork_2.io_to_pes_4_in_bits, %PENetwork_2.io_to_pes_5_in_valid, %PENetwork_2.io_to_pes_5_in_bits, %PENetwork_2.io_to_pes_6_in_valid, %PENetwork_2.io_to_pes_6_in_bits, %PENetwork_2.io_to_pes_7_in_valid, %PENetwork_2.io_to_pes_7_in_bits, %PENetwork_2.io_to_mem_valid, %PENetwork_2.io_to_mem_bits = hw.instance "PENetwork_2" @PENetwork(io_to_pes_0_out_valid: %PE_16.io_data_0_out_valid: i1, io_to_pes_0_out_bits: %PE_16.io_data_0_out_bits: i16, io_to_pes_1_out_valid: %PE_17.io_data_0_out_valid: i1, io_to_pes_1_out_bits: %PE_17.io_data_0_out_bits: i16, io_to_pes_2_out_valid: %PE_18.io_data_0_out_valid: i1, io_to_pes_2_out_bits: %PE_18.io_data_0_out_bits: i16, io_to_pes_3_out_valid: %PE_19.io_data_0_out_valid: i1, io_to_pes_3_out_bits: %PE_19.io_data_0_out_bits: i16, io_to_pes_4_out_valid: %PE_20.io_data_0_out_valid: i1, io_to_pes_4_out_bits: %PE_20.io_data_0_out_bits: i16, io_to_pes_5_out_valid: %PE_21.io_data_0_out_valid: i1, io_to_pes_5_out_bits: %PE_21.io_data_0_out_bits: i16, io_to_pes_6_out_valid: %PE_22.io_data_0_out_valid: i1, io_to_pes_6_out_bits: %PE_22.io_data_0_out_bits: i16, io_to_pes_7_out_valid: %PE_23.io_data_0_out_valid: i1, io_to_pes_7_out_bits: %PE_23.io_data_0_out_bits: i16) -> (io_to_pes_1_in_valid: i1, io_to_pes_1_in_bits: i16, io_to_pes_2_in_valid: i1, io_to_pes_2_in_bits: i16, io_to_pes_3_in_valid: i1, io_to_pes_3_in_bits: i16, io_to_pes_4_in_valid: i1, io_to_pes_4_in_bits: i16, io_to_pes_5_in_valid: i1, io_to_pes_5_in_bits: i16, io_to_pes_6_in_valid: i1, io_to_pes_6_in_bits: i16, io_to_pes_7_in_valid: i1, io_to_pes_7_in_bits: i16, io_to_mem_valid: i1, io_to_mem_bits: i16)
    %PENetwork_3.io_to_pes_1_in_valid, %PENetwork_3.io_to_pes_1_in_bits, %PENetwork_3.io_to_pes_2_in_valid, %PENetwork_3.io_to_pes_2_in_bits, %PENetwork_3.io_to_pes_3_in_valid, %PENetwork_3.io_to_pes_3_in_bits, %PENetwork_3.io_to_pes_4_in_valid, %PENetwork_3.io_to_pes_4_in_bits, %PENetwork_3.io_to_pes_5_in_valid, %PENetwork_3.io_to_pes_5_in_bits, %PENetwork_3.io_to_pes_6_in_valid, %PENetwork_3.io_to_pes_6_in_bits, %PENetwork_3.io_to_pes_7_in_valid, %PENetwork_3.io_to_pes_7_in_bits, %PENetwork_3.io_to_mem_valid, %PENetwork_3.io_to_mem_bits = hw.instance "PENetwork_3" @PENetwork(io_to_pes_0_out_valid: %PE_24.io_data_0_out_valid: i1, io_to_pes_0_out_bits: %PE_24.io_data_0_out_bits: i16, io_to_pes_1_out_valid: %PE_25.io_data_0_out_valid: i1, io_to_pes_1_out_bits: %PE_25.io_data_0_out_bits: i16, io_to_pes_2_out_valid: %PE_26.io_data_0_out_valid: i1, io_to_pes_2_out_bits: %PE_26.io_data_0_out_bits: i16, io_to_pes_3_out_valid: %PE_27.io_data_0_out_valid: i1, io_to_pes_3_out_bits: %PE_27.io_data_0_out_bits: i16, io_to_pes_4_out_valid: %PE_28.io_data_0_out_valid: i1, io_to_pes_4_out_bits: %PE_28.io_data_0_out_bits: i16, io_to_pes_5_out_valid: %PE_29.io_data_0_out_valid: i1, io_to_pes_5_out_bits: %PE_29.io_data_0_out_bits: i16, io_to_pes_6_out_valid: %PE_30.io_data_0_out_valid: i1, io_to_pes_6_out_bits: %PE_30.io_data_0_out_bits: i16, io_to_pes_7_out_valid: %PE_31.io_data_0_out_valid: i1, io_to_pes_7_out_bits: %PE_31.io_data_0_out_bits: i16) -> (io_to_pes_1_in_valid: i1, io_to_pes_1_in_bits: i16, io_to_pes_2_in_valid: i1, io_to_pes_2_in_bits: i16, io_to_pes_3_in_valid: i1, io_to_pes_3_in_bits: i16, io_to_pes_4_in_valid: i1, io_to_pes_4_in_bits: i16, io_to_pes_5_in_valid: i1, io_to_pes_5_in_bits: i16, io_to_pes_6_in_valid: i1, io_to_pes_6_in_bits: i16, io_to_pes_7_in_valid: i1, io_to_pes_7_in_bits: i16, io_to_mem_valid: i1, io_to_mem_bits: i16)
    %PENetwork_4.io_to_pes_1_in_valid, %PENetwork_4.io_to_pes_1_in_bits, %PENetwork_4.io_to_pes_2_in_valid, %PENetwork_4.io_to_pes_2_in_bits, %PENetwork_4.io_to_pes_3_in_valid, %PENetwork_4.io_to_pes_3_in_bits, %PENetwork_4.io_to_pes_4_in_valid, %PENetwork_4.io_to_pes_4_in_bits, %PENetwork_4.io_to_pes_5_in_valid, %PENetwork_4.io_to_pes_5_in_bits, %PENetwork_4.io_to_pes_6_in_valid, %PENetwork_4.io_to_pes_6_in_bits, %PENetwork_4.io_to_pes_7_in_valid, %PENetwork_4.io_to_pes_7_in_bits, %PENetwork_4.io_to_mem_valid, %PENetwork_4.io_to_mem_bits = hw.instance "PENetwork_4" @PENetwork(io_to_pes_0_out_valid: %PE_32.io_data_0_out_valid: i1, io_to_pes_0_out_bits: %PE_32.io_data_0_out_bits: i16, io_to_pes_1_out_valid: %PE_33.io_data_0_out_valid: i1, io_to_pes_1_out_bits: %PE_33.io_data_0_out_bits: i16, io_to_pes_2_out_valid: %PE_34.io_data_0_out_valid: i1, io_to_pes_2_out_bits: %PE_34.io_data_0_out_bits: i16, io_to_pes_3_out_valid: %PE_35.io_data_0_out_valid: i1, io_to_pes_3_out_bits: %PE_35.io_data_0_out_bits: i16, io_to_pes_4_out_valid: %PE_36.io_data_0_out_valid: i1, io_to_pes_4_out_bits: %PE_36.io_data_0_out_bits: i16, io_to_pes_5_out_valid: %PE_37.io_data_0_out_valid: i1, io_to_pes_5_out_bits: %PE_37.io_data_0_out_bits: i16, io_to_pes_6_out_valid: %PE_38.io_data_0_out_valid: i1, io_to_pes_6_out_bits: %PE_38.io_data_0_out_bits: i16, io_to_pes_7_out_valid: %PE_39.io_data_0_out_valid: i1, io_to_pes_7_out_bits: %PE_39.io_data_0_out_bits: i16) -> (io_to_pes_1_in_valid: i1, io_to_pes_1_in_bits: i16, io_to_pes_2_in_valid: i1, io_to_pes_2_in_bits: i16, io_to_pes_3_in_valid: i1, io_to_pes_3_in_bits: i16, io_to_pes_4_in_valid: i1, io_to_pes_4_in_bits: i16, io_to_pes_5_in_valid: i1, io_to_pes_5_in_bits: i16, io_to_pes_6_in_valid: i1, io_to_pes_6_in_bits: i16, io_to_pes_7_in_valid: i1, io_to_pes_7_in_bits: i16, io_to_mem_valid: i1, io_to_mem_bits: i16)
    %PENetwork_5.io_to_pes_1_in_valid, %PENetwork_5.io_to_pes_1_in_bits, %PENetwork_5.io_to_pes_2_in_valid, %PENetwork_5.io_to_pes_2_in_bits, %PENetwork_5.io_to_pes_3_in_valid, %PENetwork_5.io_to_pes_3_in_bits, %PENetwork_5.io_to_pes_4_in_valid, %PENetwork_5.io_to_pes_4_in_bits, %PENetwork_5.io_to_pes_5_in_valid, %PENetwork_5.io_to_pes_5_in_bits, %PENetwork_5.io_to_pes_6_in_valid, %PENetwork_5.io_to_pes_6_in_bits, %PENetwork_5.io_to_pes_7_in_valid, %PENetwork_5.io_to_pes_7_in_bits, %PENetwork_5.io_to_mem_valid, %PENetwork_5.io_to_mem_bits = hw.instance "PENetwork_5" @PENetwork(io_to_pes_0_out_valid: %PE_40.io_data_0_out_valid: i1, io_to_pes_0_out_bits: %PE_40.io_data_0_out_bits: i16, io_to_pes_1_out_valid: %PE_41.io_data_0_out_valid: i1, io_to_pes_1_out_bits: %PE_41.io_data_0_out_bits: i16, io_to_pes_2_out_valid: %PE_42.io_data_0_out_valid: i1, io_to_pes_2_out_bits: %PE_42.io_data_0_out_bits: i16, io_to_pes_3_out_valid: %PE_43.io_data_0_out_valid: i1, io_to_pes_3_out_bits: %PE_43.io_data_0_out_bits: i16, io_to_pes_4_out_valid: %PE_44.io_data_0_out_valid: i1, io_to_pes_4_out_bits: %PE_44.io_data_0_out_bits: i16, io_to_pes_5_out_valid: %PE_45.io_data_0_out_valid: i1, io_to_pes_5_out_bits: %PE_45.io_data_0_out_bits: i16, io_to_pes_6_out_valid: %PE_46.io_data_0_out_valid: i1, io_to_pes_6_out_bits: %PE_46.io_data_0_out_bits: i16, io_to_pes_7_out_valid: %PE_47.io_data_0_out_valid: i1, io_to_pes_7_out_bits: %PE_47.io_data_0_out_bits: i16) -> (io_to_pes_1_in_valid: i1, io_to_pes_1_in_bits: i16, io_to_pes_2_in_valid: i1, io_to_pes_2_in_bits: i16, io_to_pes_3_in_valid: i1, io_to_pes_3_in_bits: i16, io_to_pes_4_in_valid: i1, io_to_pes_4_in_bits: i16, io_to_pes_5_in_valid: i1, io_to_pes_5_in_bits: i16, io_to_pes_6_in_valid: i1, io_to_pes_6_in_bits: i16, io_to_pes_7_in_valid: i1, io_to_pes_7_in_bits: i16, io_to_mem_valid: i1, io_to_mem_bits: i16)
    %PENetwork_6.io_to_pes_1_in_valid, %PENetwork_6.io_to_pes_1_in_bits, %PENetwork_6.io_to_pes_2_in_valid, %PENetwork_6.io_to_pes_2_in_bits, %PENetwork_6.io_to_pes_3_in_valid, %PENetwork_6.io_to_pes_3_in_bits, %PENetwork_6.io_to_pes_4_in_valid, %PENetwork_6.io_to_pes_4_in_bits, %PENetwork_6.io_to_pes_5_in_valid, %PENetwork_6.io_to_pes_5_in_bits, %PENetwork_6.io_to_pes_6_in_valid, %PENetwork_6.io_to_pes_6_in_bits, %PENetwork_6.io_to_pes_7_in_valid, %PENetwork_6.io_to_pes_7_in_bits, %PENetwork_6.io_to_mem_valid, %PENetwork_6.io_to_mem_bits = hw.instance "PENetwork_6" @PENetwork(io_to_pes_0_out_valid: %PE_48.io_data_0_out_valid: i1, io_to_pes_0_out_bits: %PE_48.io_data_0_out_bits: i16, io_to_pes_1_out_valid: %PE_49.io_data_0_out_valid: i1, io_to_pes_1_out_bits: %PE_49.io_data_0_out_bits: i16, io_to_pes_2_out_valid: %PE_50.io_data_0_out_valid: i1, io_to_pes_2_out_bits: %PE_50.io_data_0_out_bits: i16, io_to_pes_3_out_valid: %PE_51.io_data_0_out_valid: i1, io_to_pes_3_out_bits: %PE_51.io_data_0_out_bits: i16, io_to_pes_4_out_valid: %PE_52.io_data_0_out_valid: i1, io_to_pes_4_out_bits: %PE_52.io_data_0_out_bits: i16, io_to_pes_5_out_valid: %PE_53.io_data_0_out_valid: i1, io_to_pes_5_out_bits: %PE_53.io_data_0_out_bits: i16, io_to_pes_6_out_valid: %PE_54.io_data_0_out_valid: i1, io_to_pes_6_out_bits: %PE_54.io_data_0_out_bits: i16, io_to_pes_7_out_valid: %PE_55.io_data_0_out_valid: i1, io_to_pes_7_out_bits: %PE_55.io_data_0_out_bits: i16) -> (io_to_pes_1_in_valid: i1, io_to_pes_1_in_bits: i16, io_to_pes_2_in_valid: i1, io_to_pes_2_in_bits: i16, io_to_pes_3_in_valid: i1, io_to_pes_3_in_bits: i16, io_to_pes_4_in_valid: i1, io_to_pes_4_in_bits: i16, io_to_pes_5_in_valid: i1, io_to_pes_5_in_bits: i16, io_to_pes_6_in_valid: i1, io_to_pes_6_in_bits: i16, io_to_pes_7_in_valid: i1, io_to_pes_7_in_bits: i16, io_to_mem_valid: i1, io_to_mem_bits: i16)
    %PENetwork_7.io_to_pes_1_in_valid, %PENetwork_7.io_to_pes_1_in_bits, %PENetwork_7.io_to_pes_2_in_valid, %PENetwork_7.io_to_pes_2_in_bits, %PENetwork_7.io_to_pes_3_in_valid, %PENetwork_7.io_to_pes_3_in_bits, %PENetwork_7.io_to_pes_4_in_valid, %PENetwork_7.io_to_pes_4_in_bits, %PENetwork_7.io_to_pes_5_in_valid, %PENetwork_7.io_to_pes_5_in_bits, %PENetwork_7.io_to_pes_6_in_valid, %PENetwork_7.io_to_pes_6_in_bits, %PENetwork_7.io_to_pes_7_in_valid, %PENetwork_7.io_to_pes_7_in_bits, %PENetwork_7.io_to_mem_valid, %PENetwork_7.io_to_mem_bits = hw.instance "PENetwork_7" @PENetwork(io_to_pes_0_out_valid: %PE_56.io_data_0_out_valid: i1, io_to_pes_0_out_bits: %PE_56.io_data_0_out_bits: i16, io_to_pes_1_out_valid: %PE_57.io_data_0_out_valid: i1, io_to_pes_1_out_bits: %PE_57.io_data_0_out_bits: i16, io_to_pes_2_out_valid: %PE_58.io_data_0_out_valid: i1, io_to_pes_2_out_bits: %PE_58.io_data_0_out_bits: i16, io_to_pes_3_out_valid: %PE_59.io_data_0_out_valid: i1, io_to_pes_3_out_bits: %PE_59.io_data_0_out_bits: i16, io_to_pes_4_out_valid: %PE_60.io_data_0_out_valid: i1, io_to_pes_4_out_bits: %PE_60.io_data_0_out_bits: i16, io_to_pes_5_out_valid: %PE_61.io_data_0_out_valid: i1, io_to_pes_5_out_bits: %PE_61.io_data_0_out_bits: i16, io_to_pes_6_out_valid: %PE_62.io_data_0_out_valid: i1, io_to_pes_6_out_bits: %PE_62.io_data_0_out_bits: i16, io_to_pes_7_out_valid: %PE_63.io_data_0_out_valid: i1, io_to_pes_7_out_bits: %PE_63.io_data_0_out_bits: i16) -> (io_to_pes_1_in_valid: i1, io_to_pes_1_in_bits: i16, io_to_pes_2_in_valid: i1, io_to_pes_2_in_bits: i16, io_to_pes_3_in_valid: i1, io_to_pes_3_in_bits: i16, io_to_pes_4_in_valid: i1, io_to_pes_4_in_bits: i16, io_to_pes_5_in_valid: i1, io_to_pes_5_in_bits: i16, io_to_pes_6_in_valid: i1, io_to_pes_6_in_bits: i16, io_to_pes_7_in_valid: i1, io_to_pes_7_in_bits: i16, io_to_mem_valid: i1, io_to_mem_bits: i16)
    %PENetwork_8.io_to_pes_0_in_bits, %PENetwork_8.io_to_pes_1_in_bits, %PENetwork_8.io_to_pes_2_in_bits, %PENetwork_8.io_to_pes_3_in_bits, %PENetwork_8.io_to_pes_4_in_bits, %PENetwork_8.io_to_pes_5_in_bits, %PENetwork_8.io_to_pes_6_in_bits, %PENetwork_8.io_to_pes_7_in_bits = hw.instance "PENetwork_8" @PENetwork_8(io_to_pes_0_out_bits: %PE.io_data_1_out_bits: i16, io_to_pes_1_out_bits: %PE_1.io_data_1_out_bits: i16, io_to_pes_2_out_bits: %PE_2.io_data_1_out_bits: i16, io_to_pes_3_out_bits: %PE_3.io_data_1_out_bits: i16, io_to_pes_4_out_bits: %PE_4.io_data_1_out_bits: i16, io_to_pes_5_out_bits: %PE_5.io_data_1_out_bits: i16, io_to_pes_6_out_bits: %PE_6.io_data_1_out_bits: i16, io_to_mem_bits: %MemController_8.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_9.io_to_pes_0_in_bits, %PENetwork_9.io_to_pes_1_in_bits, %PENetwork_9.io_to_pes_2_in_bits, %PENetwork_9.io_to_pes_3_in_bits, %PENetwork_9.io_to_pes_4_in_bits, %PENetwork_9.io_to_pes_5_in_bits, %PENetwork_9.io_to_pes_6_in_bits, %PENetwork_9.io_to_pes_7_in_bits = hw.instance "PENetwork_9" @PENetwork_8(io_to_pes_0_out_bits: %PE_8.io_data_1_out_bits: i16, io_to_pes_1_out_bits: %PE_9.io_data_1_out_bits: i16, io_to_pes_2_out_bits: %PE_10.io_data_1_out_bits: i16, io_to_pes_3_out_bits: %PE_11.io_data_1_out_bits: i16, io_to_pes_4_out_bits: %PE_12.io_data_1_out_bits: i16, io_to_pes_5_out_bits: %PE_13.io_data_1_out_bits: i16, io_to_pes_6_out_bits: %PE_14.io_data_1_out_bits: i16, io_to_mem_bits: %MemController_9.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_10.io_to_pes_0_in_bits, %PENetwork_10.io_to_pes_1_in_bits, %PENetwork_10.io_to_pes_2_in_bits, %PENetwork_10.io_to_pes_3_in_bits, %PENetwork_10.io_to_pes_4_in_bits, %PENetwork_10.io_to_pes_5_in_bits, %PENetwork_10.io_to_pes_6_in_bits, %PENetwork_10.io_to_pes_7_in_bits = hw.instance "PENetwork_10" @PENetwork_8(io_to_pes_0_out_bits: %PE_16.io_data_1_out_bits: i16, io_to_pes_1_out_bits: %PE_17.io_data_1_out_bits: i16, io_to_pes_2_out_bits: %PE_18.io_data_1_out_bits: i16, io_to_pes_3_out_bits: %PE_19.io_data_1_out_bits: i16, io_to_pes_4_out_bits: %PE_20.io_data_1_out_bits: i16, io_to_pes_5_out_bits: %PE_21.io_data_1_out_bits: i16, io_to_pes_6_out_bits: %PE_22.io_data_1_out_bits: i16, io_to_mem_bits: %MemController_10.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_11.io_to_pes_0_in_bits, %PENetwork_11.io_to_pes_1_in_bits, %PENetwork_11.io_to_pes_2_in_bits, %PENetwork_11.io_to_pes_3_in_bits, %PENetwork_11.io_to_pes_4_in_bits, %PENetwork_11.io_to_pes_5_in_bits, %PENetwork_11.io_to_pes_6_in_bits, %PENetwork_11.io_to_pes_7_in_bits = hw.instance "PENetwork_11" @PENetwork_8(io_to_pes_0_out_bits: %PE_24.io_data_1_out_bits: i16, io_to_pes_1_out_bits: %PE_25.io_data_1_out_bits: i16, io_to_pes_2_out_bits: %PE_26.io_data_1_out_bits: i16, io_to_pes_3_out_bits: %PE_27.io_data_1_out_bits: i16, io_to_pes_4_out_bits: %PE_28.io_data_1_out_bits: i16, io_to_pes_5_out_bits: %PE_29.io_data_1_out_bits: i16, io_to_pes_6_out_bits: %PE_30.io_data_1_out_bits: i16, io_to_mem_bits: %MemController_11.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_12.io_to_pes_0_in_bits, %PENetwork_12.io_to_pes_1_in_bits, %PENetwork_12.io_to_pes_2_in_bits, %PENetwork_12.io_to_pes_3_in_bits, %PENetwork_12.io_to_pes_4_in_bits, %PENetwork_12.io_to_pes_5_in_bits, %PENetwork_12.io_to_pes_6_in_bits, %PENetwork_12.io_to_pes_7_in_bits = hw.instance "PENetwork_12" @PENetwork_8(io_to_pes_0_out_bits: %PE_32.io_data_1_out_bits: i16, io_to_pes_1_out_bits: %PE_33.io_data_1_out_bits: i16, io_to_pes_2_out_bits: %PE_34.io_data_1_out_bits: i16, io_to_pes_3_out_bits: %PE_35.io_data_1_out_bits: i16, io_to_pes_4_out_bits: %PE_36.io_data_1_out_bits: i16, io_to_pes_5_out_bits: %PE_37.io_data_1_out_bits: i16, io_to_pes_6_out_bits: %PE_38.io_data_1_out_bits: i16, io_to_mem_bits: %MemController_12.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_13.io_to_pes_0_in_bits, %PENetwork_13.io_to_pes_1_in_bits, %PENetwork_13.io_to_pes_2_in_bits, %PENetwork_13.io_to_pes_3_in_bits, %PENetwork_13.io_to_pes_4_in_bits, %PENetwork_13.io_to_pes_5_in_bits, %PENetwork_13.io_to_pes_6_in_bits, %PENetwork_13.io_to_pes_7_in_bits = hw.instance "PENetwork_13" @PENetwork_8(io_to_pes_0_out_bits: %PE_40.io_data_1_out_bits: i16, io_to_pes_1_out_bits: %PE_41.io_data_1_out_bits: i16, io_to_pes_2_out_bits: %PE_42.io_data_1_out_bits: i16, io_to_pes_3_out_bits: %PE_43.io_data_1_out_bits: i16, io_to_pes_4_out_bits: %PE_44.io_data_1_out_bits: i16, io_to_pes_5_out_bits: %PE_45.io_data_1_out_bits: i16, io_to_pes_6_out_bits: %PE_46.io_data_1_out_bits: i16, io_to_mem_bits: %MemController_13.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_14.io_to_pes_0_in_bits, %PENetwork_14.io_to_pes_1_in_bits, %PENetwork_14.io_to_pes_2_in_bits, %PENetwork_14.io_to_pes_3_in_bits, %PENetwork_14.io_to_pes_4_in_bits, %PENetwork_14.io_to_pes_5_in_bits, %PENetwork_14.io_to_pes_6_in_bits, %PENetwork_14.io_to_pes_7_in_bits = hw.instance "PENetwork_14" @PENetwork_8(io_to_pes_0_out_bits: %PE_48.io_data_1_out_bits: i16, io_to_pes_1_out_bits: %PE_49.io_data_1_out_bits: i16, io_to_pes_2_out_bits: %PE_50.io_data_1_out_bits: i16, io_to_pes_3_out_bits: %PE_51.io_data_1_out_bits: i16, io_to_pes_4_out_bits: %PE_52.io_data_1_out_bits: i16, io_to_pes_5_out_bits: %PE_53.io_data_1_out_bits: i16, io_to_pes_6_out_bits: %PE_54.io_data_1_out_bits: i16, io_to_mem_bits: %MemController_14.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_15.io_to_pes_0_in_bits, %PENetwork_15.io_to_pes_1_in_bits, %PENetwork_15.io_to_pes_2_in_bits, %PENetwork_15.io_to_pes_3_in_bits, %PENetwork_15.io_to_pes_4_in_bits, %PENetwork_15.io_to_pes_5_in_bits, %PENetwork_15.io_to_pes_6_in_bits, %PENetwork_15.io_to_pes_7_in_bits = hw.instance "PENetwork_15" @PENetwork_8(io_to_pes_0_out_bits: %PE_56.io_data_1_out_bits: i16, io_to_pes_1_out_bits: %PE_57.io_data_1_out_bits: i16, io_to_pes_2_out_bits: %PE_58.io_data_1_out_bits: i16, io_to_pes_3_out_bits: %PE_59.io_data_1_out_bits: i16, io_to_pes_4_out_bits: %PE_60.io_data_1_out_bits: i16, io_to_pes_5_out_bits: %PE_61.io_data_1_out_bits: i16, io_to_pes_6_out_bits: %PE_62.io_data_1_out_bits: i16, io_to_mem_bits: %MemController_15.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_16.io_to_pes_0_in_bits, %PENetwork_16.io_to_pes_1_in_bits, %PENetwork_16.io_to_pes_2_in_bits, %PENetwork_16.io_to_pes_3_in_bits, %PENetwork_16.io_to_pes_4_in_bits, %PENetwork_16.io_to_pes_5_in_bits, %PENetwork_16.io_to_pes_6_in_bits, %PENetwork_16.io_to_pes_7_in_bits = hw.instance "PENetwork_16" @PENetwork_8(io_to_pes_0_out_bits: %PE.io_data_2_out_bits: i16, io_to_pes_1_out_bits: %PE_8.io_data_2_out_bits: i16, io_to_pes_2_out_bits: %PE_16.io_data_2_out_bits: i16, io_to_pes_3_out_bits: %PE_24.io_data_2_out_bits: i16, io_to_pes_4_out_bits: %PE_32.io_data_2_out_bits: i16, io_to_pes_5_out_bits: %PE_40.io_data_2_out_bits: i16, io_to_pes_6_out_bits: %PE_48.io_data_2_out_bits: i16, io_to_mem_bits: %MemController_16.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_17.io_to_pes_0_in_bits, %PENetwork_17.io_to_pes_1_in_bits, %PENetwork_17.io_to_pes_2_in_bits, %PENetwork_17.io_to_pes_3_in_bits, %PENetwork_17.io_to_pes_4_in_bits, %PENetwork_17.io_to_pes_5_in_bits, %PENetwork_17.io_to_pes_6_in_bits, %PENetwork_17.io_to_pes_7_in_bits = hw.instance "PENetwork_17" @PENetwork_8(io_to_pes_0_out_bits: %PE_1.io_data_2_out_bits: i16, io_to_pes_1_out_bits: %PE_9.io_data_2_out_bits: i16, io_to_pes_2_out_bits: %PE_17.io_data_2_out_bits: i16, io_to_pes_3_out_bits: %PE_25.io_data_2_out_bits: i16, io_to_pes_4_out_bits: %PE_33.io_data_2_out_bits: i16, io_to_pes_5_out_bits: %PE_41.io_data_2_out_bits: i16, io_to_pes_6_out_bits: %PE_49.io_data_2_out_bits: i16, io_to_mem_bits: %MemController_17.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_18.io_to_pes_0_in_bits, %PENetwork_18.io_to_pes_1_in_bits, %PENetwork_18.io_to_pes_2_in_bits, %PENetwork_18.io_to_pes_3_in_bits, %PENetwork_18.io_to_pes_4_in_bits, %PENetwork_18.io_to_pes_5_in_bits, %PENetwork_18.io_to_pes_6_in_bits, %PENetwork_18.io_to_pes_7_in_bits = hw.instance "PENetwork_18" @PENetwork_8(io_to_pes_0_out_bits: %PE_2.io_data_2_out_bits: i16, io_to_pes_1_out_bits: %PE_10.io_data_2_out_bits: i16, io_to_pes_2_out_bits: %PE_18.io_data_2_out_bits: i16, io_to_pes_3_out_bits: %PE_26.io_data_2_out_bits: i16, io_to_pes_4_out_bits: %PE_34.io_data_2_out_bits: i16, io_to_pes_5_out_bits: %PE_42.io_data_2_out_bits: i16, io_to_pes_6_out_bits: %PE_50.io_data_2_out_bits: i16, io_to_mem_bits: %MemController_18.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_19.io_to_pes_0_in_bits, %PENetwork_19.io_to_pes_1_in_bits, %PENetwork_19.io_to_pes_2_in_bits, %PENetwork_19.io_to_pes_3_in_bits, %PENetwork_19.io_to_pes_4_in_bits, %PENetwork_19.io_to_pes_5_in_bits, %PENetwork_19.io_to_pes_6_in_bits, %PENetwork_19.io_to_pes_7_in_bits = hw.instance "PENetwork_19" @PENetwork_8(io_to_pes_0_out_bits: %PE_3.io_data_2_out_bits: i16, io_to_pes_1_out_bits: %PE_11.io_data_2_out_bits: i16, io_to_pes_2_out_bits: %PE_19.io_data_2_out_bits: i16, io_to_pes_3_out_bits: %PE_27.io_data_2_out_bits: i16, io_to_pes_4_out_bits: %PE_35.io_data_2_out_bits: i16, io_to_pes_5_out_bits: %PE_43.io_data_2_out_bits: i16, io_to_pes_6_out_bits: %PE_51.io_data_2_out_bits: i16, io_to_mem_bits: %MemController_19.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_20.io_to_pes_0_in_bits, %PENetwork_20.io_to_pes_1_in_bits, %PENetwork_20.io_to_pes_2_in_bits, %PENetwork_20.io_to_pes_3_in_bits, %PENetwork_20.io_to_pes_4_in_bits, %PENetwork_20.io_to_pes_5_in_bits, %PENetwork_20.io_to_pes_6_in_bits, %PENetwork_20.io_to_pes_7_in_bits = hw.instance "PENetwork_20" @PENetwork_8(io_to_pes_0_out_bits: %PE_4.io_data_2_out_bits: i16, io_to_pes_1_out_bits: %PE_12.io_data_2_out_bits: i16, io_to_pes_2_out_bits: %PE_20.io_data_2_out_bits: i16, io_to_pes_3_out_bits: %PE_28.io_data_2_out_bits: i16, io_to_pes_4_out_bits: %PE_36.io_data_2_out_bits: i16, io_to_pes_5_out_bits: %PE_44.io_data_2_out_bits: i16, io_to_pes_6_out_bits: %PE_52.io_data_2_out_bits: i16, io_to_mem_bits: %MemController_20.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_21.io_to_pes_0_in_bits, %PENetwork_21.io_to_pes_1_in_bits, %PENetwork_21.io_to_pes_2_in_bits, %PENetwork_21.io_to_pes_3_in_bits, %PENetwork_21.io_to_pes_4_in_bits, %PENetwork_21.io_to_pes_5_in_bits, %PENetwork_21.io_to_pes_6_in_bits, %PENetwork_21.io_to_pes_7_in_bits = hw.instance "PENetwork_21" @PENetwork_8(io_to_pes_0_out_bits: %PE_5.io_data_2_out_bits: i16, io_to_pes_1_out_bits: %PE_13.io_data_2_out_bits: i16, io_to_pes_2_out_bits: %PE_21.io_data_2_out_bits: i16, io_to_pes_3_out_bits: %PE_29.io_data_2_out_bits: i16, io_to_pes_4_out_bits: %PE_37.io_data_2_out_bits: i16, io_to_pes_5_out_bits: %PE_45.io_data_2_out_bits: i16, io_to_pes_6_out_bits: %PE_53.io_data_2_out_bits: i16, io_to_mem_bits: %MemController_21.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_22.io_to_pes_0_in_bits, %PENetwork_22.io_to_pes_1_in_bits, %PENetwork_22.io_to_pes_2_in_bits, %PENetwork_22.io_to_pes_3_in_bits, %PENetwork_22.io_to_pes_4_in_bits, %PENetwork_22.io_to_pes_5_in_bits, %PENetwork_22.io_to_pes_6_in_bits, %PENetwork_22.io_to_pes_7_in_bits = hw.instance "PENetwork_22" @PENetwork_8(io_to_pes_0_out_bits: %PE_6.io_data_2_out_bits: i16, io_to_pes_1_out_bits: %PE_14.io_data_2_out_bits: i16, io_to_pes_2_out_bits: %PE_22.io_data_2_out_bits: i16, io_to_pes_3_out_bits: %PE_30.io_data_2_out_bits: i16, io_to_pes_4_out_bits: %PE_38.io_data_2_out_bits: i16, io_to_pes_5_out_bits: %PE_46.io_data_2_out_bits: i16, io_to_pes_6_out_bits: %PE_54.io_data_2_out_bits: i16, io_to_mem_bits: %MemController_22.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %PENetwork_23.io_to_pes_0_in_bits, %PENetwork_23.io_to_pes_1_in_bits, %PENetwork_23.io_to_pes_2_in_bits, %PENetwork_23.io_to_pes_3_in_bits, %PENetwork_23.io_to_pes_4_in_bits, %PENetwork_23.io_to_pes_5_in_bits, %PENetwork_23.io_to_pes_6_in_bits, %PENetwork_23.io_to_pes_7_in_bits = hw.instance "PENetwork_23" @PENetwork_8(io_to_pes_0_out_bits: %PE_7.io_data_2_out_bits: i16, io_to_pes_1_out_bits: %PE_15.io_data_2_out_bits: i16, io_to_pes_2_out_bits: %PE_23.io_data_2_out_bits: i16, io_to_pes_3_out_bits: %PE_31.io_data_2_out_bits: i16, io_to_pes_4_out_bits: %PE_39.io_data_2_out_bits: i16, io_to_pes_5_out_bits: %PE_47.io_data_2_out_bits: i16, io_to_pes_6_out_bits: %PE_55.io_data_2_out_bits: i16, io_to_mem_bits: %MemController_23.io_rd_data_bits: i16) -> (io_to_pes_0_in_bits: i16, io_to_pes_1_in_bits: i16, io_to_pes_2_in_bits: i16, io_to_pes_3_in_bits: i16, io_to_pes_4_in_bits: i16, io_to_pes_5_in_bits: i16, io_to_pes_6_in_bits: i16, io_to_pes_7_in_bits: i16)
    %0 = comb.icmp bin eq %MultiDimTime.io_index_1, %c1_i18 {sv.namehint = "_T_1"} : i18
    %shiftreg_0 = seq.firreg %0 clock %clock reset sync %reset, %false : i1
    %shiftreg_1 = seq.firreg %shiftreg_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_2 = seq.firreg %shiftreg_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_3 = seq.firreg %shiftreg_2 clock %clock reset sync %reset, %false : i1
    %1 = comb.icmp bin eq %MultiDimTime.io_index_1, %c2_i18 {sv.namehint = "_T_17"} : i18
    %shiftreg_1_0 = seq.firreg %1 clock %clock reset sync %reset, %false : i1
    %shiftreg_1_1 = seq.firreg %shiftreg_1_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_1_2 = seq.firreg %shiftreg_1_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_1_3 = seq.firreg %shiftreg_1_2 clock %clock reset sync %reset, %false : i1
    %2 = comb.icmp bin eq %MultiDimTime.io_index_1, %c3_i18 {sv.namehint = "_T_33"} : i18
    %shiftreg_2_0 = seq.firreg %2 clock %clock reset sync %reset, %false : i1
    %shiftreg_2_1 = seq.firreg %shiftreg_2_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_2_2 = seq.firreg %shiftreg_2_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_2_3 = seq.firreg %shiftreg_2_2 clock %clock reset sync %reset, %false : i1
    %3 = comb.icmp bin eq %MultiDimTime.io_index_1, %c4_i18 {sv.namehint = "_T_49"} : i18
    %shiftreg_3_0 = seq.firreg %3 clock %clock reset sync %reset, %false : i1
    %shiftreg_3_1 = seq.firreg %shiftreg_3_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_3_2 = seq.firreg %shiftreg_3_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_3_3 = seq.firreg %shiftreg_3_2 clock %clock reset sync %reset, %false : i1
    %4 = comb.icmp bin eq %MultiDimTime.io_index_1, %c5_i18 {sv.namehint = "_T_65"} : i18
    %shiftreg_4_0 = seq.firreg %4 clock %clock reset sync %reset, %false : i1
    %shiftreg_4_1 = seq.firreg %shiftreg_4_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_4_2 = seq.firreg %shiftreg_4_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_4_3 = seq.firreg %shiftreg_4_2 clock %clock reset sync %reset, %false : i1
    %5 = comb.icmp bin eq %MultiDimTime.io_index_1, %c6_i18 {sv.namehint = "_T_81"} : i18
    %shiftreg_5_0 = seq.firreg %5 clock %clock reset sync %reset, %false : i1
    %shiftreg_5_1 = seq.firreg %shiftreg_5_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_5_2 = seq.firreg %shiftreg_5_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_5_3 = seq.firreg %shiftreg_5_2 clock %clock reset sync %reset, %false : i1
    %6 = comb.icmp bin eq %MultiDimTime.io_index_1, %c7_i18 {sv.namehint = "_T_97"} : i18
    %shiftreg_6_0 = seq.firreg %6 clock %clock reset sync %reset, %false : i1
    %shiftreg_6_1 = seq.firreg %shiftreg_6_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_6_2 = seq.firreg %shiftreg_6_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_6_3 = seq.firreg %shiftreg_6_2 clock %clock reset sync %reset, %false : i1
    %7 = comb.icmp bin eq %MultiDimTime.io_index_1, %c8_i18 {sv.namehint = "_T_113"} : i18
    %shiftreg_7_0 = seq.firreg %7 clock %clock reset sync %reset, %false : i1
    %shiftreg_7_1 = seq.firreg %shiftreg_7_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_7_2 = seq.firreg %shiftreg_7_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_7_3 = seq.firreg %shiftreg_7_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_8_0 = seq.firreg %1 clock %clock reset sync %reset, %false : i1
    %shiftreg_8_1 = seq.firreg %shiftreg_8_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_8_2 = seq.firreg %shiftreg_8_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_8_3 = seq.firreg %shiftreg_8_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_9_0 = seq.firreg %2 clock %clock reset sync %reset, %false : i1
    %shiftreg_9_1 = seq.firreg %shiftreg_9_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_9_2 = seq.firreg %shiftreg_9_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_9_3 = seq.firreg %shiftreg_9_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_10_0 = seq.firreg %3 clock %clock reset sync %reset, %false : i1
    %shiftreg_10_1 = seq.firreg %shiftreg_10_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_10_2 = seq.firreg %shiftreg_10_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_10_3 = seq.firreg %shiftreg_10_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_11_0 = seq.firreg %4 clock %clock reset sync %reset, %false : i1
    %shiftreg_11_1 = seq.firreg %shiftreg_11_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_11_2 = seq.firreg %shiftreg_11_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_11_3 = seq.firreg %shiftreg_11_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_12_0 = seq.firreg %5 clock %clock reset sync %reset, %false : i1
    %shiftreg_12_1 = seq.firreg %shiftreg_12_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_12_2 = seq.firreg %shiftreg_12_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_12_3 = seq.firreg %shiftreg_12_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_13_0 = seq.firreg %6 clock %clock reset sync %reset, %false : i1
    %shiftreg_13_1 = seq.firreg %shiftreg_13_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_13_2 = seq.firreg %shiftreg_13_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_13_3 = seq.firreg %shiftreg_13_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_14_0 = seq.firreg %7 clock %clock reset sync %reset, %false : i1
    %shiftreg_14_1 = seq.firreg %shiftreg_14_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_14_2 = seq.firreg %shiftreg_14_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_14_3 = seq.firreg %shiftreg_14_2 clock %clock reset sync %reset, %false : i1
    %8 = comb.icmp bin eq %MultiDimTime.io_index_1, %c9_i18 {sv.namehint = "_T_115"} : i18
    %shiftreg_15_0 = seq.firreg %8 clock %clock reset sync %reset, %false : i1
    %shiftreg_15_1 = seq.firreg %shiftreg_15_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_15_2 = seq.firreg %shiftreg_15_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_15_3 = seq.firreg %shiftreg_15_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_16_0 = seq.firreg %2 clock %clock reset sync %reset, %false : i1
    %shiftreg_16_1 = seq.firreg %shiftreg_16_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_16_2 = seq.firreg %shiftreg_16_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_16_3 = seq.firreg %shiftreg_16_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_17_0 = seq.firreg %3 clock %clock reset sync %reset, %false : i1
    %shiftreg_17_1 = seq.firreg %shiftreg_17_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_17_2 = seq.firreg %shiftreg_17_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_17_3 = seq.firreg %shiftreg_17_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_18_0 = seq.firreg %4 clock %clock reset sync %reset, %false : i1
    %shiftreg_18_1 = seq.firreg %shiftreg_18_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_18_2 = seq.firreg %shiftreg_18_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_18_3 = seq.firreg %shiftreg_18_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_19_0 = seq.firreg %5 clock %clock reset sync %reset, %false : i1
    %shiftreg_19_1 = seq.firreg %shiftreg_19_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_19_2 = seq.firreg %shiftreg_19_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_19_3 = seq.firreg %shiftreg_19_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_20_0 = seq.firreg %6 clock %clock reset sync %reset, %false : i1
    %shiftreg_20_1 = seq.firreg %shiftreg_20_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_20_2 = seq.firreg %shiftreg_20_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_20_3 = seq.firreg %shiftreg_20_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_21_0 = seq.firreg %7 clock %clock reset sync %reset, %false : i1
    %shiftreg_21_1 = seq.firreg %shiftreg_21_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_21_2 = seq.firreg %shiftreg_21_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_21_3 = seq.firreg %shiftreg_21_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_22_0 = seq.firreg %8 clock %clock reset sync %reset, %false : i1
    %shiftreg_22_1 = seq.firreg %shiftreg_22_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_22_2 = seq.firreg %shiftreg_22_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_22_3 = seq.firreg %shiftreg_22_2 clock %clock reset sync %reset, %false : i1
    %9 = comb.icmp bin eq %MultiDimTime.io_index_1, %c10_i18 {sv.namehint = "_T_117"} : i18
    %shiftreg_23_0 = seq.firreg %9 clock %clock reset sync %reset, %false : i1
    %shiftreg_23_1 = seq.firreg %shiftreg_23_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_23_2 = seq.firreg %shiftreg_23_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_23_3 = seq.firreg %shiftreg_23_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_24_0 = seq.firreg %3 clock %clock reset sync %reset, %false : i1
    %shiftreg_24_1 = seq.firreg %shiftreg_24_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_24_2 = seq.firreg %shiftreg_24_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_24_3 = seq.firreg %shiftreg_24_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_25_0 = seq.firreg %4 clock %clock reset sync %reset, %false : i1
    %shiftreg_25_1 = seq.firreg %shiftreg_25_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_25_2 = seq.firreg %shiftreg_25_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_25_3 = seq.firreg %shiftreg_25_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_26_0 = seq.firreg %5 clock %clock reset sync %reset, %false : i1
    %shiftreg_26_1 = seq.firreg %shiftreg_26_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_26_2 = seq.firreg %shiftreg_26_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_26_3 = seq.firreg %shiftreg_26_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_27_0 = seq.firreg %6 clock %clock reset sync %reset, %false : i1
    %shiftreg_27_1 = seq.firreg %shiftreg_27_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_27_2 = seq.firreg %shiftreg_27_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_27_3 = seq.firreg %shiftreg_27_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_28_0 = seq.firreg %7 clock %clock reset sync %reset, %false : i1
    %shiftreg_28_1 = seq.firreg %shiftreg_28_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_28_2 = seq.firreg %shiftreg_28_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_28_3 = seq.firreg %shiftreg_28_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_29_0 = seq.firreg %8 clock %clock reset sync %reset, %false : i1
    %shiftreg_29_1 = seq.firreg %shiftreg_29_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_29_2 = seq.firreg %shiftreg_29_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_29_3 = seq.firreg %shiftreg_29_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_30_0 = seq.firreg %9 clock %clock reset sync %reset, %false : i1
    %shiftreg_30_1 = seq.firreg %shiftreg_30_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_30_2 = seq.firreg %shiftreg_30_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_30_3 = seq.firreg %shiftreg_30_2 clock %clock reset sync %reset, %false : i1
    %10 = comb.icmp bin eq %MultiDimTime.io_index_1, %c11_i18 {sv.namehint = "_T_119"} : i18
    %shiftreg_31_0 = seq.firreg %10 clock %clock reset sync %reset, %false : i1
    %shiftreg_31_1 = seq.firreg %shiftreg_31_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_31_2 = seq.firreg %shiftreg_31_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_31_3 = seq.firreg %shiftreg_31_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_32_0 = seq.firreg %4 clock %clock reset sync %reset, %false : i1
    %shiftreg_32_1 = seq.firreg %shiftreg_32_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_32_2 = seq.firreg %shiftreg_32_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_32_3 = seq.firreg %shiftreg_32_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_33_0 = seq.firreg %5 clock %clock reset sync %reset, %false : i1
    %shiftreg_33_1 = seq.firreg %shiftreg_33_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_33_2 = seq.firreg %shiftreg_33_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_33_3 = seq.firreg %shiftreg_33_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_34_0 = seq.firreg %6 clock %clock reset sync %reset, %false : i1
    %shiftreg_34_1 = seq.firreg %shiftreg_34_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_34_2 = seq.firreg %shiftreg_34_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_34_3 = seq.firreg %shiftreg_34_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_35_0 = seq.firreg %7 clock %clock reset sync %reset, %false : i1
    %shiftreg_35_1 = seq.firreg %shiftreg_35_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_35_2 = seq.firreg %shiftreg_35_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_35_3 = seq.firreg %shiftreg_35_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_36_0 = seq.firreg %8 clock %clock reset sync %reset, %false : i1
    %shiftreg_36_1 = seq.firreg %shiftreg_36_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_36_2 = seq.firreg %shiftreg_36_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_36_3 = seq.firreg %shiftreg_36_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_37_0 = seq.firreg %9 clock %clock reset sync %reset, %false : i1
    %shiftreg_37_1 = seq.firreg %shiftreg_37_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_37_2 = seq.firreg %shiftreg_37_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_37_3 = seq.firreg %shiftreg_37_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_38_0 = seq.firreg %10 clock %clock reset sync %reset, %false : i1
    %shiftreg_38_1 = seq.firreg %shiftreg_38_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_38_2 = seq.firreg %shiftreg_38_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_38_3 = seq.firreg %shiftreg_38_2 clock %clock reset sync %reset, %false : i1
    %11 = comb.icmp bin eq %MultiDimTime.io_index_1, %c12_i18 {sv.namehint = "_T_121"} : i18
    %shiftreg_39_0 = seq.firreg %11 clock %clock reset sync %reset, %false : i1
    %shiftreg_39_1 = seq.firreg %shiftreg_39_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_39_2 = seq.firreg %shiftreg_39_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_39_3 = seq.firreg %shiftreg_39_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_40_0 = seq.firreg %5 clock %clock reset sync %reset, %false : i1
    %shiftreg_40_1 = seq.firreg %shiftreg_40_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_40_2 = seq.firreg %shiftreg_40_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_40_3 = seq.firreg %shiftreg_40_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_41_0 = seq.firreg %6 clock %clock reset sync %reset, %false : i1
    %shiftreg_41_1 = seq.firreg %shiftreg_41_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_41_2 = seq.firreg %shiftreg_41_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_41_3 = seq.firreg %shiftreg_41_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_42_0 = seq.firreg %7 clock %clock reset sync %reset, %false : i1
    %shiftreg_42_1 = seq.firreg %shiftreg_42_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_42_2 = seq.firreg %shiftreg_42_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_42_3 = seq.firreg %shiftreg_42_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_43_0 = seq.firreg %8 clock %clock reset sync %reset, %false : i1
    %shiftreg_43_1 = seq.firreg %shiftreg_43_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_43_2 = seq.firreg %shiftreg_43_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_43_3 = seq.firreg %shiftreg_43_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_44_0 = seq.firreg %9 clock %clock reset sync %reset, %false : i1
    %shiftreg_44_1 = seq.firreg %shiftreg_44_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_44_2 = seq.firreg %shiftreg_44_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_44_3 = seq.firreg %shiftreg_44_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_45_0 = seq.firreg %10 clock %clock reset sync %reset, %false : i1
    %shiftreg_45_1 = seq.firreg %shiftreg_45_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_45_2 = seq.firreg %shiftreg_45_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_45_3 = seq.firreg %shiftreg_45_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_46_0 = seq.firreg %11 clock %clock reset sync %reset, %false : i1
    %shiftreg_46_1 = seq.firreg %shiftreg_46_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_46_2 = seq.firreg %shiftreg_46_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_46_3 = seq.firreg %shiftreg_46_2 clock %clock reset sync %reset, %false : i1
    %12 = comb.icmp bin eq %MultiDimTime.io_index_1, %c13_i18 {sv.namehint = "_T_123"} : i18
    %shiftreg_47_0 = seq.firreg %12 clock %clock reset sync %reset, %false : i1
    %shiftreg_47_1 = seq.firreg %shiftreg_47_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_47_2 = seq.firreg %shiftreg_47_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_47_3 = seq.firreg %shiftreg_47_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_48_0 = seq.firreg %6 clock %clock reset sync %reset, %false : i1
    %shiftreg_48_1 = seq.firreg %shiftreg_48_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_48_2 = seq.firreg %shiftreg_48_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_48_3 = seq.firreg %shiftreg_48_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_49_0 = seq.firreg %7 clock %clock reset sync %reset, %false : i1
    %shiftreg_49_1 = seq.firreg %shiftreg_49_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_49_2 = seq.firreg %shiftreg_49_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_49_3 = seq.firreg %shiftreg_49_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_50_0 = seq.firreg %8 clock %clock reset sync %reset, %false : i1
    %shiftreg_50_1 = seq.firreg %shiftreg_50_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_50_2 = seq.firreg %shiftreg_50_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_50_3 = seq.firreg %shiftreg_50_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_51_0 = seq.firreg %9 clock %clock reset sync %reset, %false : i1
    %shiftreg_51_1 = seq.firreg %shiftreg_51_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_51_2 = seq.firreg %shiftreg_51_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_51_3 = seq.firreg %shiftreg_51_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_52_0 = seq.firreg %10 clock %clock reset sync %reset, %false : i1
    %shiftreg_52_1 = seq.firreg %shiftreg_52_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_52_2 = seq.firreg %shiftreg_52_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_52_3 = seq.firreg %shiftreg_52_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_53_0 = seq.firreg %11 clock %clock reset sync %reset, %false : i1
    %shiftreg_53_1 = seq.firreg %shiftreg_53_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_53_2 = seq.firreg %shiftreg_53_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_53_3 = seq.firreg %shiftreg_53_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_54_0 = seq.firreg %12 clock %clock reset sync %reset, %false : i1
    %shiftreg_54_1 = seq.firreg %shiftreg_54_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_54_2 = seq.firreg %shiftreg_54_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_54_3 = seq.firreg %shiftreg_54_2 clock %clock reset sync %reset, %false : i1
    %13 = comb.icmp bin eq %MultiDimTime.io_index_1, %c14_i18 {sv.namehint = "_T_125"} : i18
    %shiftreg_55_0 = seq.firreg %13 clock %clock reset sync %reset, %false : i1
    %shiftreg_55_1 = seq.firreg %shiftreg_55_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_55_2 = seq.firreg %shiftreg_55_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_55_3 = seq.firreg %shiftreg_55_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_56_0 = seq.firreg %7 clock %clock reset sync %reset, %false : i1
    %shiftreg_56_1 = seq.firreg %shiftreg_56_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_56_2 = seq.firreg %shiftreg_56_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_56_3 = seq.firreg %shiftreg_56_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_57_0 = seq.firreg %8 clock %clock reset sync %reset, %false : i1
    %shiftreg_57_1 = seq.firreg %shiftreg_57_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_57_2 = seq.firreg %shiftreg_57_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_57_3 = seq.firreg %shiftreg_57_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_58_0 = seq.firreg %9 clock %clock reset sync %reset, %false : i1
    %shiftreg_58_1 = seq.firreg %shiftreg_58_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_58_2 = seq.firreg %shiftreg_58_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_58_3 = seq.firreg %shiftreg_58_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_59_0 = seq.firreg %10 clock %clock reset sync %reset, %false : i1
    %shiftreg_59_1 = seq.firreg %shiftreg_59_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_59_2 = seq.firreg %shiftreg_59_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_59_3 = seq.firreg %shiftreg_59_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_60_0 = seq.firreg %11 clock %clock reset sync %reset, %false : i1
    %shiftreg_60_1 = seq.firreg %shiftreg_60_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_60_2 = seq.firreg %shiftreg_60_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_60_3 = seq.firreg %shiftreg_60_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_61_0 = seq.firreg %12 clock %clock reset sync %reset, %false : i1
    %shiftreg_61_1 = seq.firreg %shiftreg_61_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_61_2 = seq.firreg %shiftreg_61_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_61_3 = seq.firreg %shiftreg_61_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_62_0 = seq.firreg %13 clock %clock reset sync %reset, %false : i1
    %shiftreg_62_1 = seq.firreg %shiftreg_62_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_62_2 = seq.firreg %shiftreg_62_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_62_3 = seq.firreg %shiftreg_62_2 clock %clock reset sync %reset, %false : i1
    %14 = comb.icmp bin eq %MultiDimTime.io_index_1, %c15_i18 {sv.namehint = "_T_127"} : i18
    %shiftreg_63_0 = seq.firreg %14 clock %clock reset sync %reset, %false : i1
    %shiftreg_63_1 = seq.firreg %shiftreg_63_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_63_2 = seq.firreg %shiftreg_63_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_63_3 = seq.firreg %shiftreg_63_2 clock %clock reset sync %reset, %false : i1
    %MemController.io_rd_data_valid, %MemController.io_rd_data_bits = hw.instance "MemController" @MemController(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %io_out_valid: i1, io_wr_valid: %PENetwork.io_to_mem_valid: i1, io_wr_data_valid: %PENetwork.io_to_mem_valid: i1, io_wr_data_bits: %PENetwork.io_to_mem_bits: i16) -> (io_rd_data_valid: i1, io_rd_data_bits: i16)
    %MemController_1.io_rd_data_valid, %MemController_1.io_rd_data_bits = hw.instance "MemController_1" @MemController(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %io_out_valid: i1, io_wr_valid: %PENetwork_1.io_to_mem_valid: i1, io_wr_data_valid: %PENetwork_1.io_to_mem_valid: i1, io_wr_data_bits: %PENetwork_1.io_to_mem_bits: i16) -> (io_rd_data_valid: i1, io_rd_data_bits: i16)
    %MemController_2.io_rd_data_valid, %MemController_2.io_rd_data_bits = hw.instance "MemController_2" @MemController(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %io_out_valid: i1, io_wr_valid: %PENetwork_2.io_to_mem_valid: i1, io_wr_data_valid: %PENetwork_2.io_to_mem_valid: i1, io_wr_data_bits: %PENetwork_2.io_to_mem_bits: i16) -> (io_rd_data_valid: i1, io_rd_data_bits: i16)
    %MemController_3.io_rd_data_valid, %MemController_3.io_rd_data_bits = hw.instance "MemController_3" @MemController(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %io_out_valid: i1, io_wr_valid: %PENetwork_3.io_to_mem_valid: i1, io_wr_data_valid: %PENetwork_3.io_to_mem_valid: i1, io_wr_data_bits: %PENetwork_3.io_to_mem_bits: i16) -> (io_rd_data_valid: i1, io_rd_data_bits: i16)
    %MemController_4.io_rd_data_valid, %MemController_4.io_rd_data_bits = hw.instance "MemController_4" @MemController(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %io_out_valid: i1, io_wr_valid: %PENetwork_4.io_to_mem_valid: i1, io_wr_data_valid: %PENetwork_4.io_to_mem_valid: i1, io_wr_data_bits: %PENetwork_4.io_to_mem_bits: i16) -> (io_rd_data_valid: i1, io_rd_data_bits: i16)
    %MemController_5.io_rd_data_valid, %MemController_5.io_rd_data_bits = hw.instance "MemController_5" @MemController(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %io_out_valid: i1, io_wr_valid: %PENetwork_5.io_to_mem_valid: i1, io_wr_data_valid: %PENetwork_5.io_to_mem_valid: i1, io_wr_data_bits: %PENetwork_5.io_to_mem_bits: i16) -> (io_rd_data_valid: i1, io_rd_data_bits: i16)
    %MemController_6.io_rd_data_valid, %MemController_6.io_rd_data_bits = hw.instance "MemController_6" @MemController(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %io_out_valid: i1, io_wr_valid: %PENetwork_6.io_to_mem_valid: i1, io_wr_data_valid: %PENetwork_6.io_to_mem_valid: i1, io_wr_data_bits: %PENetwork_6.io_to_mem_bits: i16) -> (io_rd_data_valid: i1, io_rd_data_bits: i16)
    %MemController_7.io_rd_data_valid, %MemController_7.io_rd_data_bits = hw.instance "MemController_7" @MemController(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %io_out_valid: i1, io_wr_valid: %PENetwork_7.io_to_mem_valid: i1, io_wr_data_valid: %PENetwork_7.io_to_mem_valid: i1, io_wr_data_bits: %PENetwork_7.io_to_mem_bits: i16) -> (io_rd_data_valid: i1, io_rd_data_bits: i16)
    %MemController_8.io_rd_data_bits = hw.instance "MemController_8" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %io_exec_valid: i1, io_wr_valid: %io_data_1_in_0_valid: i1, io_wr_data_valid: %io_data_1_in_0_bits_valid: i1, io_wr_data_bits: %io_data_1_in_0_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_9.io_rd_data_bits = hw.instance "MemController_9" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_65_0: i1, io_wr_valid: %io_data_1_in_1_valid: i1, io_wr_data_valid: %io_data_1_in_1_bits_valid: i1, io_wr_data_bits: %io_data_1_in_1_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_10.io_rd_data_bits = hw.instance "MemController_10" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_65_1: i1, io_wr_valid: %io_data_1_in_2_valid: i1, io_wr_data_valid: %io_data_1_in_2_bits_valid: i1, io_wr_data_bits: %io_data_1_in_2_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_11.io_rd_data_bits = hw.instance "MemController_11" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_65_2: i1, io_wr_valid: %io_data_1_in_3_valid: i1, io_wr_data_valid: %io_data_1_in_3_bits_valid: i1, io_wr_data_bits: %io_data_1_in_3_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_12.io_rd_data_bits = hw.instance "MemController_12" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_65_3: i1, io_wr_valid: %io_data_1_in_4_valid: i1, io_wr_data_valid: %io_data_1_in_4_bits_valid: i1, io_wr_data_bits: %io_data_1_in_4_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_13.io_rd_data_bits = hw.instance "MemController_13" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_65_4: i1, io_wr_valid: %io_data_1_in_5_valid: i1, io_wr_data_valid: %io_data_1_in_5_bits_valid: i1, io_wr_data_bits: %io_data_1_in_5_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_14.io_rd_data_bits = hw.instance "MemController_14" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_65_5: i1, io_wr_valid: %io_data_1_in_6_valid: i1, io_wr_data_valid: %io_data_1_in_6_bits_valid: i1, io_wr_data_bits: %io_data_1_in_6_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_15.io_rd_data_bits = hw.instance "MemController_15" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_65_6: i1, io_wr_valid: %io_data_1_in_7_valid: i1, io_wr_data_valid: %io_data_1_in_7_bits_valid: i1, io_wr_data_bits: %io_data_1_in_7_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_16.io_rd_data_bits = hw.instance "MemController_16" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %io_exec_valid: i1, io_wr_valid: %io_data_2_in_0_valid: i1, io_wr_data_valid: %io_data_2_in_0_bits_valid: i1, io_wr_data_bits: %io_data_2_in_0_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_17.io_rd_data_bits = hw.instance "MemController_17" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_66_0: i1, io_wr_valid: %io_data_2_in_1_valid: i1, io_wr_data_valid: %io_data_2_in_1_bits_valid: i1, io_wr_data_bits: %io_data_2_in_1_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_18.io_rd_data_bits = hw.instance "MemController_18" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_66_1: i1, io_wr_valid: %io_data_2_in_2_valid: i1, io_wr_data_valid: %io_data_2_in_2_bits_valid: i1, io_wr_data_bits: %io_data_2_in_2_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_19.io_rd_data_bits = hw.instance "MemController_19" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_66_2: i1, io_wr_valid: %io_data_2_in_3_valid: i1, io_wr_data_valid: %io_data_2_in_3_bits_valid: i1, io_wr_data_bits: %io_data_2_in_3_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_20.io_rd_data_bits = hw.instance "MemController_20" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_66_3: i1, io_wr_valid: %io_data_2_in_4_valid: i1, io_wr_data_valid: %io_data_2_in_4_bits_valid: i1, io_wr_data_bits: %io_data_2_in_4_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_21.io_rd_data_bits = hw.instance "MemController_21" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_66_4: i1, io_wr_valid: %io_data_2_in_5_valid: i1, io_wr_data_valid: %io_data_2_in_5_bits_valid: i1, io_wr_data_bits: %io_data_2_in_5_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_22.io_rd_data_bits = hw.instance "MemController_22" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_66_5: i1, io_wr_valid: %io_data_2_in_6_valid: i1, io_wr_data_valid: %io_data_2_in_6_bits_valid: i1, io_wr_data_bits: %io_data_2_in_6_bits_bits: i16) -> (io_rd_data_bits: i16)
    %MemController_23.io_rd_data_bits = hw.instance "MemController_23" @MemController_8(clock: %clock: i1, reset: %reset: i1, io_rd_valid: %shiftreg_66_6: i1, io_wr_valid: %io_data_2_in_7_valid: i1, io_wr_data_valid: %io_data_2_in_7_bits_valid: i1, io_wr_data_bits: %io_data_2_in_7_bits_bits: i16) -> (io_rd_data_bits: i16)
    %shiftreg_65_0 = seq.firreg %io_exec_valid clock %clock reset sync %reset, %false : i1
    %shiftreg_65_1 = seq.firreg %shiftreg_65_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_65_2 = seq.firreg %shiftreg_65_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_65_3 = seq.firreg %shiftreg_65_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_65_4 = seq.firreg %shiftreg_65_3 clock %clock reset sync %reset, %false : i1
    %shiftreg_65_5 = seq.firreg %shiftreg_65_4 clock %clock reset sync %reset, %false : i1
    %shiftreg_65_6 = seq.firreg %shiftreg_65_5 clock %clock reset sync %reset, %false : i1
    %shiftreg_66_0 = seq.firreg %io_exec_valid clock %clock reset sync %reset, %false : i1
    %shiftreg_66_1 = seq.firreg %shiftreg_66_0 clock %clock reset sync %reset, %false : i1
    %shiftreg_66_2 = seq.firreg %shiftreg_66_1 clock %clock reset sync %reset, %false : i1
    %shiftreg_66_3 = seq.firreg %shiftreg_66_2 clock %clock reset sync %reset, %false : i1
    %shiftreg_66_4 = seq.firreg %shiftreg_66_3 clock %clock reset sync %reset, %false : i1
    %shiftreg_66_5 = seq.firreg %shiftreg_66_4 clock %clock reset sync %reset, %false : i1
    %shiftreg_66_6 = seq.firreg %shiftreg_66_5 clock %clock reset sync %reset, %false : i1
    hw.output %MemController.io_rd_data_valid, %MemController.io_rd_data_bits, %MemController_1.io_rd_data_valid, %MemController_1.io_rd_data_bits, %MemController_2.io_rd_data_valid, %MemController_2.io_rd_data_bits, %MemController_3.io_rd_data_valid, %MemController_3.io_rd_data_bits, %MemController_4.io_rd_data_valid, %MemController_4.io_rd_data_bits, %MemController_5.io_rd_data_valid, %MemController_5.io_rd_data_bits, %MemController_6.io_rd_data_valid, %MemController_6.io_rd_data_bits, %MemController_7.io_rd_data_valid, %MemController_7.io_rd_data_bits : i1, i16, i1, i16, i1, i16, i1, i16, i1, i16, i1, i16, i1, i16, i1, i16
  }
}
