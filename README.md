# STM32F072 FreeRTOS tutorials

[![Build](https://github.com/Aymeric-Dcn/stm32f072-freertos-tutorials/actions/workflows/build.yml/badge.svg)](https://github.com/Aymeric-Dcn/stm32f072-freertos-tutorials/actions/workflows/build.yml)

FreeRTOS on the **STM32F072RB** (NUCLEO-F072RB board), written while following **Laurent Latorre's FreeRTOS tutorials** on [pomad.fr](https://pomad.fr/tutorials/freertos). Bare-metal BSP (registers + CMSIS, no HAL), FreeRTOS kernel, and Percepio TraceRecorder for tracing.

All credit for the course, the approach and the original examples goes to Laurent Latorre. This repository is my own implementation of the exercises, kept as a working base for future RTOS projects. The bare-metal companion repository is [stm32f072-baremetal-tutorials](https://github.com/Aymeric-Dcn/stm32f072-baremetal-tutorials).

## What's inside

A single STM32CubeIDE project that grows tutorial after tutorial. Each commit is one step, and each tutorial ends on a tag.

```
app/            main.c, interrupt handlers, FreeRTOSConfig.h, printf
bsp/            board support (LED, button, console UART, timers...)
FreeRTOS/       FreeRTOS kernel, Cortex-M0 port, heap_1
TraceRecorder/  Percepio TraceRecorder (snapshot, then J-Link RTT streaming)
cmsis/          ARM CMSIS core + ST device files (STM32F072xB)
STM32F072RBTx_FLASH.ld
```

| Tag | Tutorial | Steps |
|---|---|---|
| `00-baremetal-base` | — | bare-metal starting project |
| `01-first-freertos-project` | First FreeRTOS project | kernel added, first tasks |
| `02-tracing-os-events` | Tracing OS events | trace recorder |
| `03-using-delays` | Using delays | wrong delay |
| `04-binary-semaphores` | Binary semaphores | semaphore, semaphore with timeout |
| `05-more-on-delays` | More on delays | uniform delay, odd delay behavior |
| `06-tracing-user-events` | Tracing user events | user events |
| `07-mutexes` | Mutexes | mutex |
| `08-message-queues` | Message queues | queue, queue with pointers |
| `09-interrupts` | Dealing with interrupts | interrupt, context switching, init in task |
| `10-event-groups` | Event groups | two tasks, wait for two bits, return value |
| `11-notifications` | Notifications | as binary semaphore, with data, multiple slots |
| `12-software-timers` | Software timers | OS timer |
| `13-heap-and-stacks` | Heap & stacks sizing | stack memory, heap crash, stack overflow crash |
| `14-trace-streaming` | Trace streaming | J-Link RTT streaming |

Viewing traces needs Percepio Tracealyzer. Tutorial 14 streams over SEGGER RTT, which needs a J-Link probe (or the Nucleo's ST-LINK reflashed as a J-Link).

## Getting started

```bash
git clone https://github.com/Aymeric-Dcn/stm32f072-freertos-tutorials.git
```

In STM32CubeIDE: **File → Import → General → Existing Projects into Workspace**, select the folder, build. Paths are relative, so the folder can live anywhere.

```bash
git checkout 09-interrupts   # go back to a given tutorial
```

## Notes

- Target: STM32F072RBTx, Cortex-M0, 48 MHz, 1 kHz tick, heap_1 (7 KB), GNU Tools for STM32.
- The history was cleaned up when moving from the school GitLab: the startup file is the official `startup_stm32f072xb.s` from ST's CMSIS (v2.3.6) in every commit (the original used the STM32F070xB one, whose vector table lacks e.g. `TIM6_DAC_IRQHandler` and `DMA1_Channel4_5_6_7_IRQHandler`), and the linker script path is now relative.
- FreeRTOS is © Amazon.com (MIT), TraceRecorder © Percepio, CMSIS © ARM and STMicroelectronics, under their own licenses (see file headers).

## Build from the command line

Besides STM32CubeIDE, the project builds with the GNU Arm toolchain alone: `make` produces `build/stm32f072-freertos.elf` and `.bin` (the latest tutorial). GitHub Actions runs the same build on every push.
