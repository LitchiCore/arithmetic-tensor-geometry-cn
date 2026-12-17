# SPDX-FileCopyrightText: 2026 LitchiCore
# SPDX-License-Identifier: MIT
"""编译合订本、四卷、专题选读、数学史选读及带题解的单章。"""
from pathlib import Path
import re
from zipfile import ZipFile, ZIP_DEFLATED

import typst

BASE = Path(__file__).resolve().parent
OUTPUT = BASE / "output" / "pdf"
VERSION = "v3.7.0"
TOPICS = tuple("13" + k for k in "ABCDE")
CHAPTERS = (*range(1, 14), *TOPICS, *range(14, 34))
VOLUMES = (
    (1, 8, "卷一", "基础与张量"),
    (9, 20, "卷二", "算术张量几何"),
    (21, 28, "卷三", "算术张量几何的应用"),
    (29, 33, "卷四", "前沿研究选读"),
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


def chapter_id(n):
    """正文章号在 Typst 中是整数，专题章号是带双引号的字符串。"""
    return str(n) if isinstance(n, int) else f'"{n}"'


def parse(text):
    # 题解按下一处实际章首切分，避免把 13A 至 13E 归入第 13 章。
    bodies = list(re.finditer(r'^#(?:start\((\d+)|deep\("([A-Z])"),\[(.+?)\]\)', text, re.M))
    answers = list(re.finditer(r'^#(?:ans\((\d+)|danswer\("([A-Z])"),\[(.+?)\]\)', text, re.M))
    stops = list(re.finditer(r'^#go\(([^)]+)\)', text, re.M))

    def number(marker):
        return int(marker[1]) if marker[1] else "13" + marker[2]

    if tuple(map(number, bodies)) != CHAPTERS or [m[1] for m in stops] != list(map(chapter_id, CHAPTERS)):
        raise ValueError("请检查正文分章标记及次序，五篇专题应在第 13、14 章之间。")
    if tuple(map(number, answers)) != CHAPTERS or [m[3] for m in answers] != [m[3] for m in bodies]:
        raise ValueError("题解的章号或标题与正文不同。")
    ends = [m.start() for m in answers[1:]] + [text.index("// ENDANS", answers[-1].end())]
    chapters = {}
    for i, n in enumerate(CHAPTERS):
        next_start = bodies[i + 1].start() if i + 1 < len(bodies) else answers[0].start()
        if not bodies[i].end() < stops[i].start() < next_start:
            raise ValueError(f"请检查第 {n} 章的正文结束位置。")
        body = text[bodies[i].start():stops[i].end()]
        answer = text[answers[i].start():ends[i]].strip()
        if body.count("[本章结论与证明范围]") != 1:
            raise ValueError(f"第 {n} 章缺少独立的证明范围说明，或说明重复。")
        sources = re.findall(r'^#scope\("([^"]+)","([^"]+)"', body, re.M)
        anchors = {f"c{n}"}
        if n in TOPICS:
            # deep 同时产生章锚点和首节锚点，dsec 从第二节开始。
            sections = re.findall(r'^#dsec\("([A-Z])",(\d+),', body, re.M)
            if sections != [(n[-1], str(j + 2)) for j in range(len(sections))]:
                raise ValueError(f"请检查第 {n} 章的节号。")
            anchors.add(f"s{n}.1")
            anchors.update(f"s{n}.{sec}" for _, sec in sections)
        else:
            anchors.update("s" + key for key in re.findall(rf'^#sec\("({n}\.\d+)"', body, re.M))
        anchors.update(re.findall(r"^#metadata\([^\n]*?\)<([\w.-]+)>", body, re.M))
        if not sources or any(dest not in anchors for _, dest in sources):
            raise ValueError(f"请检查第 {n} 章结论回链是否指向本章。")
        questions = re.findall(r"^#drill\(([^)\n]*)", body, re.M)
        solutions = re.findall(r"^#drill\(([^)\n]*)", answer, re.M)
        count = len(questions)
        expected = [f"{chapter_id(n)},{j}" for j in range(1, count + 1)]
        if (not count or questions != [q + ",false" for q in expected]
                or solutions != [q + ",true" for q in expected]):
            raise ValueError(f"请检查第 {n} 章习题及详解编号。")
        tasks = body.partition("#sub[自己动笔")[2]
        pos = [tasks.find(name) for name in TIERS] + [len(tasks)]
        if not all(a >= 0 and "#drill(" in tasks[a:b] for a, b in zip(pos, pos[1:])):
            raise ValueError(f"第 {n} 章的练习分组不完整。")
        chapters[n] = (bodies[i][3], body, answer, count)
    return chapters


def directory(rows, prefix):
    return "\n\n".join(
        f'#indexline([第 {n} 章　{title}],"{prefix}{n}")' for n, (title, *_) in rows
    )


def group_answers(chapter, text, starts):
    """按题号安排换页。小标题与紧随其后的第一题放在同一页。"""
    for first in starts:
        target = rf"(?:^#sub\[[^\n]+\]\s+)?^#drill\({chapter_id(chapter)},{first},true\)"
        text, count = re.subn(target, lambda m: "#fresh()\n" + m[0], text, count=1, flags=re.M)
        if not count:
            raise ValueError(f"找不到第 {chapter} 章第 {first} 题的解答。")
    return text


# 单章另起一页排详解。分卷及合订本可跨章接排。
SINGLE_BREAKS = {
    "13C": (7,),
    1: (8,), 2: (9, 16), 3: (8,), 4: (7,), 5: (7,), 6: (7,),
    7: (7,), 8: (7,), 9: (6,), 10: (7,), 11: (6,), 13: (6, 10),
    14: (6,), 16: (7,), 17: (7,), 18: (8,), 19: (8,), 20: (7,),
    29: (8, 12), 30: (7, 12), 31: (7, 11), 32: (7, 14),
}


def volume(text, chapters, number, spec):
    lo, hi, name, title = spec
    rows = [(n, data) for n, data in chapters.items() if lo <= (13 if n in TOPICS else n) <= hi]
    chapter_keys = {str(n) for n, _ in rows}
    front = text.split("// TOC", 1)[0]
    front = front.replace("从一张订单表到共享张量的几何下界", f"{name}　·　{title}", 1)
    front = front.replace('title: "算术张量几何"', f'title: "算术张量几何　{name}　{title}"')
    front = front.replace("#cover()", f"#cover(book:{number})", 1)
    guide = text[text.index("// READING-GUIDE"):text.index("// END-READING-GUIDE")]
    origins = text[text.index("// ORIGINS"):text.index("// TIME")]
    start = text.index(f"// VOL{number}")
    introduction = text[start:text.index(f"#start({lo},", start)]
    labels = set(re.findall(r"<(hist\w+)>", "\n".join(d[1] for _, d in rows)))
    history = "\n\n".join(
        line for line in text.split("// VOL1", 1)[0].splitlines()
        if line.startswith("#indexline(") and line.rsplit('"', 2)[1] in labels
    )
    if history:
        history = "#sub[数学史与亲历记录]\n" + history
    elif number == 3:
        history = "#appliedguide()"
    toc_style = "#set par(spacing:0.64em)"
    if number == 2:
        toc_style = "#set text(size:10.5pt)\n#set par(spacing:0.51em)"
    toc = f"""#fresh()
#(head.update)("本卷目录")
= {name}　目录
#[
{toc_style}
#indexline([阅读指南],"readhome")

#indexline([卷首问题],"vol{number}")

{directory(rows, 'c')}

{history}

#sub[随用随查]
#indexline([算术张量几何从哪里来],"origins")

#indexline([附录 A 至 C　代数、面积、概率和微积分],"app")

#indexline([本卷练习详解],"solns")

#indexline([后记与全书参考文献],"finish")

#indexline([附录 D　本卷推导速查],"guide")

#indexline([常用符号],"symbols")

#indexline([中文索引],"subject")
]
"""
    common = text.split("// APP", 1)[1].split('#fresh()\n#(head.update)("练习详解")', 1)[0]
    appendix = text.split("// LOOKUP", 1)[1].split("// SUBJECT-INDEX", 1)[0]
    macro = re.search(r"^#let whereis.*$", appendix, re.M).group(0)
    entries = []
    for line in appendix.splitlines():
        if line.startswith("#whereis("):
            key = line.rsplit('"', 2)[1].split(".")[0]
            if key in chapter_keys or key in ("A", "B", "C"):
                entries.append(line)
    index = [macro, '#fresh()\n#(head.update)("附录 D　按章查推导")',
             '= 附录 D　本卷推导速查 <guide>', '点击下方条目回到推导所在的小节。\n#v(6pt)']
    for j, entry in enumerate(entries):
        if len(entries) > 25 and j == (len(entries) + 1) // 2:
            index.append("#fresh()\n= 本卷推导速查　续")
        index.append(entry)
    answers = f"""#fresh()
#(head.update)("练习详解")
= 本卷练习详解 <solns>
点章名可查找本章详解。题目与解答左侧的编号可以往返跳转。

{directory(rows, 'a')}

#note[本卷收录第 {lo} 至 {hi} 章，共 {sum(data[3] for n, data in rows)} 道章末题。核对时请先找出与你的做法不同的第一步，试着判断两种做法各自需要哪些条件。]
"""
    # 分卷末尾单独平衡最后一组解答，保持同一题的推导完整。
    solutions = [row[2] for _, row in rows]
    solutions[-1] = group_answers(hi, solutions[-1], {8: (7,), 20: (9,)}.get(hi, ()))
    lookup = text[text.index("// SUBJECT-INDEX"):]
    if number == 1:
        lookup = lookup.replace("#let index-spacing=5.02pt", "#let index-spacing=4.4pt")
    elif number == 3:
        lookup = lookup.replace("#let index-spacing=5.02pt", "#let index-spacing=3.8pt")
        lookup = lookup.replace('#fresh()\n#(head.update)("中文索引")', '#v(12pt)\n#(head.update)("中文索引")')
    elif number == 4:
        lookup = lookup.replace("#let index-spacing=5.02pt", "#let index-spacing=6.6pt")
        lookup = lookup.replace("#fresh()", "#v(12pt)", 1)
    elif number == 2:
        lookup = lookup.replace('#fresh()\n#(head.update)("中文索引")', '#v(12pt)\n#(head.update)("中文索引")')
    return "\n".join([front, toc, guide, introduction, *(d[1] for _, d in rows), origins,
                      common, answers, "#fresh()" if number != 4 else "#v(8pt)", *solutions,
                      text[text.index("// ENDANS"):text.index("// LOOKUP")],
                      *index, lookup])


def core_reader(text, chapters):
    """第 13 章与五篇专题共用一页目录，保留各题与详解之间的双向链接。"""
    rows = [(n, chapters[n]) for n in (13, *TOPICS)]
    head = text.split("#cover()", 1)[0]
    head = head.replace('title: "算术张量几何"', 'title: "算术张量几何　主定理与五篇专题"')
    head = head.replace("从一张订单表到共享张量的几何下界", "第 13 章及第 13A 至 13E 章，附分层练习与详解")
    contents = f"""#(head.update)("主定理与五篇专题")
= 主定理与五篇专题
三个人各拿一枚硬币。只准三枚都正面朝上，或都反面朝上。这两种可能各用一个 1 表示，其余六种填 0，就得到了下一页的三人共享比特表。假如允许把八个格子里的数都改一改，能不能少用几根线就做出这样的表？

先读第 13 章开头的例子，再看#link(<s13.2>)[*第 13.2 节的主定理*]。其中 $Y$ 是目标表，$Z$ 是实际做出的表。两者的差分成两笔，一笔 $G$ 要满足整除条件，另一笔 $L$ 要控制数值大小。五篇专题从不同角度考察这条下界。

#[
#set par(spacing:0.8em)
#sub[正文]
{directory(rows, 'c')}

#sub[练习详解]
{directory(rows, 'a')}
]

#note[本册沿用合订本的章号和文献编号，可从#link(<core-refs>)[*册末的文献表*]查阅原文。共收录 {sum(d[3] for _, d in rows)} 道练习，点击题号可往返于题目与解答之间。]
"""
    refs = ["#v(12pt)", "#sub[对照原文] <core-refs>", "#[", "#set text(size:10.1pt)"]
    for line in text.splitlines():
        if line.startswith(("#let refitem(", "#let root=", "#refitem(1,", "#refitem(2,", "#refitem(12,")):
            refs.append(line)
    refs.append("]")
    return "\n".join([head, contents, *(d[1] for _, d in rows), "#fresh()",
                      *(d[2] for _, d in rows), *refs])


def history_reader(text):
    """从主稿提取时间轴及正文中的史话，独立编排跳转和页码。"""
    front = text.split('// HUMAN-PREFACE', 1)[0]
    front = front.replace("#let history-reader = false", "#let history-reader = true")
    front = front.replace('title: "算术张量几何"', 'title: "算术张量几何　数学史选读"')
    front = front.replace("从一张订单表到共享张量的几何下界", "数学史选读　·　从算筹到人工智能", 1)
    front = front.replace("#cover()", "#cover(book:5)", 1)
    directory = text[text.index('#(head.update)("数学史导读")'):text.index('// READING-GUIDE')]
    directory = directory.replace("数学史目录　沿着问题读数学史", "沿着问题读数学史")
    timeline = text[text.index("// TIME"):text.index("// ENDTIME")]
    directory = directory.replace("先按年代读，或按下面的问题挑一篇。", "本册沿用原书章号。可从时间轴按年代阅读，也可按问题选读。")
    sections = re.findall(r'^// HISTORY (\d+)\n(.*?)^// ENDHISTORY', text, re.M | re.S)
    if [int(n) for n, _ in sections] != [2, 3, 6, 14, 20, 29, 30, 32]:
        raise ValueError("数学史分组缺失或重复。")
    return "\n".join([front, directory, timeline, '#fresh()\n#(head.update)("数学史选读")',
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
    render(OUTPUT / "主定理与五篇专题.pdf", core_reader(text, chapters))
    for i, spec in enumerate(VOLUMES, start=1):
        render(OUTPUT / (spec[2] + ".pdf"), volume(text, chapters, i, spec))
    with ZipFile(OUTPUT / "chapters.zip", "w", compression=ZIP_DEFLATED) as archive:
        for n, (title, body, answer, _) in chapters.items():
            number = f"{n:02d}" if isinstance(n, int) else n
            path = folder / f"{number} {title}.pdf"
            head = preamble.replace('title: "算术张量几何"', f'title: "第 {n} 章　{title}"')
            answer = group_answers(n, answer, SINGLE_BREAKS.get(n, ()))
            render(path, "\n".join((head, body, "#fresh()", answer)))
            archive.write(path, path.name)
    print(f"{len(chapters)} 章，{sum(d[3] for d in chapters.values())} 道练习。")


if __name__ == "__main__":
    build()
