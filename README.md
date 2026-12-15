# 算术张量几何

从两张号码牌开始，讨论三个地点共享一个比特最少要花多少线长。主线推到两种误差同时存在时的几何下界，最后四章沿研究文献选读黎曼猜想的一条证明路线。

[下载完整读本](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-CN-v1.0.0.pdf) · [下载全套分章](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-chapters-v1.0.0.zip) · [查看所有版本](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases)

## 阅读建议

熟悉高中代数就可以从第 1 章开始。先用纸笔算，再读推导。读完第 13 章可先跳到第 20 章，把开篇的问题做到底。第 18、19 章为独立选读。第 21 至 24 章说明黎曼猜想的定义、经典结果和前沿证明归约。关键研究定理标出引用，未在本书内复证所有技术引理，也未独立运行 Lean 工程。

全书共 218 页，收录前言、自学路线、24 章、4 组附录、72 道练习详解、后记和参考文献。PDF 含分节书签，每章最后一节可直接跳转至对应解答。分章 PDF 自带本章解答，附录与全部文献请看合订本。

## 单章 PDF

1. [两张号码牌](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-01.pdf)
2. [在同一个地点动手](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-02.pdf)
3. [用一把剪刀量一张表](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-03.pdf)
4. [三角形怎么会值一块半](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-04.pdf)
5. [让一条直线扫过纸面](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-05.pdf)
6. [一把好尺子该守哪些规矩](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-06.pdf)
7. [为什么不能每一刀都挑赢家](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-07.pdf)
8. [一万份一起做](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-08.pdf)
9. [错得很大，还能算准吗](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-09.pdf)
10. [两头夹住一个行列式](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-10.pdf)
11. [一次过关和每次都能过关](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-11.pdf)
12. [把许多小表拼成一个盒子](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-12.pdf)
13. [两种误差下的线长下界](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-13.pdf)
14. [同一个数，几种大小](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-14.pdf)
15. [让根号消失的办法](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-15.pdf)
16. [怎样把简单性保留下来](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-16.pdf)
17. [把每一处放在一起看](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-17.pdf)
18. [最后一位该填什么](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-18.pdf)
19. [哪几列值得选](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-19.pdf)
20. [那半根线，真的能省下来吗](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-20.pdf)
21. [素数怎样钻进无穷和](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-21.pdf)
22. [越过收敛的边界](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-22.pdf)
23. [如果有一个零点站错了地方](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-23.pdf)
24. [让两种估计在同一处相遇](https://github.com/LitchiCore/arithmetic-tensor-geometry-cn/releases/download/v1.0.0/ATG-24.pdf)

## 编辑与编译

主稿为 [算术张量几何.typ](算术张量几何.typ)，所有插图均由源稿直接绘制。使用 Typst 0.15.2，中文字体为宋体、微软雅黑，拉丁文字为 Georgia，公式为 New Computer Modern Math。

```sh
typst compile 算术张量几何.typ 算术张量几何.pdf
```

也可在安装上述字体的环境下用 Python 运行 `python build_book.py`，需先安装 `typst==0.15.2`。会在 `output/pdf` 生成合订本、分章 PDF 与中文文件名的分章压缩包。

## 主要研究资料

- [Arithmetic tensor geometry](https://github.com/openai/math/tree/main/preprints/Arithmetic-tensor-geometry-December-11-2026)
- [Euclidean geometry in the asymptotic spectrum of tensors](https://github.com/openai/math/tree/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026)
- [Adelic comparison for tensors and Hodge filtrations](https://github.com/openai/math/tree/main/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026)
- [The extended Riemann hypothesis for Dedekind zeta functions](https://github.com/openai/math/tree/main/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026)

