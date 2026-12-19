# Image processing and custom watermarking in MATLAB

[简体中文](README_ch.md) · **English**

Compare an image with its processed version in a MATLAB GUIDE interface. The watermark demo scrambles a small image with an Arnold transform and embeds it in discrete cosine transform (DCT) coefficients.

[GUI basics: five hands-on experiments](docs/image-processing.md) · Explore histograms, contrast, geometry, noise filtering and segmentation on one photograph, with side-by-side results and MATLAB examples.

![GUIDE development workflow and all GUI controls](docs/images/overview-en.svg)

## Run the demo

Use MATLAB with Image Processing Toolbox. Start in the repository root. The commands refresh the working copy of the watermark and keep generated files separate from the examples.

```matlab
root = pwd;
addpath(fullfile(root, 'GUI code'));
out = fullfile(root, 'output');
if ~isfolder(out), mkdir(out); end
copyfile(fullfile(root, 'pic', '68.png'), fullfile(out, '68.png'));
cd(out)
test2
```

1. Click **Open** and select `../pic/Fig_2.jpg` or another 8-bit RGB image (JPEG, PNG or BMP). The left pane shows the original. The right pane shows the result.
2. Click **加水印** (embed) to write `output/lena_mark.jpg`. Click **提水印** (recover) to write `output/watermark.jpg`. Repeated runs overwrite these files.
3. To use your own mark, replace `output/68.png` with a 64 × 64 8-bit grayscale PNG **after** setup. Run `test2` from `output` to reuse it. The bundled [mark](pic/68.png) is 67 × 67. The code reads the upper-left 64 × 64 samples of its first channel.
4. Use **Reset** between experiments. **Save** writes the current image buffer as JPEG. Rotation, mirroring, scaling and some other previews do not update that buffer. **Exit** closes all MATLAB figures.

## Watermark results

These pairs come from the project report *图形用户界面实现*, figures 6.4–6.6. Each pair reads left to right.

| Original → marked region | Marked region → recovered mark |
| :---: | :---: |
| ![Original → marked region](docs/images/embedded-pair.png) | ![Marked region → recovered mark](docs/images/recovered-pair.png) |

| Original → noisy image | Noisy region → degraded mark |
| :---: | :---: |
| ![Original → noisy image](docs/images/noisy-pair.png) | ![Noisy region → degraded mark](docs/images/degraded-pair.png) |

The strokes of 水 remain recognizable after noise, but speckles appear inside the strokes and along their edges. The report provides a visual comparison only.

**Reproduction limit.** The recovery callback embeds the mark again in memory and compares that result with its input. It never loads the exported JPEG. Adding noise before clicking recovery therefore cannot reproduce the report’s post-embedding noise test.

### How embedding works

- Use a 512 × 512 grayscale host for a full-frame result. Larger inputs contribute only the upper-left 512 × 512 region of the first channel (red for RGB). Smaller inputs in either dimension cause an indexing error.
- Scramble the mark for five Arnold iterations. Split the host into 4,096 blocks of 8 × 8 pixels. Add `0.2 × mark(p,q)` to coefficient `(4,5)` of each block and apply the inverse DCT.
- Recover each sample by subtracting the original coefficient and dividing by 0.2. Another 43 Arnold iterations restore the spatial order.

## Other experiments

Figure 6.3 shows four examples. The median-filter example still contains visible color noise. The gamma transform darkens the background, while multilevel thresholding separates the mountain ridges into tonal regions.

| Nearest-neighbor rotation (45°) | Median filtering after noise |
| :---: | :---: |
| ![Nearest-neighbor rotation (45°)](docs/images/rotation-pair.png) | ![Median filtering after noise](docs/images/median-pair.png) |

| Gamma transform (γ = 3) | Multilevel thresholding |
| :---: | :---: |
| ![Gamma transform (γ = 3)](docs/images/gamma-pair.png) | ![Multilevel thresholding](docs/images/thresholds-pair.png) |

## Implementation notes

Keep [test2.m](GUI%20code/test2.m) and [test2.fig](GUI%20code/test2.fig) together. The former contains the callbacks and the latter defines the controls. [pic](pic/) contains example inputs and outputs. [docs/images](docs/images/) contains the diagrams and report excerpts.

Some tools require RGB input, including channel-wise median filtering. Reset after converting to grayscale or binary.
