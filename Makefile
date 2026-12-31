# Command-line build (same sources and flags as the STM32CubeIDE project), used by the CI.
# Needs the GNU Arm toolchain (arm-none-eabi-gcc). Usage: make  ->  build/stm32f072-freertos.elf / .bin
TARGET  = stm32f072-freertos
BUILD   = build
CC      = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy
SIZE    = arm-none-eabi-size

MCU     = -mcpu=cortex-m0 -mthumb -mfloat-abi=soft
DEFS    = -DSTM32F072xB
INC     = -Iapp/inc -Ibsp/inc -Icmsis/core -Icmsis/device/inc \
          -IFreeRTOS/include -IFreeRTOS/portable/GCC/ARM_CM0 -IFreeRTOS/portable/MemMang \
          -ITraceRecorder/config -ITraceRecorder/include \
          -ITraceRecorder/streamports/Jlink_RTT/config -ITraceRecorder/streamports/Jlink_RTT/include
CFLAGS  = $(MCU) $(DEFS) $(INC) -std=gnu11 -O0 -g3 -Wall -ffunction-sections -fdata-sections
LDFLAGS = $(MCU) -T STM32F072RBTx_FLASH.ld --specs=nano.specs --specs=nosys.specs \
          -Wl,--gc-sections -Wl,-Map=$(BUILD)/$(TARGET).map \
          -Wl,--start-group -lc -lm -Wl,--end-group

SRC = $(wildcard app/src/*.c) $(wildcard bsp/src/*.c) cmsis/device/src/system_stm32f0xx.c \
      $(wildcard FreeRTOS/*.c) FreeRTOS/portable/GCC/ARM_CM0/port.c FreeRTOS/portable/MemMang/heap_1.c \
      $(wildcard TraceRecorder/*.c) $(wildcard TraceRecorder/streamports/Jlink_RTT/*.c)
ASM = cmsis/device/src/startup_stm32f072xb.s
OBJ = $(addprefix $(BUILD)/,$(SRC:.c=.o) $(ASM:.s=.o))

all: $(BUILD)/$(TARGET).bin

$(BUILD)/%.o: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD)/%.o: %.s
	@mkdir -p $(dir $@)
	$(CC) $(MCU) -x assembler-with-cpp -c $< -o $@

$(BUILD)/$(TARGET).elf: $(OBJ)
	$(CC) $(OBJ) $(LDFLAGS) -o $@
	$(SIZE) $@

$(BUILD)/$(TARGET).bin: $(BUILD)/$(TARGET).elf
	$(OBJCOPY) -O binary $< $@

clean:
	rm -rf $(BUILD)

.PHONY: all clean
