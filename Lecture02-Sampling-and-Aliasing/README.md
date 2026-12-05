Lecture 02 - Sampling and Aliasing

Objective

The purpose of this assignment was to study how different sampling frequencies affect a signal. The goal was to understand the Nyquist theorem, sampling frequency, and aliasing.



Nyquist Analysis

Signal frequency:



fmax = 10 Hz



According to the Nyquist Sampling Theorem:



fs ≥ 2 × fmax



fs ≥ 2 × 10



fs ≥ 20 Hz



The minimum sampling frequency is 20 Hz.



Sampling frequencies that satisfy the Nyquist criterion:



20 Hz

25 Hz

50 Hz

100 Hz

The 15 Hz sampling frequency does not satisfy the Nyquist criterion.



Sampling exactly at the Nyquist rate is usually not recommended because small errors or noise can cause problems in signal reconstruction.



Results

15 Hz

The sampled signal does not represent the original signal accurately. Aliasing can be observed.



20 Hz

The signal meets the Nyquist requirement, but the waveform is still not represented very smoothly.



25 Hz

The signal representation is better and follows the original signal more closely.



50 Hz

The sampled signal closely matches the original signal and provides good accuracy.



100 Hz

The sampled signal is very close to the original signal and gives the most accurate representation.



Aliasing Discussion

Aliasing occurs when the sampling frequency is too low compared to the signal frequency. In this assignment, aliasing occurs at 15 Hz because it is below the Nyquist limit of 20 Hz.



Aliasing happens because there are not enough samples to correctly represent the original signal. As a result, the sampled signal may appear to have a different frequency than the real signal.



For a real engineering system, I would recommend using 50 Hz or 100 Hz sampling. These sampling frequencies provide a more accurate representation of the signal and are more robust against measurement errors and noise. Although higher sampling rates require more storage and processing power, they give more reliable results.



Engineering Recommendation

I recommend using 50 Hz sampling frequency. It provides a good balance between accuracy and computational requirements. The signal is represented clearly while keeping processing requirements reasonable.



AI Usage

AI Tool Used

Microsoft Copilot



Prompt(s)

Help me create MATLAB code for a sampling and aliasing assignment. Generate a 10 Hz signal and compare different sampling frequencies.



Summary of AI Response

The AI suggested MATLAB code for generating the original signal, sampling it at different frequencies, and saving the figures.



What I Modified

I checked the generated figures and adjusted the file organization for the assignment.



How I Verified the Results

I ran the MATLAB code and verified that all figures were generated correctly. I also compared the sampled signals with the original signal to confirm the results.

