clc;
clear;
close all;

%% Task 1 - Original Signal

f_signal = 10;               % Signal frequency (Hz)
t = 0:0.001:1;               % Continuous-time vector

x = sin(2*pi*f_signal*t);

figure;
plot(t,x,'b','LineWidth',1.5);
title('Original 10 Hz Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

saveas(gcf,'original_signal.png');

%% Task 2 - Sampling Investigation

sampling_frequencies = [15 20 25 50 100];

for k = 1:length(sampling_frequencies)

    fs = sampling_frequencies(k);

    ts = 0:1/fs:1;
    xs = sin(2*pi*f_signal*ts);

    figure;

    plot(t,x,'b','LineWidth',1.5);
    hold on;

    stem(ts,xs,'r','filled');

    title(['Sampling Frequency = ' num2str(fs) ' Hz']);
    xlabel('Time (s)');
    ylabel('Amplitude');
    legend('Original Signal','Sampled Points');
    grid on;

    saveas(gcf,['sampling_' num2str(fs) 'Hz.png']);

end