"""Package complete calibration decisions and compact reproducibility artifacts."""
import sys,json,time,shutil
from pathlib import Path
from datetime import datetime,timezone
D=Path(__file__).parent
sys.path.insert(0,str(D));import run
def read(p):return json.loads(p.read_text(encoding='utf-8'))
s=read(D/'selection.json');pre={r['name']:r for r in read(D/'native-checker-preflight.json')}
r1=read(run.SCRATCH/'pass1-mechanical1/report.json');r2=read(run.SCRATCH/'pass2-branch/report.json')
attempts={}
for r in r1['rows']:attempts.setdefault(r['name'],[]).append({'source_pass':1,**r})
for r in r2['rows']:attempts.setdefault(r['name'],[]).append({'source_pass':2,**r})
semantic={
'sub_0046B978':'Пустая процедура: единственная инструкция RET. В Ghidra объект функции отсутствует; native index и reference bytes задают тело.',
'sub_007D95A0':'Возвращает signed Integer поля +8, делённый на zero-extended Word +14; инструкция CDQ и signed IDIV. Читаемая формула: Result := Self.Value div Self.Divisor.',
'sub_0078E450':'Записывает Byte из DL в поле +9 объекта по указателю Self+18h.',
'sub_005E9480':'Возвращает Boolean наличия бита 4 в байте родительского кадра по смещению -9; указатель кадра передаётся через стек. Кандидат cdecl использует явную адресную арифметику.',
'sub_00704738':'Возвращает элемент по индексу при 0 <= Index < Count; иначе 0. Count и массив принадлежат двум вложенным объектам.',
'sub_0053C32C':'При допустимом индексе записывает Integer в поле +1Ch записи размером 24h; иначе ничего не делает.',
'sub_005EE31C':'Если таблица отсутствует или Index >= Count, возвращает DefaultValue; иначе Items[Index+1]. Отрицательный индекс явно не отсекается.',
'sub_004CC3C0':'Присваивает Byte полю +76h только при изменении значения.',
'sub_0040EA3A':'Внутренний decimal parser: входной курсор ESI, результат EDX, курсор продвигается; учитывает знак и прекращает чтение при недесятичном символе или накопленном значении >=500. Это нестандартный интерфейс, не обычная функция Integer по Delphi register ABI.',
'sub_00768BD4':'Ищет первый объект с Key в поле +A8h, обходя List вперёд; возвращает индекс или -1.',
'sub_00546B54':'Ищет последний объект с Key в поле +4, обходя List назад; возвращает индекс или -1.',
'sub_008BB030':'Вложенный помощник кадра: считает начальные пробелы до лимита и дополнительную табуляцию, ставит байтовый флаг по -5. Начальная табуляция сразу возвращает 1.',
'sub_006844BC':'Stdcall wrapper: получает script root, проходит поля +4Ch/+6Ch и передаёт Email процедуре по 005B5FF8. Имена из Ghidra: LanPublicServerForgotPassword; прототипы зависимостей только рабочие предположения.',
'sub_005655A0':'Перебирает элементы до Count, сравнивает поле Name через прямой вызов 0040BE30 и вызывает 00565560 на первом совпадении. Семантика сравнения и удаления зависит от внешних тел.',
'sub_0068526C':'Получает менеджер, проверяет его через 005B72C0; если проверка истинна, повторно получает root и Count списка +7Ch через 005B36B4, иначе возвращает 0.',
'sub_005B4170':'Передаёт указатель на локальный Integer прямому вызову 005B3FB0 и возвращает записанный результат. Начальное значение локальной ячейки не задано, ECX сохраняется push ecx.',
'sub_0045A8A4':'Setter Byte по +17Ch; при изменении и ненулевом поле +184h вызывает виртуальный метод VMT+98h.',
'sub_0051641C':'Обновляет запись с проверками состояния, виртуальными callbacks, очередями и переносом элементов; преобразует Single в Double через FLD/FSTP. Декомпилятор теряет часть x87 аргументов; все вызовы и типы ещё не восстановлены.',
'sub_0046DD54':'Вызывает optional method/event в паре полей +270h/+274h, передавая Self, параметр и указатель на локальный результат. Контроль наличия использует Word +272h; точную модель event без контекста не утверждаем.',
'sub_00403F98':'REP STOSB/MOVSB заполняет 32-байтовое окно: leading zeros из DL, копирование длиной DH-DL, trailing zeros длиной 20h-DH. Сегмент ES — не свидетельство SEH; блокер здесь REP инструкции.',
'sub_007AD5D8':'Геометрический помощник: обходит рёбра/вершины объекта и выбирает ближайшую точку/пересечение. Прямые векторные вызовы и x87 вычисления; decompile содержит неразрешённые ST0..ST7.',
'sub_00615FB0':'Чтение/десериализация полей объекта из потока, строковых временных и Single. FS:[0] устанавливает обработчик исключений; есть cleanup/finally tails и unreachable owned bytes.',
'sub_00559B8C':'Вложенная процедура обрабатывает очередь строк в родительском кадре, с вложенными FS exception handlers и cleanup. Native ownership состоит из нескольких chunk; diagnose only.',
'sub_00739D3C':'Сериализация TerrainMap и модулей: маркеры TerrainMapBegin/End, MergeCamera, MergeModules, двойной цикл по ячейкам, множество прямых и виртуальных stream-write вызовов. Строки/relocated image addresses не поддержаны backend.'}
blocked={
'sub_007D95A0':'Strict bounded_body отвергает CDQ, затем потребовался бы IDIV. Checker не расширялся; исходная формула понятна, source pass не запускался.',
'sub_0040EA3A':'Статический CFG поддержан, но Delphi procedure/function ABI не выражает одновременно вход ESI, выход EDX и изменённый ESI без assembly/adapters. Source pass не запускался.',
'sub_0045A8A4':'Indirect virtual call [EDX+98h] не поддерживается strict checker.',
'sub_0051641C':'FPU FLD/FSTP, indirect virtual calls, absolute image byte и CDQ/IDIV выходят за контракт checker.',
'sub_0046DD54':'Indirect event call [EBX+270h] не поддерживается strict checker; прототип требует отдельного анализа.',
'sub_00403F98':'REP STOSB и REP MOVSB отсутствуют в INTEGER_OPS checker; не заменялись assembly escape.',
'sub_007AD5D8':'518 байт, CDQ/IDIV и x87; проверки полного тела текущим checker невозможны.',
'sub_00615FB0':'FS SEH, cleanup tail и unreachable body bytes. Ни исходные границы, ни checker не подменялись.',
'sub_00559B8C':'Несколько owned chunks, FS SEH и cleanup. Не создан фиктивный contiguous body; hash каждого chunk сохранён отдельно.',
'sub_00739D3C':'739 байт, indirect virtual calls и image/string operands; contract checker отвергает их.'}
rows=[]
for r in s['functions']:
    name=r['name'];e=read(D/'evidence'/(name+'.json'));a=attempts.get(name,[])
    if name in ['sub_005E9480','sub_008BB030']:
        a.append({'source_pass':2,'status':'compile_rejected','reason':'Constant expression violates subrange bounds','source':'proposed-source/'+name+'-pass2.pas',
                  'log':'compile/pass2/build/compiler.log' if name=='sub_005E9480' else 'compile/pass2-frame-loop/build/compiler.log'})
    accepted=next((x for x in reversed(a) if x['status'].endswith('_exact')),None)
    status=accepted['status'] if accepted else 'blocked' if name in blocked else 'rejected_after_two_source_passes'
    reason=blocked.get(name)
    if not accepted and not reason:reason='Первый source pass скомпилирован, но exact proof отвергнут: '+a[0]['reason']+'. Второй вариант прямой индексации negative offset не компилируется в Delphi 7.'
    rows.append({'va':r['va'],'va_hex':'0x%08X'%r['va'],'name':name,'declared_bytes':r['declared_bytes'],'group':r['group'],
      'chunks':r['chunks'],'native_sha256':r['native_sha256'],'owned_bytes_sha256':r['owned_bytes_sha256'],'features':r['features'],
      'evidence':'evidence/'+name+'.json','evidence_bytes_match':all(b['match_reference'] for b in e['bytes']),
      'semantic_understanding':semantic[name],'semantic_claim':'Static interpretation only; target not executed; no behavioral tests',
      'source_pass_count':len(a),'attempts':a,'proof_status':status,'blocked_or_rejected_reason':reason,
      'accepted_proof':accepted,'dependencies_claim':'Dependency stubs supply explicit call bindings only; callees/prototypes are not proved recovered',
      'timing':{'evidence_collection_seconds':e['collection_seconds'],'rpc_transport_seconds':sum(b['seconds'] for b in e['bytes'])+e['decompile']['seconds']+e.get('cfg',{}).get('seconds',0),
                'individual_model_seconds':'unavailable; model reasoning is not separately instrumented'}})
