# 支持自定义数字水印嵌入的图像处理系统

**简体中文** · [English](README.md)

在 MATLAB GUIDE 双视窗中对照原图与处理结果。系统支持几何变换、滤波、分割和区域测量，也可以将自定义图案经 Arnold 置乱后嵌入图像的离散余弦变换（DCT）系数中。

[GUI 基础应用：五个图像处理实验](docs/image-processing.md) · 用同一张照片练习直方图均衡化、对比度增强、几何变换、加噪与滤波、阈值分割。每个实验都附有操作步骤、效果对比和 MATLAB 代码。

![左侧为 GUIDE 开发流程，右侧为全部界面功能](docs/images/overview-zh.svg)

## 快速运行

需要 MATLAB 和 Image Processing Toolbox。将 MATLAB 当前文件夹切换到项目根目录，执行以下命令。每次执行都会重新复制默认水印，生成的文件保存在独立目录中。

```matlab
root = pwd;
addpath(fullfile(root, 'GUI code'));
out = fullfile(root, 'output');
if ~isfolder(out), mkdir(out); end
copyfile(fullfile(root, 'pic', '68.png'), fullfile(out, '68.png'));
cd(out)
test2
```

1. 点击 **Open**，选择 `../pic/Fig_2.jpg` 或其他 8 位 RGB 图像（JPEG、PNG、BMP）。左窗显示原图，右窗显示处理结果。
2. 点击 **加水印**，生成 `output/lena_mark.jpg`。点击 **提水印**，生成 `output/watermark.jpg`。重复操作会覆盖同名文件。
3. 如需自定义水印，在执行上述命令后，用一张 64 × 64 的 8 位灰度 PNG 替换 `output/68.png`。下次在 `output` 中直接执行 `test2` 即可保留自定义图案。随附的[默认水印](pic/68.png)为 67 × 67，程序读取第一通道左上角的 64 × 64 像素。
4. 切换实验前建议点击 **Reset**。**Save** 将当前图像缓存保存为 JPEG，旋转、镜像、缩放等预览不会更新该缓存。**Exit** 会关闭所有 MATLAB 图窗。

## 水印实验效果

下图摘自《图形用户界面实现》图 6.4 至图 6.6。每组按从左到右的顺序展示。

| 原图 → 嵌入水印后的局部图像 | 含水印图像 → 提取的水印 |
| :---: | :---: |
| ![原图 → 嵌入水印后的局部图像](docs/images/embedded-pair.png) | ![含水印图像 → 提取的水印](docs/images/recovered-pair.png) |

| 原图 → 加噪结果 | 含噪局部图像 → 提取的水印 |
| :---: | :---: |
| ![原图 → 加噪结果](docs/images/noisy-pair.png) | ![含噪局部图像 → 提取的水印](docs/images/degraded-pair.png) |

加噪后仍能辨认出“水”字，但笔画内部和边缘出现了明显斑点。报告仅提供视觉对比，未给出定量鲁棒性指标。

**复现范围**　当前“提水印”回调会在内存中重新嵌入水印，再与输入图像比较。它不会读取已导出的 JPEG。因此，先加噪再点击“提水印”无法复现报告中对嵌入后图像加噪的实验。

### 嵌入与提取原理

- 要处理整幅图，使用 512 × 512 的灰度载体。更大的输入只取第一通道左上角 512 × 512 区域（RGB 图像取红色通道）。任一边不足 512 像素会导致索引越界。
- 对水印做 5 次 Arnold 置乱。将载体划分为 4096 个 8 × 8 块，对每块做二维 DCT，在第 4 行第 5 列的系数上加上 `0.2 × 水印值(p,q)`，再做逆变换。
- 提取时将对应系数减去原图系数，再除以 0.2，最后执行 43 次 Arnold 变换恢复像素排列。

## 其他图像处理实验

用 **Open** 打开 [snake2.png](pic/snake2.png)，点击一次 **伽马变换**。背景变暗，蛇身仍呈黄绿色。RGB 图像只对 HSV 明度做 `V → V³` 变换，灰度图则直接对归一化灰度值做三次方运算。**Save** 可将结果保存为 JPEG，**Reset** 恢复原图。重复点击会在上次结果上继续变换。

伽马对照图由当前 GUI 回调生成，其余三组摘自报告图 6.3。参见[灰度与彩色伽马实验](docs/image-processing.md#contrast)。

| 最近邻旋转 45° | 加噪后中值滤波 |
| :---: | :---: |
| ![最近邻旋转 45°](docs/images/rotation-pair.png) | ![加噪后中值滤波](docs/images/median-pair.png) |

| 彩色伽马变换（HSV，γ = 3） | 多阈值分割 |
| :---: | :---: |
| ![左为原图，右为仅调整明度后仍保留黄绿色的蛇](docs/images/gamma-pair.png) | ![多阈值分割](docs/images/thresholds-pair.png) |

## 工程说明

[回调代码 test2.m](GUI%20code/test2.m) 和 [界面布局 test2.fig](GUI%20code/test2.fig) 需放在同一目录。[pic](pic/) 存放样例输入和输出，[docs/images](docs/images/) 存放流程图和实验对照图。

在项目根目录运行 `runtests('tests/testGamma.m')`，检查彩色和灰度输入的显示结果、保存缓存及原图是否符合预期。

逐通道中值滤波等功能需要 RGB 输入，灰度化或二值化后请先重置。
