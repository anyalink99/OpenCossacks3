"""Render the daily CSV as a standalone SVG with a zoomed view."""
import argparse
import csv
from datetime import date, timedelta
from html import escape
from math import ceil
from pathlib import Path

WIDTH, HEIGHT = 1280, 852
INK, MUTED, GRID = "#172937", "#4b606d", "#dce5e8"
GROWTH, FLAT, LOWER = "#007869", "#8c9ba4", "#a14421"
MONTHS = ("", "янв", "фев", "мар", "апр", "мая", "июн", "июл",
          "авг", "сен", "окт", "ноя", "дек")


def short_date(day):
    return f"{day.day} {MONTHS[day.month]}"


def number(value, places=2):
    return f"{float(value):.{places}f}".replace(".", ",")


def label(x, y, caption, size=16, color=INK, weight=400, align="start"):
    return (f'<text x="{x}" y="{y}" fill="{color}" font-size="{size}" '
            f'font-weight="{weight}" text-anchor="{align}">{escape(caption)}</text>')


def line(x1, y1, x2, y2, color, width=1):
    return (f'<line x1="{x1:.2f}" y1="{y1:.2f}" x2="{x2:.2f}" y2="{y2:.2f}" '
            f'stroke="{color}" stroke-width="{width}"/>')


def panel(rows, heading, top, height, ticks, maximum):
    left, right = 90, 1190
    day_start, day_end = rows[0]["day"], rows[-1]["day"]
    count = max(1, (day_end - day_start).days)

    def x(day):
        return left + (right - left) * (day - day_start).days / count

    def y(value):
        return top + height - height * value / maximum

    elements = [label(58, top - 23, heading, 19, INK, 650)]
    for mark in range(0, maximum + 1, maximum // 5):
        elements.extend([line(left, y(mark), right, y(mark), GRID),
                         label(left - 11, y(mark) + 5, f"{mark}%", 14, MUTED, align="end")])
    for day in ticks:
        elements.extend([line(x(day), top, x(day), top + height, GRID),
                         label(x(day), top + height + 26, short_date(day), 14, MUTED, align="middle")])

    for prev, now in zip(rows, rows[1:]):
        x1, x2 = x(prev["day"]), x(now["day"])
        y1, y2 = y(prev["value"]), y(now["value"])
        color = GROWTH if now["delta"] > 0 else LOWER if now["delta"] < 0 else FLAT
        elements.append(f'<path d="M{x1:.2f} {y1:.2f} H{x2:.2f} V{y2:.2f}" '
                        f'fill="none" stroke="{color}" stroke-width="3.2" stroke-linecap="round"/>')
    last = rows[-1]
    elements.append(f'<circle cx="{x(day_end):.2f}" cy="{y(last["value"]):.2f}" r="4.5" fill="{GROWTH}"/>')
    return elements


def spaced_ticks(start, end, step):
    ticks = [start]
    while (end - ticks[-1]).days > step * 1.6:
        ticks.append(ticks[-1] + timedelta(days=step))
    if end != start:
        ticks.append(end)
    return ticks


def render(rows):
    last = rows[-1]
    first = rows[0]
    peak = max(row["value"] for row in rows)
    maximum = max(5, ceil(peak / 5) * 5)
    start, end = first["day"], last["day"]
    zoom_start = next((row["day"] for row in rows if row["delta"] != 0), start)
    zoom = [row for row in rows if row["day"] >= zoom_start]
    rise_days = sum(row["delta"] > 0 for row in rows)
    flat_days = sum(row["delta"] == 0 for row in rows)
    down_days = len(rows) - rise_days - flat_days
    period = f"{short_date(start)} — {short_date(end)} {end.year}  ·  {len(rows)} дней по Киеву"
    size = f"{int(last['exe_bytes']):,}".replace(",", " ")
    elements = [
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{WIDTH}" height="{HEIGHT}" '
        f'viewBox="0 0 {WIDTH} {HEIGHT}" role="img" aria-labelledby="title">',
        '<title id="title">Ежедневное покрытие исходниками Cossacks 3</title>',
        f'<rect width="{WIDTH}" height="{HEIGHT}" fill="#f2f6f7"/>',
        f'<g font-family="Segoe UI, Arial, sans-serif">',
        label(48, 63, "Восстановление исходников Cossacks 3", 39, INK, 700),
        label(50, 103, f"{period}  ·  доля всего EXE ({size} байт)", 18, MUTED),
        label(1227, 65, f"{number(last['value'])}%", 42, GROWTH, 700, "end"),
        label(1227, 96, f"на {short_date(end)}", 16, MUTED, align="end"),
        '<rect x="34" y="126" width="1212" height="528" rx="16" fill="#fff" stroke="#dce5e8"/>',
    ]
    elements += panel(rows, "Весь период", 184, 143, spaced_ticks(start, end, 24), maximum)
    elements += panel(zoom, "Крупнее · с первой смешанной сборки", 414, 156,
                      spaced_ticks(zoom_start, end, 7), maximum)
    elements += [
        line(59, 626, 85, 626, GROWTH, 3.2), label(94, 631, f"Рост · {rise_days} дн.", 15, MUTED),
        line(240, 626, 266, 626, FLAT, 3.2), label(275, 631, f"Без прироста · {flat_days} дн.", 15, MUTED),
    ]
    if down_days:
        elements += [line(484, 626, 510, 626, LOWER, 3.2),
                     label(519, 631, f"Снижение · {down_days} дн.", 15, MUTED)]

    elements += [
        label(50, 691, "Дата", 14, MUTED, 650),
        label(225, 691, "Событие", 14, MUTED, 650),
        label(1050, 691, "Исходных байт", 14, MUTED, 650, "end"),
        label(1228, 691, "Доля EXE", 14, MUTED, 650, "end"),
    ]
    milestones = [(first, "Первый день истории проекта")]
    if zoom[0]["day"] != start:
        milestones.append((zoom[0], "День первой смешанной сборки с Pascal"))
    audit_day = date(2026, 11, 16)
    if zoom_start < audit_day < end:
        audit = next(row for row in rows if row["day"] == audit_day)
        milestones.append((audit, "Переход проекта к учёту всего файла"))
    if end not in (start, zoom_start):
        milestones.append((last, "Последний учтённый снимок"))
    for i, (row, name) in enumerate(milestones):
        top = 702 + i * 33
        elements.extend([
            line(50, top, 1228, top, "#cdd9dd"),
            label(50, top + 23, row["date"], 16),
            label(225, top + 23, name, 16),
            label(1050, top + 23, f"{int(row['source_bytes']):,}".replace(",", " "), 16, align="end"),
            label(1228, top + 23, f"{number(row['value'], 4)}%", 16, align="end"),
        ])
    elements.extend(["</g>", "</svg>"])
    return "\n".join(elements) + "\n"


def main():
    here = Path(__file__).parent
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path, default=here / "daily.csv")
    parser.add_argument("--output", type=Path, default=here / "progress.svg")
    args = parser.parse_args()
    with args.input.open(encoding="utf-8", newline="") as stream:
        rows = [dict(row, day=date.fromisoformat(row["date"]), value=float(row["source_percent"]),
                     delta=int(row["daily_delta_bytes"])) for row in csv.DictReader(stream)]
    if not rows or any(b["day"] - a["day"] != timedelta(days=1) for a, b in zip(rows, rows[1:])):
        raise ValueError("Expected a nonempty series of consecutive days")
    args.output.write_text(render(rows), encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()