dest=D/'compile';dest.mkdir(exist_ok=True)
for rnd in ['pass1','pass1-mechanical1','pass2','pass2-branch','pass2-frame-loop']:
    src=run.SCRATCH/rnd
    for p in src.rglob('*'):
        if p.is_file() and (p.suffix.lower() in ['.pas','.dpr','.json','.dll','.map','.log']):
            out=dest/rnd/p.relative_to(src);out.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,out)
for p in run.SCRATCH.glob('connection-*.json'):shutil.copy2(p,D/p.name)
accepted=[r for r in rows if r['accepted_proof']]
now=datetime.now(timezone.utc)
start=datetime.fromisoformat(read(D/'usage-before.json')['utc'].replace('Z','+00:00'))
selection_names={r['name'] for r in s['functions']}
assert len(rows)==24 and len(selection_names)==24
assert all(r['evidence_bytes_match'] for r in rows)
assert run.pilot.inputs()[3]==s['pins']
timing={'start_utc':start.isoformat(),'artifact_report_utc':now.isoformat(),'wall_seconds_until_report':(now-start).total_seconds(),
 'rpc_transport_evidence_seconds':sum(r['timing']['rpc_transport_seconds'] for r in rows),
 'connection_rpc_seconds':sum(v['seconds'] for p in D.glob('connection-*.json') for v in read(p).values()),
 'successful_batch_compile_and_verify_seconds':r1['compile_verify_seconds']+r2['compile_verify_seconds'],
 'model_reasoning_seconds':'not measured separately; do not equate residual wall time to model compute',
 'budget':'Approximately 20-minute maximum effort; stopped after all 24 diagnoses and at most 2 substantive passes; unused time not artificially filled'}
