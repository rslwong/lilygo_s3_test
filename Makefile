# Makefile for LILYGO T-Display-S3 "Hello World" (arduino-cli, fully local toolchain)
#
# All cores/libraries live under ./arduino (see arduino-cli.yaml) so nothing
# outside this directory is referenced.
#
# Common targets:
#   make            - compile the sketch
#   make upload     - compile and flash to the board
#   make monitor    - open the serial monitor at 115200 baud
#   make flash      - upload then monitor
#   make clean      - remove build artifacts
#   make deps       - (re)install the esp32 core + TFT_eSPI into ./arduino
#   make ports      - list detected boards/ports
#
# Override the serial port if auto-detection picks the wrong one:
#   make upload PORT=/dev/cu.usbmodem1101

SKETCH      := lilygo_s3_test.ino
FQBN        := esp32:esp32:lilygo_t_display_s3
CONFIG      := arduino-cli.yaml
CLI         := arduino-cli --config-file $(CONFIG)
BUILD_DIR   := build
BAUD        := 115200

# Auto-detect the first usbmodem/usbserial port; override with PORT=...
PORT ?= $(shell ls /dev/cu.usbmodem* /dev/cu.usbserial* /dev/cu.wchusbserial* 2>/dev/null | head -n 1)

.PHONY: all compile upload flash monitor clean deps ports

all: compile

compile:
	$(CLI) compile --fqbn $(FQBN) --build-path $(BUILD_DIR) $(SKETCH)

upload: compile
	@if [ -z "$(PORT)" ]; then echo "ERROR: no serial port found. Pass PORT=/dev/cu.xxxx"; exit 1; fi
	$(CLI) upload --fqbn $(FQBN) --port $(PORT) --input-dir $(BUILD_DIR)

flash: upload monitor

monitor:
	@if [ -z "$(PORT)" ]; then echo "ERROR: no serial port found. Pass PORT=/dev/cu.xxxx"; exit 1; fi
	$(CLI) monitor --port $(PORT) --config baudrate=$(BAUD)

clean:
	rm -rf $(BUILD_DIR)

deps:
	$(CLI) core update-index
	$(CLI) core install esp32:esp32
	$(CLI) lib install "TFT_eSPI"

ports:
	$(CLI) board list
