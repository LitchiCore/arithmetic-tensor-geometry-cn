"""编译第三版教学修订本、数学史选读、三卷与带题解的 24 份单章。"""
from pathlib import Path
import re
from zipfile import ZipFile, ZIP_DEFLATED

import typst

BASE = Path(__file__).resolve().parent
OUTPUT = BASE / "output" / "pdf"
VERSION = "v3.4.1"
VOLUMES = (
    (1, 8, "卷一", "基础与张量", "#142f46"),
    (9, 20, "卷二", "算术张量几何", "#104944"),
    (21, 24, "卷三", "黎曼猜想的研究路线", "#382e50"),
)
TIERS = ("基础计算", "概念辨析", "方法选择", "独立证明")


def render(path, source):
    try:
        data, warnings = typst.compile_with_warnings(source.encode("utf-8"), root=str(BASE))
    except typst.TypstError as err:
        raise ValueError(f"{path.name}\n{err.diagnostic}") from err
    if warnings:
        raise ValueError(f"{path.name}\n" + "\n".join(map(str, warnings)))
    path.write_bytes(data)


def parse(text):
    titles = re.findall(r"^#start\((\d+),\[(.+?)\]\)", text, re.M)
    if [int(n) for n, _ in titles] != list(range(1, 25)):
        raise ValueError("正文分章标记不全。")
    if re.findall(r"^#ans\((\d+),\[(.+?)\]\)", text, re.M) != titles:
        raise ValueError("题解的章号或标题与正文不同。")
    chapters = {}
    for n, title in titles:
        start = text.index(f"#start({n},")
        stop = text.index(f"#go({n})", start) + len(f"#go({n})")
        body = text[start:stop]
        answer = text[text.index(f"#ans({n},"):].split("// ENDANS", 1)[0]
        answer = answer.split(f"#ans({int(n) + 1},", 1)[0].strip()
        if body.count("#big[本章结论与证明范围]") != 1:
            raise ValueError(f"第 {n} 章缺少独立的证明范围说明，或说明重复。")
        sources = re.findall(r'^#scope\("([^"]+)","([^"]+)"', body, re.M)
        anchors = {"c" + n}
        anchors.update("s" + i for i in re.findall(r'^#sec\("([\d.]+)"', body, re.M))
        anchors.update(re.findall(r"^#metadata\(\d+\)<(\w+)>", body, re.M))
        if not sources or any(dest not in anchors for _, dest in sources):
            raise ValueError(f"请检查第 {n} 章结论回链是否指向本章。")
        qs = re.findall(rf"^#drill\({n},(\d+),false\)", body, re.M)
        solutions = re.findall(rf"^#drill\({n},(\d+),true\)", answer, re.M)
        if not qs or qs != [str(i + 1) for i in range(len(qs))] or qs != solutions:
            raise ValueError(f"请检查第 {n} 章习题及详解编号。")
        tasks = body.split("#sub[自己动笔")[-1]
        pos = [tasks.index(name) for name in TIERS] + [len(tasks)]
        if not all("#drill(" in tasks[a:b] for a, b in zip(pos, pos[1:])):
            raise ValueError(f"第 {n} 章的练习分组不完整。")
        chapters[int(n)] = (title, body, answer, len(qs))
    return chapters


def directory(rows, prefix):
    return "\n\n".join(
        f'#indexline([第 {n} 章　{title}],"{prefix}{n}")' for n, (title, *_) in rows
    )


def volume(text, chapters, number, spec):
    lo, hi, name, title, color = spec
    rows = [(n, chapters[n]) for n in range(lo, hi + 1)]
    front = text.split("// TOC", 1)[0]
    front = front.replace("从一张订单表到共享张量的几何下界", f"{name}　·　{title}")
    front = front.replace('title: "算术张量几何"', f'title: "算术张量几何　{name}　{title}"')
    front = front.replace("set page(fill:ink,", f'set page(fill:rgb("{color}"),')
    start = text.index(f"// VOL{number}")
    introduction = text[start:text.index(f"#start({lo},", start)]
    labels = set(re.findall(r"<(hist\w+)>", "\n".join(d[1] for _, d in rows)))
    history = "\n\n".join(
        line for line in text.split("// VOL1", 1)[0].splitlines()
        if line.startswith("#indexline(") and line.rsplit('"', 2)[1] in labels
    )
    toc = f"""#fresh()
#(head.update)("本卷目录")
= {name}　目录
#indexline([卷首问题],"vol{number}")

{directory(rows, 'c')}

#sub[数学史与亲历记录]
{history}

#sub[随用随查]
#indexline([附录 A 至 C　代数、面积、概率和微积分],"app")

#indexline([附录 D　本卷概念索引],"guide")

#indexline([本卷练习详解],"solns")

#indexline([后记与全书参考文献],"finish")
"""
    appendix = text.split("// APP", 1)[1].split("#ans(1,", 1)[0]
    common = appendix.split("#let whereis", 1)[0]
    macro = re.search(r"^#let whereis.*$", appendix, re.M).group(0)
    entries = []
    for line in appendix.splitlines():
        if line.startswith("#whereis("):
            key = line.rsplit('"', 2)[1].split(".")[0]
            if not key.isdecimal() or lo <= int(key) <= hi:
                entries.append(line)
    index = [macro, '#fresh()\n#(head.update)("附录 D　概念索引")',
             '= 附录 D　本卷概念索引 <guide>', '点击下方条目回到推导所在的小节。\n#v(6pt)']
    for j, entry in enumerate(entries):
        if j and j % 18 == 0:
            index.append("#fresh()\n= 本卷概念索引　续")
        index.append(entry)
    answers = f"""#fresh()
#(head.update)("练习详解")
= 本卷练习详解 <solns>
点章名可查找本章详解。题目与解答左侧的编号可以往返跳转。

{directory(rows, 'a')}

#note[本卷收录第 {lo} 至 {hi} 章，共 {sum(data[3] for n, data in rows)} 道章末题。核对时请先找出与你的做法不同的第一步，试着判断两种做法各自需要哪些条件。]
"""
    return "\n".join([front, toc, introduction, *(d[1] for _, d in rows),
                      common, *index, answers, *(d[2] for _, d in rows),
                      text[text.index("// ENDANS"):]])