report={'schema':1,'model':'GPT-6.1 Sol','reasoning':'high','speed':'unknown','service_tier':'unknown','selection_sha256':run.sha((D/'selection.json').read_bytes()),'pins':s['pins'],
 'count':24,'selected_bytes':s['selected_bytes'],'submitted_functions':len(r1['rows']),'accepted_count':len(accepted),
 'accepted_bytes':sum(r['declared_bytes'] for r in accepted),'literal_exact_count':sum(r['proof_status']=='literal_exact' for r in rows),
 'address_resolved_exact_count':sum(r['proof_status']=='address_resolved_exact' for r in rows),
 'blocked_count':sum(r['proof_status']=='blocked' for r in rows),'rejected_count':sum(r['proof_status']=='rejected_after_two_source_passes' for r in rows),
 'mechanical_events':[{'round':'pass1','error':'Helper declarations not exported by unit interface; corrected once without changing candidate body semantics'},
  {'round':'pass2','error':'Negative constant array index rejected at compile time; no valid binary; branch candidate recompiled separately unchanged'},
  {'round':'pass2-frame-loop','error':'Same negative-index compiler constraint confirmed for loop candidate separately'}],
 'guardrails':{'reference_checker_manifest_pins_unchanged':True,'target_executed':False,'recognizer_used':False,'prior_solved_source_read':False,'committed_or_pushed':False,
  'sample_replacements':0,'source_escape_hatches':False,'strict_checker_modified':False},'timing':timing,'functions':rows}
