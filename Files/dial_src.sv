module dial_src
   #(parameter CD               = 12,
               RADIUS           = 64,
               RING_WIDTH       = 3,
               STICK_LENGTH     = 58,
               STICK_HALF_WIDTH = 2
   )
   (
    input  logic clk,
    input  logic [10:0] x, y,
    input  logic [10:0] cx, cy,
    input  logic [8:0] angle,
    input  logic [CD-1:0] ring_color,
    input  logic [CD-1:0] stick_color,
    output logic dial_hit,
    output logic [CD-1:0] dial_rgb
   );

   localparam Q = 14;
   localparam signed [31:0] RING_OUTER_SQ = RADIUS*RADIUS;
   localparam signed [31:0] RING_INNER_SQ = (RADIUS-RING_WIDTH)*(RADIUS-RING_WIDTH);
   localparam signed [31:0] STICK_END = STICK_LENGTH <<< Q;
   localparam signed [31:0] STICK_EDGE = STICK_HALF_WIDTH <<< Q;

   logic signed [15:0] cos_q14, sin_q14;
   logic signed [11:0] dx_reg, dy_up_reg;
   logic signed [31:0] dx_sq_reg, dy_sq_reg;
   logic signed [31:0] dx_cos_reg, dx_sin_reg, dy_cos_reg, dy_sin_reg;
   logic signed [31:0] dist_sq, along, across;
   logic ring_hit, stick_hit;
   logic dial_hit_reg;
   logic [CD-1:0] dial_rgb_reg;

   dial_trig_lut trig_unit (
      .clk(clk), .angle(angle), .cos_q14(cos_q14), .sin_q14(sin_q14));

   always_ff @(posedge clk) begin
      dx_reg <= $signed({1'b0, x}) - $signed({1'b0, cx});
      dy_up_reg <= $signed({1'b0, cy}) - $signed({1'b0, y});
   end

   always_ff @(posedge clk) begin
      dx_sq_reg <= dx_reg * dx_reg;
      dy_sq_reg <= dy_up_reg * dy_up_reg;
      dx_cos_reg <= dx_reg * cos_q14;
      dx_sin_reg <= dx_reg * sin_q14;
      dy_cos_reg <= dy_up_reg * cos_q14;
      dy_sin_reg <= dy_up_reg * sin_q14;
   end

   assign dist_sq = dx_sq_reg + dy_sq_reg;
   assign along = dx_cos_reg + dy_sin_reg;
   assign across = dy_cos_reg - dx_sin_reg;

   assign ring_hit = (dist_sq >= RING_INNER_SQ) && (dist_sq < RING_OUTER_SQ);
   assign stick_hit = (along >= 0) && (along <= STICK_END) &&
                      (across >= -STICK_EDGE) && (across <= STICK_EDGE);

   always_ff @(posedge clk) begin
      dial_hit_reg <= ring_hit | stick_hit;
      dial_rgb_reg <= stick_hit ? stick_color : ring_color;
   end

   assign dial_hit = dial_hit_reg;
   assign dial_rgb = dial_rgb_reg;
endmodule
