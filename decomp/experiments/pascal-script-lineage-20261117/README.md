# Pascal Script / CajScript / Innerfuse / RemObjects: проверка происхождения

Дата: 2026-11-17. Результат: проверенные исходники не устанавливают происхождение
игрового `ds* / TDS* / x64_*` от этой линии. Подходящая версия не найдена;
восстановлено **0 байт**, accepted ledger и исполняемые входы проекта не изменены.
Это не доказательство отсутствия любого далёкого или сильно переписанного предка.

## Что это за названия

[Официальная история RemObjects](https://www.remobjects.com/ps) связывает
CajScript → CajScript 2 / Innerfuse Pascal Script 2 → Pascal Script 3 → RemObjects
Pascal Script. Это поколения одного проекта Carlo Kok. IFPS2 интерпретирует
программу; IFPS3 разделяет компилятор и исполнитель собственного байткода.
В игре ранее независимо установлен машинный backend `TX64_*`, кодировщик
инструкций, linker и установка исполняемого буфера; подробности в
[первичном исследовании](../script-engine-20261025/README.md).
Архитектурное различие — дополнительный аргумент, не самостоятельный proof.
Наличие вспомогательных native callback bridges у скриптовой VM само по себе
не превращает её в совпадающий игровой backend.

Сайт RemObjects датирует начало 2001 годом, но извлечённый `ifps/history.txt`
содержит 1.0 от 21 января 2000, полную переработку 2.01 от 11 апреля 2000 и
переименование CajScript 2 в Innerfuse в 2.23 от 6 ноября 2000. Даты здесь
передают содержимое changelog, а не независимо удостоверенные даты релизов.
Самостоятельный CajScript 1.0 не добыт и побайтово не проверен.

## Полученные исходники

| Набор | Объём проверки | Результат идентификации |
|---|---|---|
| IFPS 2.82, history: 14 марта 2002 | 19 Pascal/include, модифицированная копия из Ant Movie Catalog | 0 имён классов, units, редких маркеров и строк ≥15 символов из fingerprint |
| IFPS3 1.04 / 1.20 beta3 / beta6 | 46 / 42 / 52 Pascal/include/def | Тот же результат; ограниченная достоверность происхождения ZIP, см. ниже |
| Три дополнения IFPS3 с сайта автора | 4 / 2 / 15 исходных файлов | Тот же результат и ограничение provenance |
| RemObjects HEAD и 2006, 2009, 2012–2016, 2020 | 9 срезов официального Git | Тот же результат |
| Вся доступная история Git | 863 коммита, 1 201 уникальный Pascal/include blob, 238 230 870 байт | 0 вхождений восьми редких маркеров |

Это объём проверенного исходного текста, не размер библиотеки внутри игры.
Скан всей истории ищет восемь маркеров; полное сравнение классов/units/строк
выполнено для 16 выбранных наборов, а не для каждой ревизии Git.
RemObjects HEAD закреплён на `20c4c18f8b73f9b27cd912751ee3e01070158101`.

Источники: [официальный Git](https://github.com/remobjects/pascalscript),
[Ant Movie Catalog](https://antp.be/software/moviecatalog/sources), CDX и replay
`carlo-kok.com/downloads/ifps3/`. Запросы, URL, статусы и хеши сохранены в JSON.
Ant прямо распространяет изменённый IFPS2; это не pristine архив оригинального релиза.

**Ограничение Web Archive:** все шесть replay-ответов являются читаемыми ZIP,
но SHA1 их тел не совпал с digest строки CDX. Причина не установлена. Они
изолированы от authenticated vendor comparisons, `identity_proof_eligible=false`;
использованы только как закреплённые образцы текста для исследовательского
сравнения и компиляции. Даже удачная компиляция не удостоверяет их происхождение.
Torry вместо IFPS3 1.02 отдаёт страницу входа; UCLA возвращает HTTP 403.
Они не выданы за скачанные исходники. Покрытие всех исторических релизов не заявляется.

## Свежие компиляции Delphi 7

`compile_probes.py` создаёт DLL с экспортами, удерживающими создание компилятора,
VM и Compile; для IFPS2 — создание интерпретатора, SetText и RunScript.
Экспорты нужны только линкеру: DLL и скрипты **не запускались**. Вендорские
исходники не правились, дополнительные пустые VCL resources не потребовались.

| Исходники | Состояние D7 | Удержано MAP-символов | Literal-кандидатов | Structural-кандидатов в игровом окне |
|---|---|---:|---:|---:|
| IFPS2 2.82 / Ant | Успех | 93 | 0 | 0 |
| IFPS3 1.04 | Успех | 242 | 1 | 0 |
| IFPS3 beta3 | Успех | 371 | 5 | 5 |
| IFPS3 beta6 | Успех | 381 | 6 | 8 |
| RemObjects 2006 | Успех | 515 | 10 | 11 |
| RemObjects 2015 | Успех | 553 | 10 | 11 |
| RemObjects 2013 / HEAD | Процесс DCC32 завершился 0xC0000005 без диагностики | — | Не проверено | Не проверено |

Все буквальные совпадения имеют длину **4–7 байт**: элементарные getters/setters,
`min`. Это общие тела Delphi, встречающиеся и вне исследуемой подсистемы.
Masked structural-кандидаты также не устанавливают связь исходников:

- 17 байт ErrorType в IFPS похожи на возврат имени компилятора при замаскированной
  строковой константе и вызове RTL. Native `0052F5C8` возвращает `x64 Compiler`;
  совпадение формы не даёт права привязать к нему класс ошибки IFPS.
- Самая длинная форма — 45 байт: `TPSProcedure.Destroy`,
  `TPSRuntimeAttribute.Destroy`, `TPSProcRec.Destroy` похожи на `0051702C`.
  В исходниках это только освобождение одного поля плюс inherited Destroy.
  Уже три разных класса RemObjects дают одну форму; принадлежность native
  объекта и связи его полей с этими классами не установлены.
- Остальное — коллекции и доступ к полям, 7–19 байт, часто несколько native VA.

Literal-поиск использует фиксированный исторический индекс функций, structural —
только окно `00517000..00536300`. Генерируемые тела ограничиваются MAP и полным
достижимым CFG по существующему matcher; проверка не обрезает функции на первом RET.
Поиск не является полным сравнением внеиндексного кода либо всех нелинкованных
методов. Ни один кандидат не прошёл установление класса/ABI/bindings и строгий
source proof; поэтому ни один не принят и source credit равен нулю.

## Файлы и повторение

- `source-comparison.json`, `all-history.json`: сравнение исходников и история.
- `compiled-probes.json`: точные DPR, compiler commands/logs, SHA256 DLL/MAP,
  все literal и structural-кандидаты с адресами и references.
- `summary.json`, `verification.json`: закреплённые входы и проверка целостности.
- Исходные архивы, checkout-срезы и продукты D7 лежат в исключённом из Git
  `.local/pascal-script-lineage-20261117/`; хеши позволяют проверить их при наличии.

Команды выполняются с отдельным shared resource claim по CONTRIBUTING.md:

```text
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/pascal-script-lineage-20261117/acquire.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/pascal-script-lineage-20261117/fetch_early.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/pascal-script-lineage-20261117/fetch_archived.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/pascal-script-lineage-20261117/compare.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/pascal-script-lineage-20261117/compile_probes.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/pascal-script-lineage-20261117/verify.py
```

`summarize.py` замораживает новый отчёт при осознанном обновлении исследования;
не запускайте его вместо проверки сохранённых входов. Эта партия не устанавливает
код и не требует нового EXE checkpoint. Runtime/source-edit стадии не выполнялись.
