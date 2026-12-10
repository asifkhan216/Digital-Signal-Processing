%% Lab 4: Noise and Filtering
close all;
clear;
clc;

%% Read image
I = im2double(rgb2gray(imread('peppers.png')));

%% 1) Add different noise types
I_gauss = imnoise(I,'gaussian',0,0.01);
I_sp = imnoise(I,'salt & pepper',0.05);

figure;
montage({I, I_gauss, I_sp},'Size',[1 3]);
title('Original | Gaussian Noise | Salt & Pepper Noise');

%% 2) Compute quality metrics
MSE_gauss = immse(I_gauss,I);
MSE_sp = immse(I_sp,I);

fprintf('MSE Gaussian: %.4f\n',MSE_gauss);
fprintf('MSE Salt & Pepper: %.4f\n',MSE_sp);

%% 3) Linear filtering (Average and Gaussian)

% Average filter
h_avg = fspecial('average',3);

I_avg_gauss = imfilter(I_gauss,h_avg,'replicate');
I_avg_sp = imfilter(I_sp,h_avg,'replicate');

% Gaussian filter
h_gauss = fspecial('gaussian',[3 3],0.7);

I_gauss_gauss = imfilter(I_gauss,h_gauss,'replicate');
I_gauss_sp = imfilter(I_sp,h_gauss,'replicate');

%% 4) Nonlinear filtering (Median)

I_med_gauss = medfilt2(I_gauss,[3 3]);
I_med_sp = medfilt2(I_sp,[3 3]);

%% Display filtered images

figure;
montage({I_avg_sp,I_med_sp,I_avg_gauss,I_med_gauss},'Size',[2 2]);
title('Top: Avg vs Median (S&P) | Bottom: Avg vs Median (Gaussian)');

%% 5) Compare metrics after filtering

fprintf('\nAfter Filtering:\n');

fprintf('Salt & Pepper - Average Filter MSE = %.4f\n', ...
    immse(I_avg_sp,I));

fprintf('Salt & Pepper - Median Filter MSE = %.4f\n', ...
    immse(I_med_sp,I));

fprintf('Gaussian Noise - Average Filter MSE = %.4f\n', ...
    immse(I_avg_gauss,I));

fprintf('Gaussian Noise - Median Filter MSE = %.4f\n', ...
    immse(I_med_gauss,I));

%% Optional SNR Calculation

snr_gauss = 10*log10(sum(I(:).^2) / sum((I(:)-I_gauss(:)).^2));

snr_sp = 10*log10(sum(I(:).^2) / sum((I(:)-I_sp(:)).^2));

fprintf('\nSNR Gaussian = %.2f dB\n',snr_gauss);
fprintf('SNR Salt & Pepper = %.2f dB\n',snr_sp);