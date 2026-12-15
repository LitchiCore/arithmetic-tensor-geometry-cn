# 算术张量几何

**第二版 · 2026 年 12 月**　从文具店的订单表开始，学会用矩阵描述线性映射，再看共享号码的几何代价如何受到整除与数值误差的限制。最后四章沿研究文献讲解黎曼猜想的一条证明路线。

[下载合订本 PDF](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-CN-v2.0.0.pdf) · [下载 24 章压缩包](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-chapters-v2.0.0.zip) · [第二版发布页](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/tag/v2.0.0) · [保留的初版](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/tag/v1.0.0)

## 先读哪一段

- **从高中代数起步**　先读第 1 至 3 章。第 2.5 节证明线性映射的矩阵表示定理，第 2.16 节比较三种换基公式，第 2.17 节用矩阵计算多项式的平移。附录 A.4 和 A.5 讲张量积的泛性质和唯一性。
- **追完三角形的问题**　读第 4 至 8 章，再转入第 20 章。先证明平均线长的下界，再用能亲手验算的筛选构造逼近它。
- **走进算术部分**　读第 9 至 17 章。先做第 13.3 节的两份下界计算，再看第 15 章的二次数域例子。
- **挑战研究文献**　第 21 至 24 章从复数和级数开始。关键研究定理均标明引用。书中没有独立复证所有前提，也没有独立运行 Lean 形式化工程。

合订本共 280 页，含前言、导读、24 章正文、4 组附录、72 道章末练习及详解、后记和文献。附录 D 可按概念点击回查。分章 PDF 各自包含本章题解和往返链接。附录和文献收在合订本里。

## 单章 PDF

### 向量、矩阵与共享张量

1. [向量、基与张量的坐标](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-01.pdf)
2. [矩阵与线性映射](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-02.pdf)
3. [矩阵的秩与张量展平](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-03.pdf)
4. [共享张量与凸包半周长](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-04.pdf)

### 投影、谱点与渐近比较

5. [方向投影与切割积分](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-05.pdf)
6. [张量限制与谱泛函](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-06.pdf)
7. [直和与求和不等式](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-07.pdf)
8. [张量幂与渐近比较](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-08.pdf)

### 双误差与算术下界

9. [整除误差与数值误差](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-09.pdf)
10. [行列式与矩阵秩下界](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-10.pdf)
11. [模比较与传递性](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-11.pdf)
12. [张量网络的边界与误差估计](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-12.pdf)

### 主定理与数域上的逼近

13. [双误差下的几何下界](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-13.pdf)
14. [绝对值与乘积公式](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-14.pdf)
15. [数域的迹与有理逼近](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-15.pdf)
16. [插值与数域转移](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-16.pdf)

### 局部比较与应用

17. [局部谱值与整体高度](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-17.pdf)
18. [阿贝尔码与切割秩](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-18.pdf)
19. [向量配置与最大权基](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-19.pdf)
20. [三角形上的渐近构造](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-20.pdf)

### 黎曼猜想的证明路线

21. [黎曼 ζ 函数与欧拉乘积](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-21.pdf)
22. [解析延拓与临界带](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-22.pdf)
23. [零点与素数幂的波动](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-23.pdf)
24. [张量估计与黎曼猜想](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v2.0.0/ATG-24.pdf)

## 编辑与编译

主稿为 [算术张量几何.typ](算术张量几何.typ)，所有插图均由源稿直接绘制。使用 Typst 0.15.2，中文字体为宋体、微软雅黑，拉丁文字为 Georgia，公式为 New Computer Modern Math。

```sh
typst compile 算术张量几何.typ 算术张量几何.pdf
```

也可在安装上述字体的环境下用 Python 运行 `python build_book.py`，需先安装 `typst==0.15.2`。会在 `output/pdf` 生成合订本、分章目录 `分章-v2.0.0` 与中文文件名的分章压缩包。

## 主要研究资料

- [Arithmetic tensor geometry](https://github.com/openai/math/tree/main/preprints/Arithmetic-tensor-geometry-December-11-2026)
- [Euclidean geometry in the asymptotic spectrum of tensors](https://github.com/openai/math/tree/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026)
- [Adelic comparison for tensors and Hodge filtrations](https://github.com/openai/math/tree/main/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026)
- [The extended Riemann hypothesis for Dedekind zeta functions](https://github.com/openai/math/tree/main/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026)
- [Strassen · The asymptotic spectrum of tensors](https://doi.org/10.1515/crll.1988.384.102)
- [Christandl、Vrana、Zuiddam · Universal points in the asymptotic spectrum of tensors](https://arxiv.org/abs/1709.07851)
