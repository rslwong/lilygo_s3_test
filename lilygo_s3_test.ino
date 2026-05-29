// Hello World for LILYGO T-Display-S3 (ESP32-S3 + ST7789 320x170 parallel)
//
// Display config comes from TFT_eSPI's Setup206_LilyGo_T_Display_S3.h, which is
// selected in arduino/user/libraries/TFT_eSPI/User_Setup_Select.h.

#include <TFT_eSPI.h>

// GPIO15 enables the LCD/peripheral power rail on the T-Display-S3.
// Without driving it HIGH the screen stays dark.
#define PIN_LCD_POWER_ON 15

TFT_eSPI tft = TFT_eSPI();

void setup() {
  Serial.begin(115200);

  pinMode(PIN_LCD_POWER_ON, OUTPUT);
  digitalWrite(PIN_LCD_POWER_ON, HIGH);

  tft.init();
  tft.setRotation(1);              // 1 = landscape, 320x170
  tft.fillScreen(TFT_BLACK);

  tft.setTextColor(TFT_GREEN, TFT_BLACK);
  tft.setTextDatum(MC_DATUM);      // middle-center anchor
  tft.drawString("Hello, World!", tft.width() / 2, tft.height() / 2, 4);

  Serial.println("T-Display-S3 hello world running");
}

void loop() {
  // Nothing to do; the message stays on screen.
  delay(1000);
}
