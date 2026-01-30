#define STEP_PIN 3
#define DIR_PIN  4
#define PWM_MIN 0
#define PWM_MAX 200 

#define PWM_PIN 9
#define HOLD_TIME  500

#define RAMP_DELAY 5


//stopper for my motor for stopping from left to right mo
#define LEFT_LIMIT   2
#define RIGHT_LIMIT  3


void setup() {
  pinMode(LEFT_LIMIT, INPUT_PULLUP);
  pinMode(RIGHT_LIMIT, INPUT_PULLUP);
  pinMode(DIR_PIN, OUTPUT);
  pinMode(PWM_PIN, OUTPUT);

}
void moveRight(int val) {
  digitalWrite(DIR_PIN, HIGH);
  trapizoid_Signal(val);
}
void moveLeft(int val) {
  digitalWrite(DIR_PIN, LOW);
  trapizoid_Signal(val);
}
void stopMotor() {
  analogWrite(PWM_PIN, 0);
}


void trapizoid_Signal(int hold_time){
  for (int duty = PWM_MIN; duty <= PWM_MAX; duty++) {
    analogWrite(PWM_PIN, duty);
    delay(hold_time);
  }
  delay(HOLD_TIME);
  for (int duty = PWM_MAX; duty >= PWM_MIN; duty--) {
    analogWrite(PWM_PIN, duty);
    delay(hold_time);
  }
}
void loop() {
  //moveRight();
  moveLeft(100);
  moveRight(100);

  delay(10000);
}