def history_reader(text):
    """从主稿提取时间轴及正文中的史话，独立编排跳转和页码。"""
    front = text.split('// HUMAN-PREFACE', 1)[0]
    front = front.replace("#let history-reader = false", "#let history-reader = true")
    front = front.replace('title: "算术张量几何"', 'title: "算术张量几何　数学史选读"')
    front = front.replace("从一张订单表到共享张量的几何下界", "数学史选读　·　从算筹到人工智能")
    front = front.replace("set page(fill:ink,", 'set page(fill:rgb("#164745"),')
    directory = text[text.index('#(head.update)("数学史导读")'):text.index('// VOL1')]
    directory = directory.replace("先按年代读，或按下面的问题挑一篇。", "本册沿用原书章号。可从时间轴按年代阅读，也可按问题选读。")
    sections = re.findall(r'^// HISTORY (\d+)\n(.*?)^// ENDHISTORY', text, re.M | re.S)
    if [int(n) for n, _ in sections] != [2, 3, 6, 14, 20, 21, 22, 24]:
        raise ValueError("数学史分组缺失或重复。")
    return "\n".join([front, directory, '#fresh()\n#(head.update)("数学史选读")',
                      *(section for _, section in sections)])


def reading_excerpts(text):
    """单独排印序言、前言、指南和后记，沿用主稿的题名、署名和页眉。"""
    preamble = text.split("#cover()", 1)[0]
    for name, end in (("序言", "// END-HUMAN-PREFACE"),
                      ("编者前言", "// END-AI-PREFACE"),
                      ("阅读指南", "// END-READING-GUIDE"),
                      ("后记", "// END-AFTERWORD")):
        start = text.index(f'#(head.update)("{name}")')
        body = text[start:text.index(end, start)]
        head = preamble.replace('title: "算术张量几何"', f'title: "算术张量几何　{name}"')
        if name == "序言":
            head = head.replace('title: "算术张量几何　序言"', 'title: "算术张量几何　序言——来自人类"')
            head = head.replace('author: "ChatGPT"', 'author: "李和"')
            head = head.replace("从一张订单表到共享张量的几何下界", "李和　昆明理工大学　二〇二六年十二月十五日")
        yield name, head + body


def build():
    text = (BASE / "算术张量几何.typ").read_text(encoding="utf-8")
    preamble = text.split("#cover()", 1)[0]
    chapters = parse(text)
    folder = OUTPUT / f"分章-{VERSION}"
    folder.mkdir(parents=True, exist_ok=True)
    render(OUTPUT / "算术张量几何.pdf", text)
    for name, source in reading_excerpts(text):
        render(OUTPUT / (name + ".pdf"), source)
    render(OUTPUT / "数学史选读.pdf", history_reader(text))
    for i, spec in enumerate(VOLUMES, start=1):
        render(OUTPUT / (spec[2] + ".pdf"), volume(text, chapters, i, spec))
    with ZipFile(OUTPUT / "chapters.zip", "w", compression=ZIP_DEFLATED) as archive:
        for n, (title, body, answer, _) in chapters.items():
            path = folder / f"{n:02} {title}.pdf"
            head = preamble.replace('title: "算术张量几何"', f'title: "第 {n} 章　{title}"')
            render(path, "\n".join((head, body, answer)))
            archive.write(path, path.name)
    print(f"{len(chapters)} 章，{sum(d[3] for d in chapters.values())} 道练习。")


if __name__ == "__main__":
    build()
