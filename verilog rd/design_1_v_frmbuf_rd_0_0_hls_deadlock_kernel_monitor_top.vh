
wire kernel_monitor_reset;
wire kernel_monitor_clock;
wire kernel_monitor_report;
assign kernel_monitor_reset = ~ap_rst_n;
assign kernel_monitor_clock = ap_clk;
assign kernel_monitor_report = 1'b0;
wire [0:0] axis_block_sigs;
wire [6:0] inst_idle_sigs;
wire [2:0] inst_block_sigs;
wire kernel_block;

assign axis_block_sigs[0] = ~grp_FrmbufRdHlsDataFlow_fu_170.MultiPixStream2AXIvideo_U0.grp_MultiPixStream2AXIvideo_Pipeline_VITIS_LOOP_376_3_fu_138.m_axis_video_TDATA_blk_n;

assign inst_idle_sigs[0] = grp_FrmbufRdHlsDataFlow_fu_170.AXIMMvideo2Bytes_U0.ap_idle;
assign inst_block_sigs[0] = (grp_FrmbufRdHlsDataFlow_fu_170.AXIMMvideo2Bytes_U0.ap_done & ~grp_FrmbufRdHlsDataFlow_fu_170.AXIMMvideo2Bytes_U0.ap_continue) | ~grp_FrmbufRdHlsDataFlow_fu_170.AXIMMvideo2Bytes_U0.grp_AXIMMvideo2Bytes_Pipeline_VITIS_LOOP_548_1_fu_204.bytePlanes_plane0_blk_n | ~grp_FrmbufRdHlsDataFlow_fu_170.AXIMMvideo2Bytes_U0.grp_AXIMMvideo2Bytes_Pipeline_VITIS_LOOP_560_2_fu_214.bytePlanes_plane1_blk_n;
assign inst_idle_sigs[1] = grp_FrmbufRdHlsDataFlow_fu_170.Bytes2MultiPixStream_U0.ap_idle;
assign inst_block_sigs[1] = (grp_FrmbufRdHlsDataFlow_fu_170.Bytes2MultiPixStream_U0.ap_done & ~grp_FrmbufRdHlsDataFlow_fu_170.Bytes2MultiPixStream_U0.ap_continue) | ~grp_FrmbufRdHlsDataFlow_fu_170.Bytes2MultiPixStream_U0.grp_Bytes2MultiPixStream_Pipeline_VITIS_LOOP_1398_10_fu_214.bytePlanes_plane0_blk_n | ~grp_FrmbufRdHlsDataFlow_fu_170.Bytes2MultiPixStream_U0.grp_Bytes2MultiPixStream_Pipeline_VITIS_LOOP_1240_7_fu_233.bytePlanes_plane0_blk_n | ~grp_FrmbufRdHlsDataFlow_fu_170.Bytes2MultiPixStream_U0.grp_Bytes2MultiPixStream_Pipeline_VITIS_LOOP_1197_4_fu_252.bytePlanes_plane0_blk_n | ~grp_FrmbufRdHlsDataFlow_fu_170.Bytes2MultiPixStream_U0.grp_Bytes2MultiPixStream_Pipeline_VITIS_LOOP_954_1_fu_265.bytePlanes_plane0_blk_n | ~grp_FrmbufRdHlsDataFlow_fu_170.Bytes2MultiPixStream_U0.grp_Bytes2MultiPixStream_Pipeline_VITIS_LOOP_954_1_fu_265.bytePlanes_plane1_blk_n | ~grp_FrmbufRdHlsDataFlow_fu_170.Bytes2MultiPixStream_U0.grp_Bytes2MultiPixStream_Pipeline_VITIS_LOOP_1398_10_fu_214.img_blk_n | ~grp_FrmbufRdHlsDataFlow_fu_170.Bytes2MultiPixStream_U0.grp_Bytes2MultiPixStream_Pipeline_VITIS_LOOP_1240_7_fu_233.img_blk_n | ~grp_FrmbufRdHlsDataFlow_fu_170.Bytes2MultiPixStream_U0.grp_Bytes2MultiPixStream_Pipeline_VITIS_LOOP_1197_4_fu_252.img_blk_n | ~grp_FrmbufRdHlsDataFlow_fu_170.Bytes2MultiPixStream_U0.grp_Bytes2MultiPixStream_Pipeline_VITIS_LOOP_954_1_fu_265.img_blk_n;
assign inst_idle_sigs[2] = grp_FrmbufRdHlsDataFlow_fu_170.MultiPixStream2AXIvideo_U0.ap_idle;
assign inst_block_sigs[2] = (grp_FrmbufRdHlsDataFlow_fu_170.MultiPixStream2AXIvideo_U0.ap_done & ~grp_FrmbufRdHlsDataFlow_fu_170.MultiPixStream2AXIvideo_U0.ap_continue) | ~grp_FrmbufRdHlsDataFlow_fu_170.MultiPixStream2AXIvideo_U0.grp_MultiPixStream2AXIvideo_Pipeline_VITIS_LOOP_376_3_fu_138.img_blk_n;

assign inst_idle_sigs[3] = 1'b0;
assign inst_idle_sigs[4] = grp_FrmbufRdHlsDataFlow_fu_170.ap_idle;
assign inst_idle_sigs[5] = grp_FrmbufRdHlsDataFlow_fu_170.MultiPixStream2AXIvideo_U0.ap_idle;
assign inst_idle_sigs[6] = grp_FrmbufRdHlsDataFlow_fu_170.MultiPixStream2AXIvideo_U0.grp_MultiPixStream2AXIvideo_Pipeline_VITIS_LOOP_376_3_fu_138.ap_idle;

design_1_v_frmbuf_rd_0_0_hls_deadlock_idx0_monitor design_1_v_frmbuf_rd_0_0_hls_deadlock_idx0_monitor_U (
    .clock(kernel_monitor_clock),
    .reset(kernel_monitor_reset),
    .axis_block_sigs(axis_block_sigs),
    .inst_idle_sigs(inst_idle_sigs),
    .inst_block_sigs(inst_block_sigs),
    .block(kernel_block)
);


always @ (kernel_block or kernel_monitor_reset) begin
    if (kernel_block == 1'b1 && kernel_monitor_reset == 1'b0) begin
        find_kernel_block = 1'b1;
    end
    else begin
        find_kernel_block = 1'b0;
    end
end
