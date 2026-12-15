# 算术张量几何

**第三版修订本 · 全三卷**　从一张被遮住一格的订单表开始，学会用矩阵记录线性映射，追踪张量在不同地点之间转换的代价，再看整除误差和数值误差怎样改变结论。最后一卷从调和级数重新起步，沿研究文献讨论黎曼猜想。

[合订本 PDF · 562 页](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-CN-v3.1.0.pdf) · [24 份单章 PDF 压缩包](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-chapters-v3.1.0.zip) · [本次修订的全部文件](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/tag/v3.1.0)

| 分卷下载 | 章节 | PDF 页数 | 章末题数 | 卷首问题 |
| --- | --- | ---: | ---: | --- |
| [第一卷　基础与张量](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-Vol-1-v3.1.0.pdf) | 1 至 8 | 194 | 106 | 两张收据为什么仍然定不出单价？ |
| [第二卷　算术张量几何](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-Vol-2-v3.1.0.pdf) | 9 至 20 | 267 | 134 | 允许整圈误差后，秩为 1 的表能逼近单位阵吗？ |
| [第三卷　黎曼猜想的研究路线](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-Vol-3-v3.1.0.pdf) | 21 至 24 | 147 | 61 | 级数已经发散，函数怎么还能往外延伸？ |

三卷分别编排页码，保留全书的章号、节号和文献编号。各卷都有前言、卷首问题、本卷目录、附录、题解和参考文献。合订本收录 301 道习题，分为基础计算、概念辨析、方法选择和独立证明。点击题号看详解，点击解答编号返回题目。单章 PDF 也保留这组跳转。

## 这次改了什么

- 第 2.16 节先展示为什么只用对角矩阵验算会漏掉错误。章末第 14 至 16 题改用两组不同的斜基，第 23 题用换基前后的总分做交叉检查。
- 第 7.5 节用三根独立二值线检验切割下界。第 8.2 节讨论谁先选上界，以及取极限以后严格不等号为什么可能变为等号。附录 B.3 从一道平均数问题倒推出辅助函数。
- 第 11.1 节和第 14.5 节对照同一个分数辨别两种高度。第 19.3 节区分矩阵外积和楔积。第 20 章第 9 题加入同一堆中出现三项等差数列的进位反例。
- 第 23 章第 10 题分开检验原来的区间、裁剪后只剩一个点的区间与真正首尾相接的区间。

- 新增八组共 14 页数学史和亲历记录。合订本书内第 8 页有专题目录，三卷各有对应入口。沿着算筹、张量分解、快速矩阵乘法、素数幂、球面构造、巴塞尔问题和零点计数读下去，每一处都可以回查资料。
- 第 24 章书内第 448 至 452 页讨论黎曼猜想的研究历程、Anthropic 的 Claude、OpenAI 的 ChatGPT 和数学家的亲历记录。用涂色、重数计数和改动一个量词的小题，区分比例下界、形式核验与读懂证明。
- 参考 Antigravity 按高中生视角提出的模拟试读意见，补足张量积的两种坐标排列、消元选列、切割时删去矛盾行、有限处的权重和极限反证中的量词。模拟试读不能代替真人反馈。

读到卡住的地方，可以在[试读记录](试读记录.md)里记下最后能独立写出的一步。表中的示例是为说明记录方法编写的。

## 可以先试读的五道问题

- **同一张矩阵为什么有三种换基公式？** 读第 2.16 节，再做第 2 章第 14 至 16 题。保持矩阵的数字不动，只换它在问题中扮演的角色。
- **换一刀，为什么秩会改变？** 跟着第 3.7 节四个有颜色的格子，把两页数据分别排成两张矩阵。试着再从矩阵还原原表。
- **为什么取 64？** 第 7.5 节从一个空行开始构造反例。先用放缩找到方便的数，再求原估计能排除转换的最小整数，最后回到三维换一种证法。
- **误差很小时，秩就一定很大吗？** 先做第 9.5 节，再用第 13.3 节的同一组数据检查两种下界。留意分母占了多少位。
- **比值极限为 1，怎么办？** 第 21.3 节把同一道题换成面积来算。第 22.2 节用同一比例画出两个收敛圆盘。第 22.8、22.9 节补齐随后需要的边界非零性。

