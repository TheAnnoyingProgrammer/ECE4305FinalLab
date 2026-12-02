#include "chu_init.h"

void InitSystem();

void UpdateMouse();
int getMouseX();
int getMouseY();
int MouseClickedLeft();
int MouseClickedRight();
int MouseUsingLaptop();
void UpdateMouseDisplay();

int getPointAngle(int x, int y);

void UpdateTargetDisplay(int degree);
void UpdateServoDisplay(int degree);

// Fake Servo Stuff Comment it Out

const int FAKE_SERVO_STEP_MS = 10;

int fake_servo_target = 0;
int fake_servo_angle = 0;
unsigned long fake_servo_last_step_ms = 0;

int ShortestStepDirection(int from, int to) {
   int diff = (to - from + 360) % 360;
   if (diff == 0)
      return 0;
   return (diff <= 180) ? 1 : -1;
}

void StepFakeServo() {
   unsigned long now = now_ms();
   while (now - fake_servo_last_step_ms >= FAKE_SERVO_STEP_MS) {
      fake_servo_last_step_ms += FAKE_SERVO_STEP_MS;
      int direction = ShortestStepDirection(fake_servo_angle, fake_servo_target);
      if (direction == 0) {
         fake_servo_last_step_ms = now;
         return;
      }
      fake_servo_angle = (fake_servo_angle + direction + 360) % 360;
   }
}

void SetServoAngle(int degree) {
   fake_servo_target = degree;
}

int getServoAngle() {
   StepFakeServo();
   return fake_servo_angle;
}

// The stuff above is a fake servo

// void SetServoAngle(int degree) {
// }

// int getServoAngle() {
//    return 0;
// }

int main() {
   InitSystem();
   while (1) {
      UpdateMouse();
      UpdateMouseDisplay();
      if (MouseClickedLeft()) {
         int target = getPointAngle(getMouseX(), getMouseY());
         SetServoAngle(target);
         UpdateTargetDisplay(target);
      }
      UpdateServoDisplay(getServoAngle());
   }
}