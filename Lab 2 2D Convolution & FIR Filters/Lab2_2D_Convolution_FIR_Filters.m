%% Lab 2: 2D Convolution & FIR Filters
% Student: Asif Khan

close all;
clear;
clc;

scriptFolder = fileparts(mfilename('fullpath'));
if isempty(scriptFolder)
    scriptFolder = pwd;
end

%% Load Image

if exist('peppers.png','file') == 2
    I0 = imread('peppers.png');
    sourceName = 'peppers.png';
else
    I0 = repmat(imread('cameraman.tif'),1,1,3);
    sourceName = 'cameraman.tif';
end

I = im2double(rgb2gray(I0));

fprintf('Source image: %s\n',sourceName);
fprintf('Image size: %d x %d\n',size(I,1),size(I,2));

%% --------------------------------------------------------------------
%% 1. Delta Image and Impulse Response

delta = zeros(101,101);
delta(51,51) = 1;

h_avg = ones(3,3)/9;

H_vis = conv2(delta,h_avg,'same');

fig = figure('Color','w');
imagesc(H_vis);
axis image off;
colorbar;
title('Impulse Response of 3x3 Average Filter');

exportgraphics(fig,...
    fullfile(scriptFolder,'01_impulse_response.png'),...
    'Resolution',180);

%% --------------------------------------------------------------------
%% 2. Low Pass Filtering (Box vs Gaussian)

h_box3 = ones(3,3)/9;
h_box7 = ones(7,7)/49;

sigma = 1.2;

g1d = fspecial('gaussian',[1 7],sigma);
h_gauss = g1d' * g1d;

I_box3 = imfilter(I,h_box3,'replicate');
I_box7 = imfilter(I,h_box7,'replicate');
I_gauss = imfilter(I,h_gauss,'replicate');

fig = figure('Color','w');
montage({I,I_box3,I_box7,I_gauss},'Size',[1 4]);
title('Original | Box 3x3 | Box 7x7 | Gaussian');

exportgraphics(fig,...
    fullfile(scriptFolder,'02_blur_comparison.png'),...
    'Resolution',180);

%% --------------------------------------------------------------------
%% 3. Unsharp Masking (Sharpening)

I_blur = imfilter(I,h_gauss,'replicate');

mask = I - I_blur;

gain = 1.0;

I_sharp = I + gain*mask;
I_sharp = max(min(I_sharp,1),0);

fig = figure('Color','w');
montage({I,I_blur,mat2gray(mask),I_sharp},...
    'Size',[1 4]);

title('Original | Blur | High Frequency Mask | Sharpened');

exportgraphics(fig,...
    fullfile(scriptFolder,'03_sharpening.png'),...
    'Resolution',180);

%% --------------------------------------------------------------------
%% 4. Edge Detection

h_sobel_x = fspecial('sobel');
h_sobel_y = h_sobel_x';

Gx = imfilter(I,h_sobel_x,'replicate');
Gy = imfilter(I,h_sobel_y,'replicate');

Gmag = hypot(Gx,Gy);

h_lap = fspecial('laplacian',0.2);
I_lap = imfilter(I,h_lap,'replicate');

fig = figure('Color','w');

montage({mat2gray(Gx),...
         mat2gray(Gy),...
         mat2gray(Gmag),...
         mat2gray(I_lap)},...
         'Size',[1 4]);

title('Sobel Gx | Sobel Gy | Gradient Magnitude | Laplacian');

exportgraphics(fig,...
    fullfile(scriptFolder,'04_edges.png'),...
    'Resolution',180);

%% --------------------------------------------------------------------
%% 5. Correlation vs Convolution

C1 = conv2(I,h_box3,'same');

C2 = imfilter(I,h_box3,'conv','same');

diff_val = max(abs(C1(:)-C2(:)));

fprintf('\n');
fprintf('Max difference (conv2 vs imfilter): %g\n',diff_val);

%% --------------------------------------------------------------------
%% 6. Boundary Handling

I_rep = imfilter(I,h_box7,'replicate');
I_sym = imfilter(I,h_box7,'symmetric');
I_cir = imfilter(I,h_box7,'circular');

fig = figure('Color','w');

montage({I_rep,I_sym,I_cir},'Size',[1 3]);

title('Replicate | Symmetric | Circular');

exportgraphics(fig,...
    fullfile(scriptFolder,'05_boundary_handling.png'),...
    'Resolution',180);

%% --------------------------------------------------------------------
%% 7. Save Reflection Answers

reportFile = fullfile(scriptFolder,...
    'lab2_reflections.txt');

fid = fopen(reportFile,'w');

fprintf(fid,'LAB 2 REFLECTIONS\n\n');

fprintf(fid,...
'1. Gaussian filtering is preferred because it produces smoother results and fewer artifacts than a large box filter.\n\n');

fprintf(fid,...
'2. Separability reduces computational cost because a 2D filter can be implemented as two 1D filtering operations.\n\n');

fprintf(fid,...
'3. Boundary handling changes image borders. Replicate repeats edge pixels, symmetric mirrors image content, and circular wraps the image around.\n');

fclose(fid);

%% --------------------------------------------------------------------
%% Summary

disp(' ');
disp('Lab 2 completed successfully.');
disp('Saved files:');
disp('01_impulse_response.png');
disp('02_blur_comparison.png');
disp('03_sharpening.png');
disp('04_edges.png');
disp('05_boundary_handling.png');
disp('lab2_reflections.txt');