run.write_json(D/'report.json',report)
run.write_json(D/'timing.json',timing)
table='\n'.join('| %s | %s | %d | %d | %s |'%(r['va_hex'],r['group'],r['declared_bytes'],r['source_pass_count'],r['proof_status']) for r in rows)
readme=f'''# Калибровка GPT-6.1 Sol / high, 16 октября 2026

Реальный ограниченный первый проход на **24 новых функциях / {s['selected_bytes']} owned bytes**. Принято строгим checker **{len(accepted)} / 24**, **{sum(r['declared_bytes'] for r in accepted)} байт**: 2 literal exact, 10 address-resolved exact. Подготовлено 14 Pascal кандидатов; 10 функций диагностированы без компиляции, 2 остались rejected. Это не полное восстановление EXE и не поведенческий тест. Зависимости привязаны к прямым вызовам; их тела и прототипы не объявляются восстановленными.

Модель: GPT-6.1 Sol, reasoning high. Speed/service tier: unknown. Начальный UTC: {start.isoformat()}. Промежуточный срок завершения артефактов: {now.isoformat()}; затрачено {(now-start).total_seconds():.1f} s. Финальные usage snapshots и окончательная длительность добавляются отдельно после упаковки. Usage integer проценты не позволяют трактовать неизменность как бесплатную работу.

Выборка заморожена до чтения target source/decompile: seed 20261016, random.Random, четыре VA из каждого VA-sorted stratum. Precedence: boundary/nonclosed CFG/size>500; hard data/indirect/FPU/SEH; direct calls; loops; branches; simple. Excluded baseline 890 (796 Pascal + 94 stock DCU), union prior selections 80. Все шесть найденных selection файлов (experiments + .local) pinned. Под cap <=1200 осталось 21 120 функций; tail >1200 исключён: 278 / 735 814 байт. Не было замены кандидатов после неудач. Pool counts/bytes и полный tail в selection.json.

Native chunks hashed отдельно; sub_00559B8C не изображён contiguous. Harness compilation-subset.json содержит только 14 фактически предложенных contiguous функций, а полная frozen selection остаётся 24. Дизассемблирование и byte matches есть для всех 24, decompile для 23; пустая RET отсутствует в Ghidra function catalog. CFG запрошен только для loops/boundaries. Checker и reference pins совпали после работы. Production/source/recovered/reference не изменялись, target не запускался, коммитов/пуша нет.

Транспорт evidence RPC: {timing['rpc_transport_evidence_seconds']:.3f} s, connection RPC: {timing['connection_rpc_seconds']:.3f} s. Успешная batch compile + verify: {timing['successful_batch_compile_and_verify_seconds']:.3f} s. Время модели отдельно не измерено; остаток wall-clock нельзя выдавать за чистое вычисление модели.

| VA | Group | Bytes | Source passes | Proof |
|---|---|---:|---:|---|
{table}

В report.json для каждой функции: семантическое чтение, причины blocker/mismatch, оба source passes, точные accepted proof и bindings, evidence, тайминги. Static semantic understanding не равно проверке поведения. Hard cases включают CDQ/IDIV, x87, indirect events/VMT, REP и FS SEH; checker не расширялся.

Воспроизводимость: run.py делает select/collect/prepare/evaluate; candidates.py генерирует написанные вручную Pascal proposals, pass2.py — второй ограниченный проход. Существующую frozen selection не перезаписывать; для повторного эксперимента нужны новые output/scratch directories. compile/ содержит фактические PAS/DPR/MAP/DLL/log/report и неуспешные compile logs. Scratch: decomp/.local/sol-calibration-20261016. Usage-before/after/settled sanitized: accountId не сохраняется.
'''
(D/'README.md').write_text(readme,encoding='utf-8')
print(json.dumps({k:report[k] for k in ['count','selected_bytes','accepted_count','accepted_bytes','blocked_count','rejected_count','timing']},indent=2))
