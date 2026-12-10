&#x20;                                                        Lab 4 :  Noise and Filtering

&#x20;                                                         Name : Asif Khan

Introduction

In this lab, I studied different types of image noise and filtering techniques. The purpose of the lab was to understand how noise affects image quality and how different filters can be used to reduce noise. I worked with Gaussian noise and Salt \& Pepper noise and compared the performance of average and median filters.



Adding Noise to the Image

First, I converted the image to grayscale and added two different types of noise:



Gaussian noise

Salt \& Pepper noise

The result can be seen in Figure 1.

![image alt](https://github.com/asifkhan216/Digital-Signal-Processing/blob/6cc49a16d2bbeb612486d112bec5c540df9b0270/Lab%204%20%E2%80%94%20Noise%20and%20Filtering/images/Figure1_Noise_Comparison.png)



!images/Figure1\_Noise\_Comparison.png





From the image, I observed that Gaussian noise is distributed across the whole image, while Salt \& Pepper noise appears as random black and white pixels.



Quality Measurement

After adding noise, I calculated the Mean Square Error (MSE) values to measure the difference between the original image and the noisy images.



The MATLAB output is shown below.



![image alt](https://github.com/asifkhan216/Digital-Signal-Processing/blob/1d4de31d80ab2eb5179058a1c0a8f7f1408ef06c/Lab%204%20%E2%80%94%20Noise%20and%20Filtering/images/CommandWindow_Output.png)



The MSE values helped me evaluate how much distortion was introduced by each noise type.



Filtering the Noisy Images

Next, I applied different filtering methods to reduce the noise:



Average Filter

Median Filter

The filtered images are shown in Figure 2.



![image alt](https://github.com/asifkhan216/Digital-Signal-Processing/blob/50827dadaa41a99bcebaa8955a56c7b6769f7dcf/Lab%204%20%E2%80%94%20Noise%20and%20Filtering/images/Figure2_Filter_Comparison.png)



By comparing the results, I noticed that the median filter removed Salt \& Pepper noise very effectively. The average filter also reduced noise, but it made the image look more blurred.



Discussion

The results showed that different filters perform better for different noise types.



For Salt \& Pepper noise, the median filter produced the best result because it removes extreme pixel values while preserving image details.



For Gaussian noise, the average filter produced a lower MSE value than the median filter and gave a smoother result.



Reflection Questions



Which noise is best removed by the median filter? Why?

Salt \& Pepper noise is best removed by the median filter because the noise appears as isolated bright and dark pixels. The median operation removes these pixels while keeping the important image details.



Why does linear filtering blur edges more?

Linear filters use neighboring pixel values to calculate an average. This reduces noise, but it also smooths image edges and fine details, which causes blurring.



How could we design adaptive filters to preserve detail?

Adaptive filters can change their behavior depending on the local image area. They can apply stronger filtering in noisy regions and weaker filtering near edges, helping preserve important details while reducing noise.

