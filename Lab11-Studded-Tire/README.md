# Studded Tire Checkpoint

DSP - Image Processing Final Project, by Asif Khan

## 1. Objective

A roadside camera must decide if a car tire is studded or non-studded. In real life the pictures have motion blur, low light and noise. In this project I tested three systems:

1. a classical system (stud detector + HOG/LBP features + SVM),
2. the given YOLO11n-cls model (I did not train it again),
3. a hybrid system (classical preprocessing before YOLO).

I tuned all parameters on the validation set only. I used the test set (74 images) only at the end. The random seed is 42 everywhere. I used an AI assistant to help with the code and the writing, and I checked the results myself.

## 2. Data and setup (Part 0)

- The dataset has 500 images. Train: 175 + 175, validation: 38 + 38, test: 37 + 37 (non-studded + studded). The classes are balanced in every split.
- I never change the original images. Each experiment has its own folder: `data/original`, `data/blur`, `data/lowlight`, `data/restored`. Only a small sample of the images is in this repository. The notebook creates all of them.

Three things that make this task hard:

1. The studs are tiny bright dots, only a few pixels wide.
2. Non-studded winter tires have a dense tread that looks like studs.
3. The images are very different (size, angle, background, light).

![grid](figures/fig_part0_grid.png)

## 3. Classical toolbox and stud detector (Part 1)

I used grayscale, CLAHE, Gaussian filter, Otsu threshold, Canny edges and morphological opening on one studded and one non-studded tire. Threshold and Canny find the whole tread, not the studs. So I made a stud detector: CLAHE, then top-hat, then threshold, then connected components, then a size filter. I tuned the parameters on the validation set.

| Detector | Parameters | Validation accuracy |
|---|---|---|
| v1 | k=15, thr=30, area 3-60, cut=53 blobs | 0.605 |
| v2 (stricter, with shape filter) | k=7, thr=60, area 5-40, cut=90 | 0.579 |

The mean number of blobs per image with v1 is 143.9 for studded and 124.4 for non-studded tires. The two boxplots overlap almost completely. This is a negative result: counting blobs is close to guessing. Winter tires without studs have a dense tread and a shiny rim, and they make as many small bright blobs as real studs. My stricter version v2 was not better. It even counted more blobs on non-studded tires (236.7) than on studded tires (199.4).

Where it works: a stack of studded tires (many studs) and a smooth summer tire (few bright spots). Where it fails: two non-studded winter tires with deep tread were called studded.

![toolbox](figures/fig_part1_toolbox.png)
![boxplot](figures/fig_part1_boxplot.png)
![examples](figures/fig_part1_examples.png)
![examples v2](figures/fig_part1_examples_v2.png)

## 4. Classical classifier (Part 2)

Features: blob statistics (count, mean area, std of area, covered area) from detector v1, an LBP histogram and HOG. Classifier: SVM with RBF kernel. I fitted the scaler and the SVM on the train set only. I chose C and gamma on the validation set: C=10 and gamma=0.001 (validation accuracy 0.671). Test result:

| Accuracy | Precision | Recall | F1 |
|---|---|---|---|
| 0.689 | 0.706 | 0.649 | 0.676 |

Confusion matrix (rows = true class, columns = predicted class): non-studded 27 / 10, studded 13 / 24.

![svm](figures/fig_part2_confusion.png)

## 5. YOLO baseline (Part 3)

I used the given `best.pt` without any change. Studded is the positive class.

| Accuracy | Precision | Recall | F1 | Time per image (Colab CPU) |
|---|---|---|---|---|
| 0.905 | 0.841 | 1.000 | 0.914 | 24.4 ms (median 20.4, std 7.3) |

Confusion matrix: non-studded 30 / 7, studded 0 / 37. All 7 mistakes are false positives. The 6 most confident wrong predictions (confidence 0.68 to 0.97) are all non-studded winter tires with dense tread. They have small bright spots (stones, dirt, highlights, maybe empty stud holes) that look like studs. Some images are also messy scenes, for example a hand with a coin and stacked tires in a garage.

![yolo](figures/fig_part3_confusion.png)
![wrong](figures/fig_part3_wrong.png)

## 6. Simulating the real world (Part 4)

