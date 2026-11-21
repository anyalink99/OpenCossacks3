"""Associate System and its GETMEM include with exact detailed Delphi MAP source lines."""
from collections import defaultdict
from pathlib import Path
import re


class _IncludedSource:
    def __init__(self, path):
        self.path = path
        self.name = path.name

    def read_text(self, encoding):
        return 'implementation\n' + self.path.read_text(encoding=encoding)


def line_table(text, image, filename):
    section = next(s for s in image.sections if s.Characteristics & 0x20)
    base = image.OPTIONAL_HEADER.ImageBase + section.VirtualAddress
    headings = list(re.finditer(r'(?im)^Line numbers for [^\r\n]*\(([^)]+)\) segment .text', text))
    output = []
    for i, choice in enumerate(headings):
        if choice[1].casefold() != filename.casefold():
            continue
        end = headings[i+1].start() if i+1 < len(headings) else len(text)
        for line, off in re.findall(r'\b(\d+)\s+0001:([0-9a-f]{8})', text[choice.end():end], re.I):
            output.append((base+int(off,16),int(line)))
    return output


def owner(batch, source, text, image, label, entry, size):
    includes = source.suffix.casefold() == '.inc'
    index = batch.source_index(_IncludedSource(source) if includes else source)
    refs = line_table(text,image,source.name)
    rows = [(at, line + includes) for at,line in refs]
    result = batch.source_owner(index,rows,label.replace('@','_'),entry,size)
    if includes:
        result['first_line'] -= 1
        result['end_line'] -= 1
        result['map_lines'] = [line-1 for line in result['map_lines']]
    return result
