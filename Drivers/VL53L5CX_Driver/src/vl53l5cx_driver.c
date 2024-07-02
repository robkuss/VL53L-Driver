/*
 * @file vl53l5cx_driver.c
 * @brief Source file for VL53L5CX driver.
 *
 * This file contains the function implementations for the VL53L5CX ToF sensor driver.
 *
 * @author Robert Kuss
 */

/*
 * GPIO out STEP & DIR
 */

// Includes
#include <stdlib.h>
#include <stdio.h>
#include <stdint.h>
#include <math.h>
#include "../inc/vl53l5cx_driver.h"

// Defines
#define VL53L5CX_MM_MIN 20
#define VL53L5CX_MM_MAX 337
#define VL53L5CX_NO_TARGET 9999

// Variables
uint8_t is_alive;
int status;

uint8_t resolution;
uint8_t side_length;
//unsigned int pixel_matrix_4x4[4][4] = {0};
unsigned int pixel_matrix[8][8] = {0};
//unsigned int **pixel_matrix;

// Functions

void VL53L5CX_Initialize(
		VL53L5CX_Configuration *p_dev,
		uint8_t resolution,
		uint8_t frequency_hz,
		uint8_t ranging_mode
) {
  status = vl53l5cx_init(p_dev);
  status = vl53l5cx_set_resolution(p_dev, resolution);
  status = vl53l5cx_set_ranging_frequency_hz(p_dev, frequency_hz);
  status = vl53l5cx_set_ranging_mode(p_dev, ranging_mode);

  vl53l5cx_get_resolution(p_dev, &resolution);
  side_length = (uint8_t) sqrt(resolution);
}


void VL53L5CX_Start_Ranging(
		VL53L5CX_Configuration *p_dev
) {
	status = vl53l5cx_start_ranging(p_dev);
}


void VL53L5CX_Get_Ranging_Data(
		VL53L5CX_Configuration	*p_dev,
		VL53L5CX_ResultsData	*p_results
) {
	status = vl53l5cx_get_ranging_data(p_dev, p_results);
}


void VL53L5CX_Print_Ranging_Data(VL53L5CX_Configuration *p_def, VL53L5CX_ResultsData *p_results) {
  uint8_t i, j;
  int index, temp;
  unsigned int value;
  unsigned char brightness;

  // Populate the result matrix with the mm values from the ToF sensor
  for (i = 0; i < side_length; ++i) {
	for (j = 0; j < side_length; ++j) {
	  index = (i << 3) + j;
	  if (p_results->nb_target_detected[index] > 0) {
	    pixel_matrix[side_length - j - 1][i] = p_results->distance_mm[index];
	  } else {
	    pixel_matrix[side_length - j - 1][i] = VL53L5CX_NO_TARGET;
	  }
	}
  }

  /*
  // Mirror the matrix horizontally
  for (i = 0; i < side_length; ++i) {
    for (j = 0; j < side_length / 2; ++j) {
      // Swap the elements in each row
      temp = pixel_matrix[i][j];
      pixel_matrix[i][j] = pixel_matrix[i][side_length - j - 1];
      pixel_matrix[i][side_length - j - 1] = temp;
    }
  }
  */

  // Map the mm values to greyscale values
  for (i = 0; i < side_length; ++i) {
	for (j = 0; j < side_length; ++j) {
	  value = pixel_matrix[i][j];
	  // Brightness from 0 (black) to 255 (white) inclusive
	  brightness = value > VL53L5CX_MM_MAX
		// Black for everything above the range maximum
		? 0
		// Map range of values (0 through 4000) to brightnesses 255 through 0
		: 0xFF - ((uint32_t) value * 0xFF / VL53L5CX_MM_MAX);
	  // Print pixel data in mm; colored using ANSI Control Sequences
	  printf("\033[38;2;%u;%u;%um%04u ", brightness, brightness, brightness, value);
	}
	printf("\r\n");
  }
  printf("\r\n");
}
