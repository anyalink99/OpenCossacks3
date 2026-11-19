"""Static README view of the area map, using the interactive view's split rule."""
from xml.etree import ElementTree as ET


CATEGORY_NAMES = {
    'api': ('Engine API', 'API'),
    'unknown': ('Unknown Region', 'Unknown'),
    'data': ('Data', 'Data'),
    'strings': ('String Candidates', 'Strings'),
    'pe_services': ('PE Structures and Resources', 'PE'),
    'rtl_vcl': ('Delphi Libraries and Components', 'RTL/VCL'),
    'script_compiler': ('Script Compiler and Runtime', 'Compiler'),
    'script_tools': ('Script Tools and Infrastructure', 'Tools'),
    'world_navigation': ('World, Terrain and Navigation', 'World'),
    'gameplay': ('Game Logic and Groups', 'Gameplay'),
    'castle': ('Castle Generation and Presets', 'Castles'),
    'ai_region': ('AI Regions', 'AI'),
    'camera': ('Camera and Camera Tracks', 'Camera'),
    'render_assets': ('Rendering, Models and Effects', 'Render'),
    'game_ui_tools': ('Game UI and Editors', 'UI'),
    'network': ('Networking and Steam', 'Net'),
    'audio': ('Audio', 'Audio'),
    'persistence': ('Serialization and Archives', 'Saves'),
    'math_containers': ('Math and Containers', 'Math'),
}


def tiles(rows, x, y, width, height):
    if len(rows) == 1:
        yield rows[0], x, y, width, height
        return
    total = sum(row[3] for row in rows)
    cut, subtotal = 1, rows[0][3]
    while cut < len(rows) - 1 and abs(2 * (subtotal + rows[cut][3]) - total) < abs(2 * subtotal - total):
        subtotal += rows[cut][3]
        cut += 1
    fraction = subtotal / total
    if width >= height:
        split = width * fraction
        yield from tiles(rows[:cut], x, y, split, height)
        yield from tiles(rows[cut:], x + split, y, width - split, height)
    else:
        split = height * fraction
        yield from tiles(rows[:cut], x, y, width, split)
        yield from tiles(rows[cut:], x, y + split, width, height - split)


def preview(report):
    svg = ET.Element('svg', xmlns='http://www.w3.org/2000/svg', viewBox='0 0 960 446',
                     width='960', height='446', attrib={'font-family': 'Arial, sans-serif'})
    ET.SubElement(svg, 'title').text = 'Карта покрытия cossacks.exe'
    legend = 'Площадь — доля категории в EXE. Затемнение снизу — восстановленные байты.'
    ET.SubElement(svg, 'desc').text = legend

    def rect(parent, x, y, w, h, fill, **attrs):
        ET.SubElement(parent, 'rect', x=f'{x:.4f}', y=f'{y:.4f}', width=f'{w:.4f}',
                      height=f'{h:.4f}', fill=fill, attrib=attrs)

    def label(parent, x, y, content, size, color, **attrs):
        ET.SubElement(parent, 'text', x=f'{x:.2f}', y=f'{y:.2f}', fill=color,
                      attrib={'font-size': str(size), **attrs}).text = content

    def percent(part):
        return f'{100 * part / report["file"]:.2f}'.replace('.', ',') + '%'

    rect(svg, 0, 0, 960, 446, '#ffffff')
    label(svg, 14, 27, 'Карта покрытия EXE', 22, '#17202a', **{'font-weight': 'bold'})
    label(svg, 946, 27, 'Восстановлено ' + percent(report['source']), 17, '#26384a',
          **{'text-anchor': 'end'})
    label(svg, 14, 53, legend, 16, '#334155')
    for row, x, y, w, h in tiles(report['rows'], 12, 68, 936, 365):
        key, _, color, size, recovered = row
        name, short = CATEGORY_NAMES[key]
        group = ET.SubElement(svg, 'g')
        ET.SubElement(group, 'title').text = f'{name} · восстановлено {recovered} из {size} байт'
        rect(group, x, y, w, h, color)
        shade = h * recovered / size
        if shade:
            rect(group, x, y + h - shade, w, shade, '#000000', opacity='.32')
        rect(group, x, y, w, h, 'none', stroke='#ffffff', **{'stroke-width': '1.5'})
        # White text with a dark outline remains legible across both fills.
        style = {'paint-order': 'stroke', 'stroke': '#293544', 'stroke-width': '2',
                 'stroke-linejoin': 'round'}
        for caption, font in ((name, 16), (short, 16), (short, 12)):
            if len(caption) * font * .65 + 12 <= w and h >= font + 8:
                label(group, x + 6, y + font + 4, caption, font, '#ffffff', **style)
                if h >= 48 and w >= 63:
                    label(group, x + 6, y + font + 24, percent(size), 14, '#ffffff', **style)
                break
        else:
            # Smallest tiles use the same initial as the interactive map.
            font = min(14, w * .8, h * .75)
            label(group, x + w / 2, y + h / 2 + font * .35, short[0].upper(),
                  font, '#ffffff', **style, **{'text-anchor': 'middle'})
    ET.indent(svg)
    return ET.tostring(svg, encoding='utf-8') + b'\n'
