/**
 * @file vl53l5cx_driver.h
 * @brief Header file for VL53L5CX driver.
 *
 * This file contains the function declarations for the VL53L5CX ToF sensor driver.
 *
 * @author Robert Kuss
 */

#ifndef VL53L5CX_DRIVER_INC_VL53L5CX_DRIVER_H_
#define VL53L5CX_DRIVER_INC_VL53L5CX_DRIVER_H_

#include "../VL53L5CX_ULD_API/Inc/vl53l5cx_api.h"

// Variables
extern uint8_t is_alive;
extern int status;

/**
 * @brief Initialize and configure the VL53L5CX sensor.
 *
 * This function initializes the VL53L5CX ToF sensor and configures its settings
 * including resolution, ranging frequency, and ranging mode. It must be called
 * before starting the ranging process.
 *
 * @param[in] p_dev Pointer to the VL53L5CX configuration structure.
 * @param[in] resolution Sensor resolution. Valid values depend on the sensor's capabilities.
 * @param[in] frequency_hz Ranging frequency in Hz. Specifies how often the sensor takes measurements.
 * @param[in] ranging_mode Ranging mode. Defines the operational mode of the sensor.
 *
 * @retval 255 in case of error, 0 otherwise
 */
void VL53L5CX_Initialize(VL53L5CX_Configuration *p_dev, uint8_t resolution, uint8_t frequency_hz, uint8_t ranging_mode);

/**
 * @brief Start ranging on the VL53L5CX sensor.
 *
 * This function starts the ranging process on the VL53L5CX ToF sensor. It initiates
 * continuous measurements based on the previously configured settings.
 *
 * @param[in] p_dev Pointer to the VL53L5CX configuration structure.
 *
 * @retval None
 */
void VL53L5CX_Start_Ranging(VL53L5CX_Configuration *p_dev);

/**
 * @brief Retrieve ranging data from the VL53L5CX sensor.
 *
 * This function retrieves the latest ranging data from the VL53L5CX ToF sensor. It
 * stores the results in the provided results data structure.
 *
 * @param[in] p_dev Pointer to the VL53L5CX configuration structure.
 * @param[out] p_results Pointer to the VL53L5CX results data structure.
 *
 * @retval None
 */
void VL53L5CX_Get_Ranging_Data(VL53L5CX_Configuration *p_dev, VL53L5CX_ResultsData *p_results);

/**
 * @brief Print the ranging data from the VL53L5CX sensor.
 *
 * This function prints the ranging data from the VL53L5CX ToF sensor as a 2D grid
 * to the UART. It formats the data to show distances in millimeters and uses ANSI
 * control sequences to color-code the output based on the distance.
 *
 * @param[in] p_dev Pointer to the VL53L5CX configuration structure.
 *
 * @retval None
 */
void VL53L5CX_Print_Ranging_Data(VL53L5CX_Configuration *p_dev, VL53L5CX_ResultsData *p_results);

#endif /* VL53L5CX_DRIVER_INC_VL53L5CX_DRIVER_H_ */

