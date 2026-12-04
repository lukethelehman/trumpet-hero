#define valve_pin_1 A0
#define valve_pin_2 A1
#define valve_pin_3 A2

const int threshold_1 = 650;
const int threshold_2 = 650;
const int threshold_3 = 0;

int readings[5];

void setup() {
 Serial.begin(9600);
}

void loop() {
  
  int valve1 = analogRead(valve_pin_1);
  int valve2 = analogRead(valve_pin_2);
  int valve3 = analogRead(valve_pin_3);

  int state1;
  if (valve1 > threshold_1){
    state1 = 1;
  }
  else {
    state1 = 0;
  }

  int state2;
  if (valve2 > threshold_2){
    state2 = 1;
  }
  else {
    state2 = 0;
  }

  int state3;
  if (valve3 > threshold_3){
    state3 = 1;
  }
  else {
    state3 = 0;
  }

  Serial.print(state1);
  Serial.print(state2);
  Serial.println(state3);

  // Serial.print("Valve1: ");
  // Serial.println(valve1);
  // Serial.print("Valve2: ");
  // Serial.println(valve2);
  // Serial.print("Valve3: ");
  // Serial.println(valve3);

   delay(10);

}
