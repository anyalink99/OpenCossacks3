"""Optional Matplotlib view of tools/exe_inventory.py output; no analysis side effects."""
import argparse
import json
from pathlib import Path

import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter


def main():
    root=Path(__file__).resolve().parents[1]
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--input',type=Path,default=root/'docs/exe-inventory/summary.json')
    parser.add_argument('--output',type=Path,default=root/'docs/exe-inventory/overview.png')
    args=parser.parse_args()
    data=json.loads(args.input.read_text(encoding='utf-8'))
    p=data['physical_bytes']; total=data['file_bytes']
    groups=[
        ('Код фиксированного индекса',p['indexed_pascal']+p['indexed_remaining']),
        ('Кандидаты на строки Delphi',p['delphi_string_candidates']),
        ('Фрагменты VMT и метаданных',p['vmt_metadata']),
        ('Доказанные интервалы вне индекса',p['proved_outside_index']),
        ('Код / данные: не разделены',p['executable_unresolved']+p['zero_runs']),
        ('Остальные PE-области и данные',sum(p.get(k,0) for k in ['pe_headers','resources','relocations','imports_exports','data_sections','unmapped_file'])),
    ]
    assert sum(v for _,v in groups)==total
    plt.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'text.color':'#26374b',
                         'axes.labelcolor':'#536578','xtick.color':'#536578','ytick.color':'#26374b'})
    fig=plt.figure(figsize=(17,8.5),facecolor='white')
    layout=fig.add_gridspec(1,2,width_ratios=[1,1.5],left=.035,right=.96,top=.85,bottom=.26,wspace=.57)
    pie=fig.add_subplot(layout[0,0]);bars=fig.add_subplot(layout[0,1])
    colors=['#3268bd','#23999b','#9b75b5','#d5a13c','#aeb9c8','#637489']
    wedges,_,_=pie.pie([v for _,v in groups],colors=colors,startangle=90,counterclock=False,
        wedgeprops={'width':.32,'edgecolor':'white','linewidth':2},
        autopct=lambda pct: f'{pct:.1f}%'.replace('.',',') if pct>=2 else '',
        pctdistance=.84,textprops={'fontsize':11,'color':'white'})
    pie.text(0,0,'5,768 МБ\nвесь EXE',ha='center',va='center',fontsize=18,linespacing=1.5)
    pie.set_title('Содержимое файла',fontsize=17,pad=16)
    labels=[f'{name} — {value/total*100:.1f}%'.replace('.',',') for name,value in groups]
    pie.legend(wedges,labels,loc='upper center',bbox_to_anchor=(.5,-.04),frameon=False,
               fontsize=10.5,handlelength=1,labelspacing=.7)
    systems=sorted(data['systems'],key=lambda r:-r['file_bytes'])
    y=list(range(len(systems)))
    inside=[r['indexed_bytes']/1e6 for r in systems]
    outside=[r['outside_index_bytes']/1e6 for r in systems]
    bars.barh(y,inside,color='#3268bd',label='В индексе',height=.66)
    bars.barh(y,outside,left=inside,color='#aeb9c8',label='Вне индекса',height=.66)
    bars.set_yticks(y,[r['label'] for r in systems]);bars.invert_yaxis()
    bars.set_xlim(0,max(r['file_bytes']/1e6 for r in systems)*1.17)
    for row,a,b in zip(y,inside,outside):
        bars.text(a+b+.02,row,f'{a+b:.3f}'.replace('.',','),va='center',fontsize=10)
    bars.set_xlabel('МБ · 1 МБ = 1 000 000 байт',labelpad=12)
    bars.set_title('Приблизительная карта подсистем',fontsize=17,pad=16)
    bars.legend(loc='lower right',frameon=False)
    bars.xaxis.set_major_formatter(FuncFormatter(lambda x,_:f'{x:g}'.replace('.',',')))
    bars.grid(axis='x',color='#e6ebf0',linewidth=.8);bars.set_axisbelow(True)
    for spine in bars.spines.values():spine.set_visible(False)
    bars.tick_params(length=0,pad=8)
    fig.text(.035,.945,'Предварительный учёт всего EXE',fontsize=23,weight='medium')
    fig.text(.035,.9,'Физические суммы точны; назначение части областей — исследовательская оценка.',fontsize=12,color='#536578')
    fig.text(.55,.12,'«Вне индекса» включает данные, метаданные и неизвестный код.\n'
             'Неопределённые байты могут принадлежать любой подсистеме.\n'
             'Размеры областей не показывают трудоёмкость или готовность.',
             fontsize=11,color='#536578',linespacing=1.6)
    args.output.parent.mkdir(parents=True,exist_ok=True)
    fig.savefig(args.output,dpi=170,facecolor='white')
    print(args.output)


if __name__=='__main__':main()