- Motion blur: a horizontal 1 x L kernel where every element is 1/L, with L = 5, 15, 25, 35. L=15 is the reference case.
- Low light: gamma darkening and then Gaussian noise, with two levels (gamma 1.5 + sigma 5, and gamma 2.5 + sigma 15).
- Combined "night-time speeding car": L=15, gamma 2.0, sigma 10 (blur, then darken, then noise).

The seeds are fixed and the images are saved as PNG. I compared them with the originals using PSNR and SSIM:

| Condition | PSNR (dB) | SSIM |
|---|---|---|
| blur L=5 | 23.96 | 0.761 |
| blur L=15 | 19.88 | 0.481 |
| blur L=25 | 18.65 | 0.398 |
| blur L=35 | 17.94 | 0.357 |
| low light g1.5, s5 | 18.73 | 0.835 |
| low light g2.5, s15 | 12.31 | 0.421 |
| combined | 12.77 | 0.261 |

PSNR and SSIM do not always agree. Mild low light has a lower PSNR than blur L=15, but a much higher SSIM. Darkening changes the pixel values but keeps the structure. Blur removes the fine details that we need to see the studs.

![degradation](figures/fig_part4_grid.png)

## 7. Restoration (Part 5)

**Wiener deconvolution.** I wrote it myself with the FFT: G = conj(H) / (|H|^2 + K). I used reflect padding to reduce problems at the image border. I tuned K on the validation set for each blur length. With the correct kernel the images get much better:

| Blur | PSNR before -> after | SSIM before -> after |
|---|---|---|
| L=5 | 23.96 -> 29.68 | 0.761 -> 0.936 |
| L=15 | 19.88 -> 24.00 | 0.481 -> 0.779 |
| L=25 | 18.65 -> 21.86 | 0.398 -> 0.679 |
| L=35 | 17.94 -> 20.67 | 0.357 -> 0.611 |

**Wiener with a wrong kernel (true L=15).** If I assume L=9, PSNR is 18.50 and SSIM is 0.333. If I assume L=21, PSNR is 17.30 and SSIM is 0.331. Both are worse than the blurred image (19.88 dB, SSIM 0.481). The filter divides by the wrong frequency response, so the result gets artefacts. In the figure below, the correct kernel (L=15) gives a sharp image, with only some thin vertical streaks at the left border. With the wrong kernel L=9 some blur stays and wavy vertical stripes appear in the tread. With L=21 it is worse: there are strong repeated ghost edges (ringing) and a checkerboard-like texture, and the studs look distorted. The numbers (PSNR and SSIM) are similar for L=9 and L=21, but the L=21 image looks more damaged to me. A real camera does not know the blur length, so this is a big limitation.

**Low-light restoration.** I used denoising (non-local means), then inverse gamma, then CLAHE. I assume that the gamma value is known. For the combined case I used denoising, inverse gamma, Wiener (L=15) and CLAHE.

| Restoration | PSNR before -> after | SSIM before -> after |
|---|---|---|
| g1.5 s5, gamma only | 18.73 -> 33.96 | 0.835 -> 0.942 |
| g1.5 s5, gamma + CLAHE | 18.73 -> 19.34 | 0.835 -> 0.823 |
| g2.5 s15, gamma only | 12.31 -> 22.63 | 0.421 -> 0.727 |
| g2.5 s15, gamma + CLAHE | 12.31 -> 16.56 | 0.421 -> 0.654 |
| combined, gamma only | 12.77 -> 19.05 | 0.261 -> 0.386 |
| combined, gamma + CLAHE | 12.77 -> 16.22 | 0.261 -> 0.389 |
| combined, full chain | 12.77 -> 17.02 | 0.261 -> 0.476 |

**Does a higher PSNR mean a better image, or an image that is easier to classify?** No, in both cases. CLAHE lowers the PSNR (33.96 -> 19.34 for g1.5), because it changes the contrast on purpose, even if the picture can look clearer to a person. A higher PSNR also did not give a better classification. For g2.5 s15 the PSNR went up from 12.31 to 16.56 dB after gamma + CLAHE, but the YOLO accuracy went down from 0.797 to 0.730. For the combined case PSNR and SSIM went up (12.77 -> 17.02 dB and 0.261 -> 0.476), but the YOLO accuracy went down from 0.703 to 0.608. With the correct Wiener kernel PSNR, SSIM and accuracy all went up together (L=15: 19.88 -> 24.00 dB, accuracy 0.703 -> 0.878).

