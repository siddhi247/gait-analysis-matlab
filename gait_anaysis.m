% Data Preparation
filename = 'HuGaDB_v2_various_01_14.csv';  
data = readmatrix(filename);    % Load the CSV data as a matrix

% Select only the walking segment (rows 2 to 667), Z-axis is column 4
z_raw = data(2:667, 4);

% ADC Conversion Parameters
max_adc = 32767;    % 16-bit signed integer
range_g = 2;        % ±2g sensor range
g_val = 9.81;       % m/s^2

% Convert raw ADC values to acceleration in m/s^2
accel_g = (z_raw / max_adc) * range_g;      % in 'g'
az = accel_g * g_val;                       % in m/s^2

% Step 2: Filtering (Butterworth Low-Pass)
fs = 59;    % Sampling frequency (Hz)
fc = 6;     % Cutoff frequency (Hz)
Wn = fc / (fs/2);   % Normalized cutoff frequency

[b, a] = butter(4, Wn, 'low');  % Design 4th-order Butterworth low-pass filter

% Display filter coefficients
disp('Numerator coefficients (b):');
disp(b);
disp('Denominator coefficients (a):');
disp(a);

% Plot poles and zeros
figure;
zplane(b, a);
title('Pole-Zero Plot of 4th-Order Butterworth Filter');

% Plot frequency response (magnitude and phase)
figure;
freqz(b, a, 512, fs);
title('Frequency Response of 4th-Order Butterworth Filter');

az_filt = filtfilt(b, a, az);         % Zero-phase filtering


% Stride (Heel Strike) Event Detection
minDist = round(0.4 * fs);    % Min distance between strikes (0.4 sec)
threshold = 0.5 * g_val;      % Example threshold: tune for your data

% Find negative peaks (heel strikes)
[pks, locs] = findpeaks(-az_filt, ...
    'MinPeakHeight', threshold, ...
    'MinPeakDistance', minDist);

heel_strike_idx = locs;
heel_strike_times = (locs - 1) / fs;   % Time (s) of each heel strike

% Step 5: Stride Parameter Calculations
stride_times = diff(heel_strike_times);     % Seconds between strikes
stride_freq = 1 ./ stride_times;            % Hz, stride frequency per stride
cadence = mean(stride_freq) * 120;          % steps/min, typical reporting

% Step 6: Plot Data and Validation
time = (0:length(az_filt)-1) / fs;
figure;
plot(time, az_filt, 'b-'); hold on;
plot(heel_strike_times, az_filt(heel_strike_idx), 'ro');
xlabel('Time (s)');
ylabel('Filtered Acceleration (m/s^2)');
title('Right Foot Z Acceleration with Detected Heel Strikes');
legend('Filtered a_z', 'Heel Strikes');

% Print Out Stride Time & Frequency Results
disp("Stride Times (s):");
disp(stride_times');
disp("Stride Frequency (Hz):");
disp(stride_freq');
disp(['Mean cadence (steps/min): ', num2str(cadence)]);


