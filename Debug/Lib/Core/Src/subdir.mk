################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Lib/Core/Src/main.c \
../Lib/Core/Src/platform.c \
../Lib/Core/Src/stm32g4xx_hal_msp.c \
../Lib/Core/Src/stm32g4xx_it.c \
../Lib/Core/Src/syscalls.c \
../Lib/Core/Src/sysmem.c \
../Lib/Core/Src/system_stm32g4xx.c 

OBJS += \
./Lib/Core/Src/main.o \
./Lib/Core/Src/platform.o \
./Lib/Core/Src/stm32g4xx_hal_msp.o \
./Lib/Core/Src/stm32g4xx_it.o \
./Lib/Core/Src/syscalls.o \
./Lib/Core/Src/sysmem.o \
./Lib/Core/Src/system_stm32g4xx.o 

C_DEPS += \
./Lib/Core/Src/main.d \
./Lib/Core/Src/platform.d \
./Lib/Core/Src/stm32g4xx_hal_msp.d \
./Lib/Core/Src/stm32g4xx_it.d \
./Lib/Core/Src/syscalls.d \
./Lib/Core/Src/sysmem.d \
./Lib/Core/Src/system_stm32g4xx.d 


# Each subdirectory must supply rules for building sources it contributes
Lib/Core/Src/%.o Lib/Core/Src/%.su Lib/Core/Src/%.cyclo: ../Lib/Core/Src/%.c Lib/Core/Src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32G474xx -c -I../Lib/Core/Inc -I../Core/Inc -I../Drivers/STM32G4xx_HAL_Driver/Inc -I../Drivers/STM32G4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32G4xx/Include -I../Drivers/CMSIS/Include -I"C:/Users/49179/OneDrive/Uni/SWTP/vl53l-driver-project/Drivers/VL53L5CX_ULD_API" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Lib-2f-Core-2f-Src

clean-Lib-2f-Core-2f-Src:
	-$(RM) ./Lib/Core/Src/main.cyclo ./Lib/Core/Src/main.d ./Lib/Core/Src/main.o ./Lib/Core/Src/main.su ./Lib/Core/Src/platform.cyclo ./Lib/Core/Src/platform.d ./Lib/Core/Src/platform.o ./Lib/Core/Src/platform.su ./Lib/Core/Src/stm32g4xx_hal_msp.cyclo ./Lib/Core/Src/stm32g4xx_hal_msp.d ./Lib/Core/Src/stm32g4xx_hal_msp.o ./Lib/Core/Src/stm32g4xx_hal_msp.su ./Lib/Core/Src/stm32g4xx_it.cyclo ./Lib/Core/Src/stm32g4xx_it.d ./Lib/Core/Src/stm32g4xx_it.o ./Lib/Core/Src/stm32g4xx_it.su ./Lib/Core/Src/syscalls.cyclo ./Lib/Core/Src/syscalls.d ./Lib/Core/Src/syscalls.o ./Lib/Core/Src/syscalls.su ./Lib/Core/Src/sysmem.cyclo ./Lib/Core/Src/sysmem.d ./Lib/Core/Src/sysmem.o ./Lib/Core/Src/sysmem.su ./Lib/Core/Src/system_stm32g4xx.cyclo ./Lib/Core/Src/system_stm32g4xx.d ./Lib/Core/Src/system_stm32g4xx.o ./Lib/Core/Src/system_stm32g4xx.su

.PHONY: clean-Lib-2f-Core-2f-Src