![wiener](figures/fig_part5_wiener.png)
![lowlight](figures/fig_part5_lowlight.png)

## 8. Robustness experiment (Part 6)

I tested both classifiers on the test set for every condition, with three kinds of input: raw (as degraded), CLAHE only, and restored (from Part 5). Both classifiers were trained only on the original train images.

Test accuracy:

| Classifier | Input | original | L5 | L15 | L25 | L35 | g1.5 s5 | g2.5 s15 | combined |
|---|---|---|---|---|---|---|---|---|---|
| Classical SVM | raw | 0.689 | 0.689 | 0.541 | 0.527 | 0.500 | 0.689 | 0.689 | 0.622 |
| Classical SVM | CLAHE | 0.703 | 0.676 | 0.581 | 0.514 | 0.500 | 0.649 | 0.676 | 0.595 |
| Classical SVM | restored | - | 0.689 | 0.649 | 0.608 | 0.608 | 0.662 | 0.689 | 0.608 |
| YOLO | raw | 0.905 | 0.905 | 0.703 | 0.662 | 0.608 | 0.865 | 0.797 | 0.703 |
| YOLO | CLAHE | 0.878 | 0.865 | 0.703 | 0.635 | 0.581 | 0.878 | 0.851 | 0.649 |
| YOLO | restored | - | 0.932 | 0.878 | 0.784 | 0.743 | 0.824 | 0.730 | 0.608 |

Here is the full table with accuracy, precision, recall, F1 and the 95% bootstrap confidence interval of the accuracy (1000 resamples of the test images):

