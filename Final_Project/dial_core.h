#ifndef _DIAL_CORE_H_INCLUDED
#define _DIAL_CORE_H_INCLUDED

#include "chu_init.h"

class DialCore {
public:
   enum {
      BYPASS_REG = 0,
      CX_REG = 1,
      CY_REG = 2,
      ANGLE_REG = 3,
      RING_COLOR_REG = 4,
      STICK_COLOR_REG = 5
   };
   DialCore(uint32_t core_base_addr);
   ~DialCore();
   void bypass(int by);
   void move_xy(int x, int y);
   void set_angle(int degree);
   void set_ring_color(int color);
   void set_stick_color(int color);
private:
   uint32_t base_addr;
};

#endif
