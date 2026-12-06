Lab 3: Frequency-Domain Filtering with fft2

Introduction

The objective of this lab was to explore frequency-domain image processing using the Fast Fourier Transform (FFT). Different frequency-domain filters were implemented and compared, including low-pass and high-pass filters. The relationship between spatial-domain and frequency-domain filtering was also examined.



1\. Magnitude Spectrum Visualization

The image was transformed into the frequency domain using the Fast Fourier Transform (fft2). The frequency spectrum was shifted to the center using fftshift, and a logarithmic scale was used for visualization.

Result

Screenshot: Original image and centered log-magnitude spectrum.

Observation

The spectrum shows that most image information is concentrated near the center, which represents low-frequency components. Using a logarithmic scale makes the spectrum easier to interpret.



2\. Ideal and Gaussian Low-Pass Filters

Two low-pass filters were created in the frequency domain:

•	Ideal Low-Pass Filter

•	Gaussian Low-Pass Filter

Both filters were designed using the distance from the center frequency.

Observation

The ideal low-pass filter uses a sharp cutoff frequency, while the Gaussian low-pass filter provides a smoother transition between frequencies.



3\. Frequency-Domain Low-Pass Filtering

The low-pass filters were applied to the Fourier-transformed image and converted back to the spatial domain using the inverse Fourier transform.

Result

Screenshot: Original | Ideal Low-Pass | Gaussian Low-Pass

Observation

The ideal low-pass filter introduced ringing artifacts around edges. The Gaussian low-pass filter produced a smoother image with fewer visible artifacts.



4\. High-Pass Filtering

A Gaussian high-pass filter was created as the complement of the Gaussian low-pass filter.

Result

Screenshot: Original | Gaussian High-Pass Result

Observation

The high-pass filter highlighted image edges and fine details while suppressing slowly varying image regions.



5\. Spatial-Domain vs Frequency-Domain Gaussian Filtering

Gaussian filtering was performed both in the spatial domain and in the frequency domain.

Result

Screenshot: Spatial Gaussian Filter | Frequency-Domain Gaussian Filter

Observation

The outputs were very similar. This demonstrates the convolution theorem, which states that convolution in the spatial domain is equivalent to multiplication in the frequency domain.



Reflection Questions

1\. Why does the ideal low-pass filter cause ringing?

The ideal low-pass filter introduces a sharp frequency cutoff. This abrupt change causes oscillations near edges in the spatial domain, which is known as the Gibbs phenomenon.

2\. What does fftshift do visually?

The fftshift function moves the zero-frequency component from the corners of the spectrum to the center. This makes the spectrum easier to visualize and analyze.

3\. When is frequency-domain filtering computationally preferable?

Frequency-domain filtering becomes more efficient when large filter kernels are used. Multiplication in the frequency domain often requires fewer computations than large spatial-domain convolutions.



Conclusion

In this lab, frequency-domain filtering techniques were implemented using the Fast Fourier Transform. The image spectrum was visualized, different low-pass and high-pass filters were tested, and the results of frequency-domain filtering were compared with spatial-domain filtering. The experiments demonstrated how frequency content affects image appearance and how filtering can be performed efficiently in the frequency domain.

&#x09;



