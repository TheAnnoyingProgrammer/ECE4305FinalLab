#include <math.h>
#include "chu_init.h"
#include "gpio_cores.h"
#include "vga_core.h"
#include "ps2_core.h"
#include "dial_core.h"

const int SCREEN_WIDTH = 640;
const int SCREEN_HEIGHT = 480;
const int DIAL_CX = 320;
const int DIAL_CY = 240;
const int PS2_MOUSE_ID = 2;
const float RAD_TO_DEG = 57.2957795f;
const int UART_MOUSE_SYNC = 0x80;
const int UART_MOUSE_PAYLOAD_BYTES = 3;

const int BOX_ROW = 21;
const int BOX_WIDTH = 14;
const int TARGET_BOX_COL = 24;
const int SERVO_BOX_COL = 42;
const int BOX_TEXT_COL_OFFSET = 2;
const int BOX_VALUE_COL_OFFSET = 9;
const int STATUS_ROW = 25;
const int STATUS_COL = 34;

typedef struct {
   int x;
   int y;
   int lbtn_prev;
   int rbtn_prev;
   int left_clicked;
   int right_clicked;
   int use_ps2;
} MouseState;

typedef struct {
   int count;
   int payload[UART_MOUSE_PAYLOAD_BYTES];
} UartMouseParser;

static Ps2Core ps2(get_slot_addr(BRIDGE_BASE, S11_PS2));
static OsdCore osd(get_sprite_addr(BRIDGE_BASE, V2_OSD));
static SpriteCore mouse(get_sprite_addr(BRIDGE_BASE, V1_MOUSE), 1024);
static SpriteCore ghost(get_sprite_addr(BRIDGE_BASE, V3_GHOST), 1024);
static GpvCore gray(get_sprite_addr(BRIDGE_BASE, V6_GRAY));
static GpvCore bar(get_sprite_addr(BRIDGE_BASE, V7_BAR));
static FrameCore frame(FRAME_BASE);
static DialCore dial(get_sprite_addr(BRIDGE_BASE, V4_USER4));

void UpdateTargetDisplay(int degree);
void UpdateMouseDisplay();

static MouseState mouse_state = {DIAL_CX, DIAL_CY, 0, 0, 0, 0, 0};
static UartMouseParser uart_mouse_parser = {-1, {0, 0, 0}};
static int last_servo_angle = -1;

static int Clamp(int value, int low, int high) {
   if (value < low)
      return low;
   if (value > high)
      return high;
   return value;
}

static int ToSignedByte(int value) {
   return (value > 127) ? value - 256 : value;
}

static int UartMouseActivity(int *lbtn, int *rbtn, int *xmov, int *ymov) {
   UartMouseParser *parser = &uart_mouse_parser;
   while (!uart.rx_fifo_empty()) {
      int data = uart.rx_byte();
      if (data == UART_MOUSE_SYNC) {
         parser->count = 0;
         continue;
      }
      if (parser->count < 0)
         continue;
      parser->payload[parser->count++] = data;
      if (parser->count == UART_MOUSE_PAYLOAD_BYTES) {
         parser->count = -1;
         *xmov = ToSignedByte(parser->payload[0]);
         *ymov = ToSignedByte(parser->payload[1]);
         *lbtn = parser->payload[2] & 0x01;
         *rbtn = (parser->payload[2] >> 1) & 0x01;
         return 1;
      }
   }
   return 0;
}

static int ReadMouseActivity(int *lbtn, int *rbtn, int *xmov, int *ymov) {
   if (mouse_state.use_ps2)
      return ps2.get_mouse_activity(lbtn, rbtn, xmov, ymov);
   return UartMouseActivity(lbtn, rbtn, xmov, ymov);
}

static void UartFlushRx() {
   while (!uart.rx_fifo_empty())
      uart.rx_byte();
}

static void OsdWriteStr(int col, int row, const char *str) {
   for (int i = 0; str[i] != '\0'; i++)
      osd.wr_char(col + i, row, str[i]);
}