想追完前言的三角形问题，可在第 8 章之后先读第 20 章。想读研究论证，请区分书中给出的证明与引用的定理。第 24 章沿文献 4 的有理数域情形梳理反证，明确列出引理 3.3、定理 4.2、引理 4.3、定理 5.5 与定理 5.6 的用途。本书没有独立复证所有外引定理，也没有独立运行 Lean 形式化工程。

[第三版 · 519 页](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/tag/v3.0.0) · [第二版 · 280 页](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/tag/v2.0.0) · [初版](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/tag/v1.0.0)

## 单章 PDF

### 向量、矩阵与共享张量

1. [向量、基与张量的坐标](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-01.pdf)
2. [矩阵与线性映射](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-02.pdf)
3. [矩阵的秩与张量展平](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-03.pdf)
4. [共享张量与凸包半周长](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-04.pdf)

### 投影、谱点与渐近比较

5. [方向投影与切割积分](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-05.pdf)
6. [张量限制与谱泛函](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-06.pdf)
7. [直和与求和不等式](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-07.pdf)
8. [张量幂与渐近比较](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-08.pdf)

### 双误差与算术下界

9. [整除误差与数值误差](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-09.pdf)
10. [行列式与矩阵秩下界](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-10.pdf)
11. [模比较与传递性](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-11.pdf)
12. [张量网络的边界与误差估计](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-12.pdf)

### 主定理与数域上的逼近

13. [双误差下的几何下界](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-13.pdf)
14. [绝对值与乘积公式](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-14.pdf)
15. [数域的迹与有理逼近](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-15.pdf)
16. [插值与数域转移](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-16.pdf)

### 局部比较与应用

17. [局部谱值与整体高度](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-17.pdf)
18. [阿贝尔码与切割秩](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-18.pdf)
19. [向量配置与最大权基](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-19.pdf)
20. [三角形上的渐近构造](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-20.pdf)

### 黎曼猜想的研究路线

21. [黎曼 ζ 函数与欧拉乘积](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-21.pdf)
22. [解析延拓与临界带](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-22.pdf)
23. [零点与素数幂的波动](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-23.pdf)
24. [张量估计与黎曼猜想](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v3.1.0/ATG-24.pdf)

## 编辑与编译

主稿为 [算术张量几何.typ](算术张量几何.typ)，所有插图均由源稿直接绘制。使用 Typst 0.15.2，中文字体为宋体、微软雅黑，拉丁文字为 Georgia，公式为 New Computer Modern Math。

```sh
typst compile 算术张量几何.typ 算术张量几何.pdf
```

也可在安装上述字体的环境下用 Python 运行 `python build_book.py`，需先安装 `typst==0.15.2`。会在 `output/pdf` 生成合订本、三卷独立 PDF、分章目录 `分章-v3.1.0` 与中文文件名的分章压缩包。

## 主要研究资料

- [Arithmetic tensor geometry](https://github.com/openai/math/tree/main/preprints/Arithmetic-tensor-geometry-December-11-2026)
- [Euclidean geometry in the asymptotic spectrum of tensors](https://github.com/openai/math/tree/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026)
- [Adelic comparison for tensors and Hodge filtrations](https://github.com/openai/math/tree/main/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026)
- [The extended Riemann hypothesis for Dedekind zeta functions](https://github.com/openai/math/tree/main/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026)
- [Strassen · The asymptotic spectrum of tensors](https://doi.org/10.1515/crll.1988.384.102)
- [Christandl、Vrana、Zuiddam · Universal points in the asymptotic spectrum of tensors](https://arxiv.org/abs/1709.07851)
