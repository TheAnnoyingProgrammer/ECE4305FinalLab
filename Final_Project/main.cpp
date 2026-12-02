#include <math.h>
#include "chu_init.h"
#include "spi_core.h"
#include "dial_core.h"

const uint8_t ACL_WR_CMD = 0x0a;
const uint8_t ACL_RD_CMD = 0x0b;
const uint8_t ACL_POWER_CTL_REG = 0x2d;
const uint8_t ACL_MEASURE_MODE = 0x02;
const uint8_t ACL_XDATA_REG = 0x08;
const int ACL_SPI_FREQ = 400000;
const int DIAL_UPDATE_MS = 20;
const float RAD_TO_DEG = 57.2957795f;

SpiCore spi(get_slot_addr(BRIDGE_BASE, S9_SPI));
DialCore dial(get_sprite_addr(BRIDGE_BASE, V4_USER4));

void acl_write_reg(SpiCore *spi_p, uint8_t reg, uint8_t data) {
   spi_p->assert_ss(0);
   spi_p->transfer(ACL_WR_CMD);
   spi_p->transfer(reg);
   spi_p->transfer(data);
   spi_p->deassert_ss(0);
}

void acl_init(SpiCore *spi_p) {
   spi_p->set_freq(ACL_SPI_FREQ);
   spi_p->set_mode(0, 0);
   acl_write_reg(spi_p, ACL_POWER_CTL_REG, ACL_MEASURE_MODE);
   sleep_ms(50);
}

void acl_read_xy(SpiCore *spi_p, int *x_raw, int *y_raw) {
   spi_p->assert_ss(0);
   spi_p->transfer(ACL_RD_CMD);
   spi_p->transfer(ACL_XDATA_REG);
   *x_raw = (int8_t) spi_p->transfer(0x00);
   *y_raw = (int8_t) spi_p->transfer(0x00);
   spi_p->deassert_ss(0);
}

int tilt_to_angle(int x_raw, int y_raw) {
   int degree = (int) (atan2f((float) y_raw, (float) x_raw) * RAD_TO_DEG);
   return (degree < 0) ? degree + 360 : degree;
}

void dial_follow_accel(SpiCore *spi_p, DialCore *dial_p) {
   int x_raw, y_raw;
   acl_read_xy(spi_p, &x_raw, &y_raw);
   dial_p->set_angle(tilt_to_angle(x_raw, y_raw));
}

int main() {
   acl_init(&spi);
   dial.bypass(0);
   while (1) {
      dial_follow_accel(&spi, &dial);
      sleep_ms(DIAL_UPDATE_MS);
   }
}