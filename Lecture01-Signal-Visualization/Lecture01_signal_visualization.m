clc;
clear;
close all;

% Task 1: Create a Sine Wave

A = 1;          % Amplitude
f = 5;          % Frequency (Hz)
t = 0:0.001:1;  % Time (1 second)

signal = A * sin(2*pi*f*t);

figure;
plot(t, signal, 'b', 'LineWidth', 1.5);
title('5 Hz Sine Wave');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;


% Task 2: Compare Different Frequencies

figure;

subplot(3,1,1);
plot(t, sin(2*pi*2*t), 'b');
title('2 Hz Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(3,1,2);
plot(t, sin(2*pi*5*t), 'g');
title('5 Hz Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(3,1,3);
plot(t, sin(2*pi*10*t), 'r');
title('10 Hz Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

saveas(gcf,'frequency_comparison.png');



% Task 3: Compare Different Amplitudes

figure;

f = 5;

subplot(3,1,1);
plot(t, 0.5*sin(2*pi*f*t),'b');
title('Amplitude = 0.5');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(3,1,2);
plot(t, 1*sin(2*pi*f*t),'g');
title('Amplitude = 1');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(3,1,3);
plot(t, 2*sin(2*pi*f*t),'r');
title('Amplitude = 2');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

saveas(gcf,'amplitude_comparison.png');


% Task 4: Add Noise

figure;

clean_signal = sin(2*pi*5*t);

noise = 0.3 * randn(size(t));

noisy_signal = clean_signal + noise;

subplot(2,1,1);
plot(t, clean_signal, 'b');
title('Clean Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
plot(t, noisy_signal, 'r');
title('Noisy Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

saveas(gcf,'clean_vs_noisy_signal.png');
