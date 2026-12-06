&#x20;                                  Lecture 03: Discrete-Time Signal Operations and Convolution

Overview

In this assignment, I worked with a discrete-time sine wave signal and studied different signal operations. I added random noise to the signal, changed its amplitude, applied a delay, and used convolution with moving-average filters. The goal was to understand how these operations affect a signal and how filtering can reduce noise.



Answers to Questions

1\. Which operation changed the signal amplitude?

The amplitude scaling operation changed the signal amplitude. When the signal was multiplied by 2, the peaks became larger, but the overall shape of the signal stayed the same.



2\. How did the five-sample delay change the signal?

The five-sample delay shifted the signal to the right by five samples. The signal values stayed the same, but the signal appeared later in time.



3\. What does the impulse response h\[n] represent?

The impulse response h\[n] represents the filter coefficients. It describes how the filter responds to an input signal and how neighboring samples are combined during filtering.



4\. How did convolution change the noisy signal?

Convolution smoothed the noisy signal. The random fluctuations became smaller, and the filtered signal looked closer to the original clean signal.



5\. What differences did you observe between the 5-point and 15-point filters?

The 5-point filter reduced noise while keeping most of the original signal shape. The 15-point filter produced a smoother output, but it also reduced the signal peaks more noticeably.



6\. Which filter removed more noise?

The 15-point filter removed more noise because it averages more samples together.



7\. Did the longer filter remove or distort useful signal information?

Yes. The 15-point filter removed more noise, but it also reduced some useful signal information and made the signal flatter.



8\. Which filter would you recommend for this signal? Explain your decision.

I would recommend the 5-point filter. It reduces noise while preserving the shape of the original signal better than the 15-point filter. It provides a good balance between noise reduction and signal quality.



9\. Give one real engineering application for moving-average filtering.

A moving-average filter can be used in temperature monitoring systems. It helps reduce random measurement noise and provides more stable sensor readings.



MATLAB Commands Explained

rng(1) is used to make the random noise reproducible. Running the code again gives the same noise values.



randn(size(n)) generates random noise samples.



zeros(1,delay) creates zeros at the beginning of the signal to produce a delay.



ones(1,5)/5 creates five equal averaging coefficients for the 5-point moving-average filter.



conv(x,h,'same') performs convolution between the signal and the filter while keeping the output length equal to the input length.



saveas(gcf,'filename.png') saves the current figure as a PNG image file.



AI Usage

AI Tool Used

Microsoft Copilot



How I Used It

I used AI to help me understand convolution, moving-average filters, signal delay, and the MATLAB code used in this assignment.



What I Verified or Changed

I checked the MATLAB code, verified the generated figures, and compared the filtered results with the original signal before submission.



How I Verified the Results

I ran the MATLAB script in MATLAB and reviewed all generated plots. I compared the clean signal, noisy signal, and filtered signals to make sure the results were correct.

