module chu_vga_dial_core
   #(parameter CD               = 12,
               RADIUS           = 64,
               RING_WIDTH       = 3,
               STICK_LENGTH     = 58,
               STICK_HALF_WIDTH = 2
   )
   (
    input  logic clk, reset,
    input  logic [10:0] x, y,
    input  logic cs,
    input  logic write,
    input  logic [13:0] addr,
    input  logic [31:0] wr_data,
    input  logic [CD-1:0] si_rgb,
    output logic [CD-1:0] so_rgb
   );

   logic wr_en, wr_bypass, wr_cx, wr_cy, wr_angle, wr_ring_color, wr_stick_color;
   logic bypass_reg;
   logic [10:0] cx_reg, cy_reg;
   logic [8:0] angle_reg;
   logic [CD-1:0] ring_color_reg, stick_color_reg;
   logic dial_hit;
   logic [CD-1:0] dial_rgb;

   dial_src #(.CD(CD), .RADIUS(RADIUS), .RING_WIDTH(RING_WIDTH),
              .STICK_LENGTH(STICK_LENGTH), .STICK_HALF_WIDTH(STICK_HALF_WIDTH)) dial_src_unit (
      .clk(clk), .x(x), .y(y), .cx(cx_reg), .cy(cy_reg), .angle(angle_reg),
      .ring_color(ring_color_reg), .stick_color(stick_color_reg),
      .dial_hit(dial_hit), .dial_rgb(dial_rgb));

   always_ff @(posedge clk, posedge reset)
      if (reset) begin
         bypass_reg <= 0;
         cx_reg <= 320;
         cy_reg <= 240;
         angle_reg <= 0;
         ring_color_reg <= 12'hfff;
         stick_color_reg <= 12'hf00;
      end
      else begin
         if (wr_bypass)
            bypass_reg <= wr_data[0];
         if (wr_cx)
            cx_reg <= wr_data[10:0];
         if (wr_cy)
            cy_reg <= wr_data[10:0];
         if (wr_angle)
            angle_reg <= wr_data[8:0];
         if (wr_ring_color)
            ring_color_reg <= wr_data[CD-1:0];
         if (wr_stick_color)
            stick_color_reg <= wr_data[CD-1:0];
      end

   assign wr_en = write & cs;
   assign wr_bypass = wr_en && (addr[2:0] == 3'd0);
   assign wr_cx = wr_en && (addr[2:0] == 3'd1);
   assign wr_cy = wr_en && (addr[2:0] == 3'd2);
   assign wr_angle = wr_en && (addr[2:0] == 3'd3);
   assign wr_ring_color = wr_en && (addr[2:0] == 3'd4);
   assign wr_stick_color = wr_en && (addr[2:0] == 3'd5);

   assign so_rgb = (~bypass_reg && dial_hit) ? dial_rgb : si_rgb;
endmodule