| classifier | condition | preprocessing | accuracy | precision | recall | F1 | CI95 |
|---|---|---|---|---|---|---|---|
| Classical SVM | original | raw | 0.689 | 0.706 | 0.649 | 0.676 | [0.581, 0.797] |
| YOLO | original | raw | 0.905 | 0.841 | 1 | 0.914 | [0.838, 0.960] |
| Classical SVM | original | clahe | 0.703 | 0.703 | 0.703 | 0.703 | [0.581, 0.811] |
| YOLO | original | clahe | 0.878 | 0.938 | 0.811 | 0.87 | [0.797, 0.946] |
| Classical SVM | blur_L5 | raw | 0.689 | 0.85 | 0.459 | 0.596 | [0.581, 0.797] |
| YOLO | blur_L5 | raw | 0.905 | 0.969 | 0.838 | 0.899 | [0.838, 0.973] |
| Classical SVM | blur_L5 | clahe | 0.676 | 0.81 | 0.459 | 0.586 | [0.568, 0.784] |
| YOLO | blur_L5 | clahe | 0.865 | 1 | 0.73 | 0.844 | [0.784, 0.932] |
| Classical SVM | blur_L5 | restored | 0.689 | 0.733 | 0.595 | 0.657 | [0.581, 0.784] |
| YOLO | blur_L5 | restored | 0.932 | 0.921 | 0.946 | 0.933 | [0.878, 0.986] |
| Classical SVM | blur_L15 | raw | 0.541 | 0.8 | 0.108 | 0.19 | [0.419, 0.662] |
| YOLO | blur_L15 | raw | 0.703 | 0.826 | 0.514 | 0.633 | [0.608, 0.811] |
| Classical SVM | blur_L15 | clahe | 0.581 | 0.875 | 0.189 | 0.311 | [0.459, 0.703] |
| YOLO | blur_L15 | clahe | 0.703 | 0.895 | 0.459 | 0.607 | [0.595, 0.797] |
| Classical SVM | blur_L15 | restored | 0.649 | 0.72 | 0.486 | 0.581 | [0.541, 0.770] |
| YOLO | blur_L15 | restored | 0.878 | 0.967 | 0.784 | 0.866 | [0.811, 0.946] |
| Classical SVM | blur_L25 | raw | 0.527 | 1 | 0.054 | 0.103 | [0.405, 0.649] |
| YOLO | blur_L25 | raw | 0.662 | 0.773 | 0.459 | 0.576 | [0.554, 0.770] |
| Classical SVM | blur_L25 | clahe | 0.514 | 1 | 0.027 | 0.053 | [0.392, 0.635] |
| YOLO | blur_L25 | clahe | 0.635 | 0.812 | 0.351 | 0.491 | [0.527, 0.743] |
| Classical SVM | blur_L25 | restored | 0.608 | 0.7 | 0.378 | 0.491 | [0.486, 0.717] |
| YOLO | blur_L25 | restored | 0.784 | 0.889 | 0.649 | 0.75 | [0.689, 0.878] |
| Classical SVM | blur_L35 | raw | 0.5 | 0 | 0 | 0 | [0.378, 0.622] |
| YOLO | blur_L35 | raw | 0.608 | 0.722 | 0.351 | 0.473 | [0.486, 0.730] |
| Classical SVM | blur_L35 | clahe | 0.5 | 0 | 0 | 0 | [0.378, 0.622] |
| YOLO | blur_L35 | clahe | 0.581 | 0.875 | 0.189 | 0.311 | [0.459, 0.703] |
| Classical SVM | blur_L35 | restored | 0.608 | 0.75 | 0.324 | 0.453 | [0.500, 0.730] |
| YOLO | blur_L35 | restored | 0.743 | 0.821 | 0.622 | 0.708 | [0.649, 0.838] |
| Classical SVM | low_g1.5_s5 | raw | 0.689 | 0.706 | 0.649 | 0.676 | [0.581, 0.784] |
| YOLO | low_g1.5_s5 | raw | 0.865 | 0.787 | 1 | 0.881 | [0.784, 0.946] |
| Classical SVM | low_g1.5_s5 | clahe | 0.649 | 0.667 | 0.595 | 0.629 | [0.527, 0.757] |
| YOLO | low_g1.5_s5 | clahe | 0.878 | 0.868 | 0.892 | 0.88 | [0.797, 0.946] |
| Classical SVM | low_g1.5_s5 | restored | 0.662 | 0.676 | 0.622 | 0.648 | [0.541, 0.770] |
| YOLO | low_g1.5_s5 | restored | 0.824 | 0.853 | 0.784 | 0.817 | [0.743, 0.905] |
| Classical SVM | low_g2.5_s15 | raw | 0.689 | 0.719 | 0.622 | 0.667 | [0.581, 0.797] |
| YOLO | low_g2.5_s15 | raw | 0.797 | 0.712 | 1 | 0.831 | [0.703, 0.878] |
| Classical SVM | low_g2.5_s15 | clahe | 0.676 | 0.697 | 0.622 | 0.657 | [0.568, 0.784] |
| YOLO | low_g2.5_s15 | clahe | 0.851 | 0.771 | 1 | 0.871 | [0.770, 0.932] |
| Classical SVM | low_g2.5_s15 | restored | 0.689 | 0.684 | 0.703 | 0.693 | [0.581, 0.797] |
| YOLO | low_g2.5_s15 | restored | 0.73 | 0.758 | 0.676 | 0.714 | [0.622, 0.838] |
| Classical SVM | combined | raw | 0.622 | 1 | 0.243 | 0.391 | [0.514, 0.743] |
| YOLO | combined | raw | 0.703 | 0.742 | 0.622 | 0.676 | [0.608, 0.811] |
| Classical SVM | combined | clahe | 0.595 | 0.889 | 0.216 | 0.348 | [0.473, 0.716] |
| YOLO | combined | clahe | 0.649 | 0.704 | 0.514 | 0.594 | [0.541, 0.770] |
| Classical SVM | combined | restored | 0.608 | 0.722 | 0.351 | 0.473 | [0.500, 0.730] |
| YOLO | combined | restored | 0.608 | 0.611 | 0.595 | 0.603 | [0.500, 0.716] |

![accuracy vs blur](figures/fig_part6_acc_vs_blur.png)
![hybrid](figures/fig_part6_hybrid.png)

**Which differences are meaningful?** I used a paired bootstrap. A difference is meaningful when the 95% interval of the difference does not include 0. The test set is small, so most small differences are not meaningful.

