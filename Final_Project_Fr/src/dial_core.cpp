#include "dial_core.h"

DialCore::DialCore(uint32_t core_base_addr) {
   base_addr = core_base_addr;
}

DialCore::~DialCore() {
}

void DialCore::bypass(int by) {
   io_write(base_addr, BYPASS_REG, (uint32_t) by);
}

void DialCore::move_xy(int x, int y) {
   io_write(base_addr, CX_REG, x);
   io_write(base_addr, CY_REG, y);
}

void DialCore::set_angle(int degree) {
   int wrapped = degree % 360;
   if (wrapped < 0)
      wrapped += 360;
   io_write(base_addr, ANGLE_REG, wrapped);
}

void DialCore::set_ring_color(int color) {
   io_write(base_addr, RING_COLOR_REG, color);
}

void DialCore::set_stick_color(int color) {
   io_write(base_addr, STICK_COLOR_REG, color);
}
