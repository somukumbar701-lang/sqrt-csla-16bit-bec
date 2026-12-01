module bec3 (input wire [2:0] in, output wire [2:0] out);
    assign out[0] = ~in[0];
    assign out[1] = in[1] ^ in[0];
    assign out[2] = in[2] ^ (in[1] & in[0]);
endmodule

module bec4 (input wire [3:0] in, output wire [3:0] out);
    assign out[0] = ~in[0];
    assign out[1] = in[1] ^ in[0];
    assign out[2] = in[2] ^ (in[1] & in[0]);
    assign out[3] = in[3] ^ (in[2] & in[1] & in[0]);
endmodule

module bec5 (input wire [4:0] in, output wire [4:0] out);
    assign out[0] = ~in[0];
    assign out[1] = in[1] ^ in[0];
    assign out[2] = in[2] ^ (in[1] & in[0]);
    assign out[3] = in[3] ^ (in[2] & in[1] & in[0]);
    assign out[4] = in[4] ^ (in[3] & in[2] & in[1] & in[0]);
endmodule

module bec6 (input wire [5:0] in, output wire [5:0] out);
    assign out[0] = ~in[0];
    assign out[1] = in[1] ^ in[0];
    assign out[2] = in[2] ^ (in[1] & in[0]);
    assign out[3] = in[3] ^ (in[2] & in[1] & in[0]);
    assign out[4] = in[4] ^ (in[3] & in[2] & in[1] & in[0]);
    assign out[5] = in[5] ^ (in[4] & in[3] & in[2] & in[1] & in[0]);
endmodule

module sqrt_csla_16bit_bec (
    input  wire        clk,
    input  wire        rst,
    input  wire [15:0] a,
    input  wire [15:0] b,
    input  wire        cin,
    output reg  [15:0] sum,
    output reg         cout
);
    reg  [15:0] a_r, b_r;
    reg         cin_r;
    wire [15:0] sum_w;
    wire        cout_w;
    wire        c1, c2, c3, c4;

    wire [1:0] s0_g2; wire c0_g2; wire [2:0] bec_g2;
    wire [2:0] s0_g3; wire c0_g3; wire [3:0] bec_g3;
    wire [3:0] s0_g4; wire c0_g4; wire [4:0] bec_g4;
    wire [4:0] s0_g5; wire c0_g5; wire [5:0] bec_g5;

    always @(posedge clk) begin
        if (rst) begin
            a_r   <= 16'd0;
            b_r   <= 16'd0;
            cin_r <= 1'b0;
        end else begin
            a_r   <= a;
            b_r   <= b;
            cin_r <= cin;
        end
    end

    // Group 1: bits [1:0], plain ripple carry
    rca_n #(2) u_g1 (.a(a_r[1:0]), .b(b_r[1:0]), .cin(cin_r),
                     .sum(sum_w[1:0]), .cout(c1));

    // Group 2: bits [3:2]
    rca_n #(2) u_g2_0 (.a(a_r[3:2]), .b(b_r[3:2]), .cin(1'b0),
                       .sum(s0_g2), .cout(c0_g2));
    bec3 u_g2_bec (.in({c0_g2, s0_g2}), .out(bec_g2));
    mux2to1_n #(3) u_g2_mux (.d0({c0_g2, s0_g2}), .d1(bec_g2), .sel(c1),
                             .y({c2, sum_w[3:2]}));

    // Group 3: bits [6:4]
    rca_n #(3) u_g3_0 (.a(a_r[6:4]), .b(b_r[6:4]), .cin(1'b0),
                       .sum(s0_g3), .cout(c0_g3));
    bec4 u_g3_bec (.in({c0_g3, s0_g3}), .out(bec_g3));
    mux2to1_n #(4) u_g3_mux (.d0({c0_g3, s0_g3}), .d1(bec_g3), .sel(c2),
                             .y({c3, sum_w[6:4]}));

    // Group 4: bits [10:7]
    rca_n #(4) u_g4_0 (.a(a_r[10:7]), .b(b_r[10:7]), .cin(1'b0),
                       .sum(s0_g4), .cout(c0_g4));
    bec5 u_g4_bec (.in({c0_g4, s0_g4}), .out(bec_g4));
    mux2to1_n #(5) u_g4_mux (.d0({c0_g4, s0_g4}), .d1(bec_g4), .sel(c3),
                             .y({c4, sum_w[10:7]}));

    // Group 5: bits [15:11]
    rca_n #(5) u_g5_0 (.a(a_r[15:11]), .b(b_r[15:11]), .cin(1'b0),
                       .sum(s0_g5), .cout(c0_g5));
    bec6 u_g5_bec (.in({c0_g5, s0_g5}), .out(bec_g5));
    mux2to1_n #(6) u_g5_mux (.d0({c0_g5, s0_g5}), .d1(bec_g5), .sel(c4),
                             .y({cout_w, sum_w[15:11]}));

    always @(posedge clk) begin
        if (rst) begin
            sum  <= 16'd0;
            cout <= 1'b0;
        end else begin
            sum  <= sum_w;
            cout <= cout_w;
        end
    end
endmodule