- YOLO is better than the classical SVM on the original images (+0.216), at L=5 (+0.216), L=15 (+0.162), L=25 (+0.135) and for g1.5 s5 (+0.176). At L=35, g2.5 s15 and combined the difference is not meaningful.
- Wiener restoration helps YOLO at L=15 (+0.176), L=25 (+0.122) and L=35 (+0.135). It also helps the SVM at L=35 (+0.108).
- CLAHE alone changes the YOLO accuracy by a few points, up and down. None of these changes is meaningful.
- The low-light restoration made YOLO worse in the numbers (g2.5 s15 and combined), but these drops are not meaningful.

**Hybrid test (CLAHE or restoration before YOLO):** CLAHE does nothing useful for YOLO. The low-light restoration tends to hurt, but not in a meaningful way. Wiener deblurring helps a lot against blur, but only when the kernel is correct.

## 9. Memo to the city council (Part 7)

**To:** City council  
**From:** Asif Khan  
**Subject:** Studded tire checkpoint pilot

**1. Which system do I recommend?**
I recommend the YOLO model, with a person checking every fine before it is sent. On the 74 test images YOLO had 90.5% accuracy (precision 0.841, recall 1.000, F1 0.914). The classical SVM had only 68.9% (precision 0.706, recall 0.649, F1 0.676). The difference is 0.216 and it is meaningful, because the 95% confidence interval is [0.095, 0.351]. Classical preprocessing did not help YOLO on sharp images. Wiener deblurring helped a lot on blurry images (blur L=15: 0.703 to 0.878), but only because I knew the true blur length. A real camera does not know it, and a wrong kernel made the images worse. So I do not recommend deblurring yet.

**2. Which error is worse?**
I think a false positive is worse, because it fines an innocent driver and makes complaints. A false negative is only one missed fine. YOLO made 7 false positives and 0 false negatives on the test set. I chose the threshold on the validation set with the precision-recall curve: the lowest threshold with precision of at least 0.95. This gave 0.512 (validation precision 0.974, recall 0.974). On the test set it gave the same result as 0.5. The validation set looks easier than the test set (precision 0.974 against 0.841), so the real error is probably higher than validation shows. As an extra check on the test set (not a validated choice), a threshold of 0.971 would remove all 7 false positives, but recall would fall to 0.784, so 8 of 37 studded tires would be missed. Because of this, a human should review every fine, and the threshold should be tuned again with data from the real camera.

**3. When does it stop being reliable?**
I use 0.85 test accuracy as my own limit for "reliable". YOLO is already below it at blur L=15 (0.703), and it gets worse at L=25 (0.662) and L=35 (0.608). Mild low light is fine (0.865), but strong low light gives 0.797 and the night-time speeding car gives 0.703. The classical SVM never reaches 0.85. At L=35 it is at chance level (accuracy 0.500). The camera needs a fast shutter and good light.

**4. Is it fast enough for an edge device?**
YOLO needs 24.4 ms per image on the Colab CPU (median 20.4 ms), about 40 images per second. I did not test on edge hardware, which can be slower, so it must be tested on the real device. It is probably fast enough for one roadside camera.

**5. What data should we collect next?**
Real winter images from the roadside camera, with real motion blur and darkness, snow, rain and dirt, and different angles. We need many more non-studded winter tires with deep tread, because all six of the most confident mistakes were this kind. We also need a bigger test set, because 74 images give wide confidence intervals.

## 10. Limitations

- The test set is small (74 images), so the confidence intervals are wide.
- The blur is synthetic and horizontal, and the Wiener filter uses the exact kernel. The gamma value is also assumed to be known in the low-light restoration.
- I simulated low light with only two levels (g1.5 s5 and g2.5 s15).
- The classical stud detector is weak (60.5% validation accuracy).
- I measured the wrong-kernel effect with PSNR and SSIM, not with YOLO.
- The threshold 0.971 comes from the test set, so it is only an extra analysis.

## 11. How to run the notebook

1. Put the files `best.pt` and `dataset_v2_split-....zip` in a folder called `studded_tire` in your Google Drive.
2. Open `studded_tire.ipynb` in Google Colab and click Runtime, then Run all.
3. The notebook mounts Google Drive, unzips the dataset into `/content/work` and creates all the degraded and restored images there. The whole run takes about 10 to 15 minutes on the Colab CPU.

## 12. Files

- `studded_tire.ipynb` : the notebook (it runs from top to bottom)
- `figures/` : all figures
- `data/original`, `data/blur`, `data/lowlight`, `data/restored` : small samples of the images
