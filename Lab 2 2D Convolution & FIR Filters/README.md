&#x20;                                   Lab 2: 2D Convolution and FIR Filters (Blur, Sharpen, and Edge Detection)

Name: Asif Khan



Introduction

The purpose of this laboratory exercise was to study 2D convolution and FIR filters in image processing. Different filtering techniques were tested to understand how they affect image quality, edge detection, and sharpening. The lab also introduced convolution kernels, impulse responses, Gaussian filtering, separable filters, and different boundary handling methods.



1\. Delta Image and Impulse Response

In the first part of the lab, a delta image was created by placing a single impulse in the center of an image. A 3×3 averaging filter was then applied using convolution.

Result



The output shows the impulse response of the averaging filter.



images/01\_impulse\_response.png

&#x20;

Observation

The impulse response demonstrates how the filter spreads the value of a single pixel to its neighboring pixels. This shows the behavior of the averaging filter and helps visualize the convolution kernel.



2\. Low-Pass Filtering: Box Filter vs Gaussian Filter

Different low-pass filters were applied to the grayscale image. A 3×3 box filter, a 7×7 box filter, and a Gaussian filter were used for smoothing.

Result

images/02\_blur\_comparison.png

&#x20;

Observation

The 3×3 box filter produced light smoothing while preserving most image details. The 7×7 box filter created a stronger blur and removed more details. The Gaussian filter also smoothed the image but produced a more natural result with fewer visual artifacts.

Discussion

Gaussian filtering is usually preferred over large box filtering because it creates smoother transitions and better frequency characteristics. It reduces noise while preserving image structures more effectively.



3\. Unsharp Masking (Image Sharpening)

Image sharpening was implemented using unsharp masking. First, the image was blurred with a Gaussian filter. The blurred image was then subtracted from the original image to obtain the high-frequency components. These components were added back to the original image.

Result

images/03\_sharpening.png

&#x20;

Observation

The sharpened image contains stronger edges and more visible details. The high-frequency mask highlights image features that were weakened during the smoothing process.



4\. Edge Detection Using Sobel and Laplacian Filters

Sobel and Laplacian operators were applied to detect edges in the image.

Result 



images/04\_edges.png



Observation

The Sobel operator detects edge direction in both horizontal and vertical orientations. The gradient magnitude image combines both responses and highlights object boundaries. The Laplacian filter detects rapid intensity changes and emphasizes image edges.



5\. Correlation and Convolution Comparison

The outputs of MATLAB functions conv2() and imfilter() using convolution mode were compared.

Observation

The maximum difference between the two methods was extremely small. This confirms that both approaches produce nearly identical results when performing the same convolution operation.



6\. Boundary Handling Methods

Different boundary handling options were tested during image filtering.

The following methods were compared:

•	Replicate

•	Symmetric

•	Circular

Result



images/05\_boundary\_handling.png

&#x20;

Observation

The filtering results near the image borders changed depending on the selected boundary method. Replicate extends the border pixels, symmetric mirrors the image content, and circular wraps the image around from the opposite side.



Reflection Questions

1\. Why is Gaussian filtering preferred over a large box low-pass filter?

Gaussian filtering provides smoother results and introduces fewer artifacts than a large box filter. It also has a better frequency response and preserves image features more naturally.

2\. What does separability do for computational cost?

Separability reduces computational complexity because a two-dimensional filter can be implemented as two one-dimensional filtering operations. This decreases the number of calculations and improves efficiency.

3\. How do boundary modes change corners and edges?

Boundary handling methods affect how pixels outside the image are estimated. Different approaches change the appearance of image corners and borders after filtering.