static void OsdWriteAngle(int col, int row, int degree) {
   osd.wr_char(col, row, '0' + (degree / 100) % 10);
   osd.wr_char(col + 1, row, '0' + (degree / 10) % 10);
   osd.wr_char(col + 2, row, '0' + degree % 10);
}

static void OsdDrawBox(int col, int row, const char *label) {
   for (int i = 1; i < BOX_WIDTH - 1; i++) {
      osd.wr_char(col + i, row, '-');
      osd.wr_char(col + i, row + 2, '-');
   }
   osd.wr_char(col, row, '+');
   osd.wr_char(col + BOX_WIDTH - 1, row, '+');
   osd.wr_char(col, row + 2, '+');
   osd.wr_char(col + BOX_WIDTH - 1, row + 2, '+');
   osd.wr_char(col, row + 1, '|');
   osd.wr_char(col + BOX_WIDTH - 1, row + 1, '|');
   OsdWriteStr(col + BOX_TEXT_COL_OFFSET, row + 1, label);
}

static void BypassUnusedCores() {
   ghost.bypass(1);
   gray.bypass(1);
   bar.bypass(1);
   frame.bypass(1);
}

static void InitScreen() {
   BypassUnusedCores();
   osd.set_color(0x0f0, OsdCore::CHROMA_KEY_COLOR);
   osd.bypass(0);
   osd.clr_screen();
   OsdDrawBox(TARGET_BOX_COL, BOX_ROW, "TARGET");
   OsdDrawBox(SERVO_BOX_COL, BOX_ROW, "SERVO");
   UpdateTargetDisplay(0);
   dial.bypass(0);
   mouse.bypass(0);
}

static void InitMouse() {
   mouse_state.use_ps2 = (ps2.init() == PS2_MOUSE_ID);
   if (!mouse_state.use_ps2) {
      OsdWriteStr(STATUS_COL, STATUS_ROW, "LAPTOP MOUSE");
      UartFlushRx();
   }
}

void InitSystem() {
   InitScreen();
   InitMouse();
   UpdateMouseDisplay();
}

void UpdateMouse() {
   int lbtn, rbtn, xmov, ymov;
   mouse_state.left_clicked = 0;
   mouse_state.right_clicked = 0;
   if (!ReadMouseActivity(&lbtn, &rbtn, &xmov, &ymov))
      return;
   mouse_state.x = Clamp(mouse_state.x + xmov, 0, SCREEN_WIDTH - 1);
   mouse_state.y = Clamp(mouse_state.y - ymov, 0, SCREEN_HEIGHT - 1);
   mouse_state.left_clicked = lbtn && !mouse_state.lbtn_prev;
   mouse_state.right_clicked = rbtn && !mouse_state.rbtn_prev;
   mouse_state.lbtn_prev = lbtn;
   mouse_state.rbtn_prev = rbtn;
}

int getMouseX() {
   return mouse_state.x;
}

int getMouseY() {
   return mouse_state.y;
}

int MouseClickedLeft() {
   return mouse_state.left_clicked;
}

int MouseClickedRight() {
   return mouse_state.right_clicked;
}

int MouseUsingLaptop() {
   return !mouse_state.use_ps2;
}

void UpdateMouseDisplay() {
   mouse.move_xy(mouse_state.x, mouse_state.y);
}

int getPointAngle(int x, int y) {
   float dx = (float) (x - DIAL_CX);
   float dy_up = (float) (DIAL_CY - y);
   int degree = (int) (atan2f(dy_up, dx) * RAD_TO_DEG);
   return (degree < 0) ? degree + 360 : degree;
}

void UpdateTargetDisplay(int degree) {
   OsdWriteAngle(TARGET_BOX_COL + BOX_VALUE_COL_OFFSET, BOX_ROW + 1, degree);
}

void UpdateServoDisplay(int degree) {
   if (degree == last_servo_angle)
      return;
   dial.set_angle(degree);
   OsdWriteAngle(SERVO_BOX_COL + BOX_VALUE_COL_OFFSET, BOX_ROW + 1, degree);
   last_servo_angle = degree;
}