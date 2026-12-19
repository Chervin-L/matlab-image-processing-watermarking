# GUI 基础应用：用一张照片做五个图像处理实验

[项目首页](../README_ch.md) · [English README](../README.md) · [GUI 回调代码](../GUI%20code/test2.m)

从[校园照片](../pic/Fig_2.jpg)里选三个观察点：天空的明暗层次、塔尖的细线、楼体的窗框。每次只改一个条件，看看哪些细节更清楚了，哪些被抹掉了。

[直方图](#histogram) · [对比度](#contrast) · [几何变换](#geometry) · [加噪与滤波](#noise) · [阈值分割](#thresholds)

**准备图片**　将 MATLAB 当前文件夹切换到项目根目录，运行下列代码，生成灰度图和一张供水印实验使用的 512 × 512 载体。需要 Image Processing Toolbox。

**在 GUI 中操作**　按[快速运行](../README_ch.md#快速运行)启动 `test2`。用 **Open** 打开 `output/campus-gray.png` 做实验 1、2，再打开 `pic/Fig_2.jpg` 做实验 3–5。路径均相对项目根目录。左窗保留原图，右窗显示结果。每组实验前点 **Reset**。

**在 MATLAB 中复现**　运行下列代码后，可独立运行任意一节的示例。配图由示例代码生成。为便于比较，部分实验统一了输入通道或调整了参数，和 GUI 的默认设置有所区别。

**Quick start** · Run the setup below from the repository root, then try any example independently. In the [GUI](../README.md#run-the-demo), open `output/campus-gray.png` for experiments 1–2 and `pic/Fig_2.jpg` for 3–5. Press **Reset** between experiments.

```matlab
I = imread(fullfile('pic', 'Fig_2.jpg'));
G = rgb2gray(I);
if ~isfolder('output'), mkdir('output'); end
imwrite(G, fullfile('output', 'campus-gray.png'));
imwrite(imresize(G, [512 512]), fullfile('output', 'campus-host.png'));
```

<a name="histogram"></a>

## 1. 直方图均衡化 · Histogram equalization

打开灰度图，点 **直方图均衡化**。右图中云朵与天空的反差更大，但天空顶部也出现了色带。下方直方图的横轴从黑到白，纵轴是各灰度值的像素数。均衡化把原来挤在一起的灰度拉开，但同一灰度的像素仍会一起移动，所以右图仍有尖峰和空隙。

![左侧为灰度原图及直方图，右侧为均衡化后的图像及直方图，两图使用相同坐标范围](images/basics-histogram.png)

**Try it** · Click **直方图均衡化**. Compare the sky before and after equalization. Pixels with identical intensities stay together, so the histogram need not become flat.

<details>
<summary>MATLAB · 对比 histeq 与手写累计分布映射 / Compare two mappings</summary>

```matlab
E = histeq(G, 256);
counts = imhist(G);
lut = uint8(255 * cumsum(counts) / numel(G));
manual = lut(double(G) + 1);
figure; montage({G, E, manual}, 'Size', [1 3])
figure; subplot(1,2,1); imhist(G)
subplot(1,2,2); imhist(E)
```

`lut` 把灰度值映射到它在累计分布中的位置。MATLAB 下标从 1 开始，因此灰度 0 要查第 1 项。`histeq` 按目标直方图匹配，两种结果不必逐像素相同。

</details>

<a name="contrast"></a>

## 2. 分段灰度与伽马变换 · Contrast

仍用灰度图。点一次 **伽马变换**，观察左侧背光的楼体，再点 **Reset → 分段灰度变换**。前者对归一化亮度做幂运算，后者可以只拉大指定灰度区间的差异。

![从左到右为伽马 0.5、1、2、3、5，同一座楼的暗部逐渐变黑](images/basics-gamma.png)

**Try it** · **伽马变换** uses γ = 3. From left to right: 0.5, 1 (original), 2, 3 and 5. Compare the windows in the shadows.

例如，亮度为 0.5 的像素在 γ = 0.5 时变为约 0.71，在 GUI 固定的 γ = 3 时只剩 0.125。要看清阴影里的窗框，可以先试小于 1 的 γ。

<details>
<summary>MATLAB · 调整 γ 和分段斜率 / Tune the tone curves</summary>

```matlab
gammas = [0.5 1 2 3 5];
views = arrayfun(@(g) imadjust(G, [], [], g), gammas, 'UniformOutput', false);
figure; montage(views, 'Size', [1 5])

% Stretch input levels 50–160 across 10%–90% of the output range.
piecewise = interp1([0 50 160 255], [0 0.1 0.9 1], double(G));
figure; imshowpair(G, im2uint8(piecewise), 'montage')
```

</details>

### 彩色拓展 · Gamma on RGB images

用 **Open** 重新打开 `pic/Fig_2.jpg`，点一次 **伽马变换**。观察蓝色天空与橙色墙面：它们变暗了，但仍能分辨颜色。GUI 将 RGB 转为 HSV，只把明度 `V` 变为 `V³`，再转回 RGB。色相和饱和度在运算时保持不变，转换为 8 位图像时很暗的颜色可能因舍入而丢失细节。

**Save** 保存当前结果。再次点击 **伽马变换** 会对已变暗的图像继续处理；比较不同参数或进入下一组实验前，请先点 **Reset**。

**Try it** · Open the RGB photo and click **伽马变换** once. Only the HSV value channel is cubed. **Save** exports the color result; **Reset** restores the original. See the [snake example](../README.md#other-experiments).

<details>
<summary>MATLAB · 只调整 HSV 明度 / Adjust value only</summary>

```matlab
hsvImage = rgb2hsv(im2double(I));
hsvImage(:,:,3) = hsvImage(:,:,3).^3;
colorGamma = im2uint8(hsv2rgb(hsvImage));
figure; imshowpair(I, colorGamma, 'montage')
```

</details>

<a name="geometry"></a>

## 3. 旋转、镜像与缩放 · Geometry

重新打开 RGB 原图。先点 **水平镜像**，看塔尖从左边移到哪一边，再试 **垂直镜像** 和 **放缩**。旋转时，GUI 的两种方法都固定为 45°，但双线性回调会先转灰度。下图用同一块灰度图、同一角度比较，排除颜色差异。

![塔尖局部放大：未旋转、最近邻旋转 45°、双线性旋转 45°](images/basics-rotation.png)

**Try it** · Compare **最近邻域法旋转** and **双线性二插法旋转**. The close-ups show the original, nearest neighbor and bilinear interpolation. Look along the diagonal mast.

最近邻直接取最近的像素，斜线容易出现阶梯。双线性插值按距离混合周围四个像素，边缘更平滑，也可能变软。旋转、镜像和缩放只更新预览，**Save** 不会保存这些变换。

<details>
<summary>MATLAB · 同角度比较，再试平移、放大和 30° 旋转 / Compare and transform</summary>

```matlab
detail = G(321:416, 186:281);
rotNN = imrotate(detail, 45, 'nearest', 'crop');
rotBL = imrotate(detail, 45, 'bilinear', 'crop');
figure; imshow([detail rotNN rotBL], 'InitialMagnification', 400)

shifted = imtranslate(I, [60 30]);
larger = imresize(I, 1.5);
rotated = imrotate(I, 30, 'bilinear', 'loose');
figure; montage({I, fliplr(I), flipud(I), shifted, larger, rotated}, ...
    'Size', [2 3], 'ThumbnailSize', [300 300])
```

`crop` 保留原尺寸，`loose` 扩大画布以容纳旋转后的整幅图。平移和 30° 旋转是命令行扩展实验。拼图会缩放各缩略图，可用 `size(larger)` 核对放大后的尺寸。

</details>

<a name="noise"></a>

## 4. 加噪与滤波 · Noise and filtering

在 RGB 原图上点 **椒盐噪声 → 中值滤波**。再点 **Reset → 椒盐噪声 → 均值滤波**。两次加噪的位置是随机的。为公平比较，下图从同一份含噪图分别做两种滤波，窗口都是 3 × 3。

![同一组楼体窗户局部：椒盐噪声、均值滤波、中值滤波](images/basics-noise.png)

**Try it** · Compare **均值滤波** (mean) and **中值滤波** (median) on the same noisy crop. Look for isolated specks on the wall and blur along the window frames.

RGB 图像的三个通道分别受到干扰，墙面上能看到彩色斑点。均值会把孤立噪点摊到邻近像素上，中值通常能去掉这些极端值。换成 **高斯噪声**，再看墙面和窗框。GUI 的椒盐噪声密度为 `0.02`，高斯噪声均值为 `0`、方差为 `0.01`。两种噪声的参数含义不同。

<details>
<summary>MATLAB · 固定噪声样本，改变窗口 / Filter one noisy image twice</summary>

```matlab
state = rng;
rng(42, 'twister')
noisy = imnoise(I, 'salt & pepper', 0.02);
gaussian = imnoise(I, 'gaussian', 0, 0.01);
rng(state)

k = 3;
avg = imfilter(noisy, fspecial('average', [k k]), 'replicate');
med = noisy;
for c = 1:3
    med(:,:,c) = medfilt2(noisy(:,:,c), [k k]);
end
rows = 439:630;
cols = 273:464;
figure; imshow([noisy(rows,cols,:) avg(rows,cols,:) med(rows,cols,:)])
```

把 `k` 改为 `5` 或 `7`，检查去噪的同时损失了多少窗框细节。也可把椒盐密度依次改为 `0.2`、`0.5`、`0.8`，或在滤波前设置 `noisy = gaussian;`。GUI 的中值滤波逐个处理 RGB 通道，不能直接接在二值化之后。

</details>

<a name="thresholds"></a>

## 5. 大津法与多阈值分割 · Thresholding

在 RGB 原图上点 **全局阈值**，观察屋顶和天空能否分开。点 **Reset → 多阈值**，再看云层和楼体。大津法（Otsu）选择使两组像素类间方差最大的阈值；它只依据亮度分组，所以亮窗和天空也可能被分到同一类。

![同一幅灰度图的原图、大津法二值结果、自动多阈值四级结果和手动阈值四级结果](images/basics-thresholds.png)

**Try it** · Compare **全局阈值** and **多阈值**. The MATLAB examples show grayscale, Otsu, four automatic levels and four manually chosen levels. Check whether the windows and sky share a class.

上图统一从灰度图计算阈值。样例的单阈值为 **126**（8 位灰度），自动三阈值为 **79、128、170**。GUI 的多阈值回调则固定中间分界为 `161`，再向两侧分别寻找阈值，输出亮暗顺序也与示例不同。

<details>
<summary>MATLAB · 比较自动阈值和手动阈值 / Choose the boundaries</summary>

```matlab
t = graythresh(G);
bw = imbinarize(G, t);
cuts = multithresh(G, 3);
levels = uint8([0 85 170 255]);
auto = imquantize(G, cuts, levels);
fixed = imquantize(G, [64 128 192], levels);
disp(255 * t)
disp(cuts)
figure; montage({G, uint8(bw)*255, auto, fixed}, 'Size', [1 4])
```

`graythresh` 返回 0 到 1 的归一化阈值；`multithresh` 在本例中返回 8 位灰度值。改动手动阈值时，先固定前两个，只改变第三个，观察最亮的云层怎样变化。

</details>

## 回到水印实验 · Back to watermarking

用 **Open** 打开准备阶段生成的 `output/campus-host.png`，再按[水印实验步骤](../README_ch.md#快速运行)操作。**加水印** 只读取图像缓存第一通道左上角的 512 × 512 区域。原照片为 719 × 719，直接使用会截掉右侧和下方的画面。预先缩小并保存为灰度图，才能让整幅照片参与嵌入。

For a full-frame [watermark demo](../README.md#run-the-demo), open the saved 512 × 512 grayscale image. The GUI zoom preview does not resize the input buffer.
