################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (12.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Drivers/VL53L5CX_Driver/src/vl53l5cx_driver.c 

OBJS += \
./Drivers/VL53L5CX_Driver/src/vl53l5cx_driver.o 

C_DEPS += \
./Drivers/VL53L5CX_Driver/src/vl53l5cx_driver.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/VL53L5CX_Driver/src/%.o Drivers/VL53L5CX_Driver/src/%.su Drivers/VL53L5CX_Driver/src/%.cyclo: ../Drivers/VL53L5CX_Driver/src/%.c Drivers/VL53L5CX_Driver/src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32G474xx -c -I../Core/Inc -I../Drivers/STM32G4xx_HAL_Driver/Inc -I../Drivers/STM32G4xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32G4xx/Include -I../Drivers/CMSIS/Include -I"C:/Users/49179/OneDrive/Uni/SWTP/vl53l-driver-project/Drivers/VL53L5CX_ULD_API" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-VL53L5CX_Driver-2f-src

clean-Drivers-2f-VL53L5CX_Driver-2f-src:
	-$(RM) ./Drivers/VL53L5CX_Driver/src/vl53l5cx_driver.cyclo ./Drivers/VL53L5CX_Driver/src/vl53l5cx_driver.d ./Drivers/VL53L5CX_Driver/src/vl53l5cx_driver.o ./Drivers/VL53L5CX_Driver/src/vl53l5cx_driver.su

.PHONY: clean-Drivers-2f-VL53L5CX_Driver-2f-src

