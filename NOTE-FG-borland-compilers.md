# Для FG: компиляторы Borland нужны для сборки и checkpoint

Коротко: полная смешанная сборка требует двух компиляторов Borland, которых нет
ни в снимке, ни в `setup`. Без них `decomp.py mixed build` останавливается, поэтому
полного EXE и checkpoint перед публикацией не будет. Это нужно для каждой машины
и каждого клона, где выполняется интеграция.

## Что нужно

1. **Borland C++ 5.0** — для слоя zlib 1.0.4, опубликованного в main.
   Ошибка без него: `Set COSSACKS_BC50_ROOT to the pinned Borland C++ 5.0 installation`.
2. **Borland C++ 5.6 из C++Builder 6** — для C-слоёв JPEG 6b и zlib на BCC 5.6.
   Ошибка без него: `Borland C++ 5.6 not found: set COSSACKS_BCB6_ROOT`.

## Где скачать

- Borland C++ 5.0: официальной загрузки у правообладателя нет. Проект использует
  закреплённый архив GitHub
  <https://codeload.github.com/earthsiege2/borland-cpp-ide/zip/68856aab0269a3f2ccc314c2b54380ed3979bf12>.
  Это zip на 119 МБ, SHA-256
  `4b11deed8d1266c26744fc38047d68a00a1b6607549a92285deea336e70b7745`.
- C++Builder 6: официальный образ Embarcadero
  <https://altd.embarcadero.com/download/C++Builder6/english/ent/bcb_6_ent_en_disk1.iso>.
  Это ISO на 659 МБ; проверенная копия имела SHA-256
  `93a7052cf8d9c8e2bbe34492b73051a35a476c8ade9092cd5b7a49bc10ce0a04`.

## Куда положить (по желанию)

Достаточно положить их в `.local/tools` клона или любого его родительского каталога.
Переменные окружения не нужны:

- `.local/tools/bc50/{Bin,Include,Lib}`, распакованные функцией
  `extract_tools` из `decomp/experiments/zlib-104/compare_bc50_source.py`
  (она проверяет хеши архива, `bcc32.exe` и `tlink32.exe`);
- `.local/tools/bcb6/Install/program files/Borland/CBuilder6/{Bin,Include}` из ISO
  (через 7-Zip достаточно этих двух каталогов).

Иначе укажите `COSSACKS_BC50_ROOT` и `COSSACKS_BCB6_ROOT`. Одна копия в
`C:\cossacks-deep\.local\tools` подходит всем клонам внутри `C:\cossacks-deep`.
Команды распаковки есть в CONTRIBUTING.md, раздел «Компиляторы Borland C/C++ для
C-слоёв».

## Проверено

На дереве этой ветки в `C:\ni24` с обоими компиляторами сборка
`C3_NASM=decomp/recovered/tools/nasm.exe python decomp/decomp.py mixed build --project recovered`
дала образ байт-в-байт: SHA-256 `1a88936e…`, 5 768 048 байт, 305 chunks.
Хеши `bcc32.exe` обоих компиляторов совпали с закреплёнными.

## Пожелания

- Не храните компиляторы в Git и не публикуйте их: это сторонний проприетарный код.
  Место им в `.local/tools`, который не отслеживается.
- Не подменяйте их другими версиями ради прохождения сборки: закреплённые хеши
  отвергнут такую копию, и это правильно.
- Держите клоны на коротких путях. На длинном пути DCC32 падает без вывода
  (0xC0000005) на носителе Dialogs; этот worktree поэтому перенесён в `C:\ni24`.
- Если хотите, чтобы `doctor` сообщал об их отсутствии заранее, а не в конце
  сборки, это отдельная небольшая доработка `tools/recovery_setup.py`.
