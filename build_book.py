"""排版合订本与独立分章。依赖 typst==0.15.2 及 README 中列出的字体。"""
from pathlib import Path
import re
from zipfile import ZipFile, ZIP_DEFLATED

import typst


def build():
    base = Path(__file__).resolve().parent
    source = base / "算术张量几何.typ"
    text = source.read_text(encoding="utf-8")
    folder = base / "output" / "pdf"
    chapters = folder / "分章-v2.0.0"
    chapters.mkdir(parents=True, exist_ok=True)
    typst.compile(str(source), output=str(folder / "算术张量几何.pdf"))

    # 每章单独编译，保留正文和详解之间的双向链接。
    preamble = text.split("#cover()", 1)[0]
    matches = re.findall(r"^#start\((\d+),\[(.+?)\]\)", text, re.M)
    if [int(n) for n, _ in matches] != list(range(1, 25)):
        raise ValueError("没有找到完整的 24 章，请核对分章标记。")
    if re.findall(r"^#ans\((\d+),\[(.+?)\]\)", text, re.M) != matches:
        raise ValueError("正文和练习详解的章号或标题不一致。")
    with ZipFile(folder / "chapters.zip", "w", compression=ZIP_DEFLATED) as archive:
        for number, title in matches:
            start = text.index(f"#start({number},")
            end = text.index(f"#go({number})", start) + len(f"#go({number})")
            answer = text.split(f"#ans({number},", 1)[1]
            answer = answer.split("#ans(", 1)[0].split("// ENDANS", 1)[0]
            if re.findall(r"^#q\((\d+)\)", answer, re.M) != ["1", "2", "3"]:
                raise ValueError(f"请检查第 {number} 章习题详解的编号。")
            manuscript = preamble + text[start:end] + f"\n#ans({number}," + answer
            path = chapters / f"{int(number):02} {title}.pdf"
            path.write_bytes(typst.compile(manuscript.encode("utf-8")))
            archive.write(path, path.name)


if __name__ == "__main__":
    build()

