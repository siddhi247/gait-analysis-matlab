# gait-analysis-matlab

# Gait Analysis using Accelerometer Data
Analysis of walking patterns using accelerometer data with heel strike detection and stride parameter estimation.

## Overview
This project processes accelerometer data to detect heel strike events and analyze basic gait parameters such as stride time, frequency, and cadence.

## Method
- Raw sensor data is converted from ADC values to acceleration (m/s²)
- A 4th-order Butterworth low-pass filter is applied to remove noise
- Heel strike events are detected using peak detection on the filtered signal
- Stride parameters are calculated from detected events

## Output

### Pole-Zero Plot
Shows the stability and characteristics of the designed Butterworth filter.

![Pole Zero Plot](images/pole_zero_plot.png)

### Frequency Response
Displays the magnitude and phase response of the filter.

![Frequency Response](images/frequency_response.png)

### Heel Strike Detection
Detected heel strikes from filtered Z-axis acceleration data.

![Heel Strike Detection](images/heel_strike_detection.png)

## Data
This project uses the HuGaDB (Human Gait Database).

Source:
https://www.kaggle.com/datasets/romanchereshnev/hugadb-human-gait-database

Note: The dataset is not included in this repository. Download the required CSV file and place it in the project folder before running the code.

## How to Run
1. Open MATLAB or MATLAB Online
2. Place the dataset CSV file in the project directory
3. Run `gait_analysis.m`
