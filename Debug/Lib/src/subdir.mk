################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Lib/src/vl53l5cx_driver.c 

OBJS += \
./Lib/src/vl53l5cx_driver.o 

C_DEPS += \
./Lib/src/vl53l5cx_driver.d 


# Each subdirectory must supply rules for building sources it contributes
Lib/src/%.o Lib/src/%.su Lib/src/%.cyclo: ../Lib/src/%.c Lib/src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32G474xx -c -I../Core/Inc -I../Lib/inc -I../Drivers/STM32G4xx_HAL_Driver/Inc -I../Drivers/STM32G4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32G4xx/Include -I../Drivers/CMSIS/Include -I"C:/Users/49179/OneDrive/Uni/SWTP/vl53l-driver-project/Drivers/VL53L5CX_ULD_API" -I../Lib/src -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Lib-2f-src

clean-Lib-2f-src:
	-$(RM) ./Lib/src/vl53l5cx_driver.cyclo ./Lib/src/vl53l5cx_driver.d ./Lib/src/vl53l5cx_driver.o ./Lib/src/vl53l5cx_driver.su

.PHONY: clean-Lib-2f-src

