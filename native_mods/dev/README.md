# dev/ — dev-only инжекторы для отладки

Python-инжекторы для разработки плагинов. Конечный пользователь
использует `c3patch.exe` loader; эти скрипты — только для dev-workflow
(быстрая инъекция нового билда DLL без перепаковки через build_all.bat).

## Скрипты

### `attach.py` — инжект в работающий cossacks
```bash
python attach.py --dll plugins/give_resources/give_resources.dll
```
Поиск процесса cossacks.exe через Toolhelp32, инжект через
`OpenProcess + WriteProcessMemory + CreateRemoteThread(LoadLibraryA)`.
Cross-bitness (64-bit Python → 32-bit cossacks) обработана: парсит
`SysWOW64\kernel32.dll` для RVA `LoadLibraryA`, плюс Toolhelp32
для базы 32-bit kernel32 в target.

Используется когда: cossacks уже запущен через Steam, надо протестить
новый билд плагина — переинжектить (после Stop-Process cossacks +
restart через Steam).

### `inject.py` — запуск свежего cossacks + инжект
```bash
python inject.py --dll plugins/give_resources/give_resources.dll
```
`CreateProcess(SUSPENDED)` + brief `NtResumeProcess` для WOW64 init +
`SuspendThread(main)` + injection + `ResumeThread`.

⚠ **НЕ работает если cossacks уже запущен через Steam.** Steam-mutex
убивает spawned stub-cossacks мгновенно, фокус возвращается к старому
окну — DLL грузится в умирающий stub. Юзеру кажется «ничего не
произошло». В этом случае — использовать `attach.py`.

### `hello.cpp` / `hello.dll`
Минимальный POC DLL — пишет `DLL_PROCESS_ATTACH` запись в
`C:\Temp\cossacks_inject.log`. Используется как тест что injection
работает (без любой mod-логики).

```bash
python attach.py --dll dev/hello.dll
# или
python inject.py --dll dev/hello.dll C:\Windows\SysWOW64\ping.exe -n 30 127.0.0.1
```

## Build hello.dll

```bash
cd dev
build.bat   # vcvars32 + cl /LD /MT hello.cpp /Fe:hello.dll
```

## Workflow добавления нового плагина

1. Скопировать template из `plugins/give_resources/`.
2. Реализовать логику.
3. `build.bat` в папке плагина.
4. Запустить cossacks через Steam, дойти до меню.
5. `python ../dev/attach.py --dll my_plugin/my_plugin.dll`.
6. Тест в матче, проверять `C:\Temp\cossacks_inject.log`.
7. Итерация: Stop-Process cossacks → restart через Steam → re-attach.

После полного цикла отладки — добавить плагин в `c3patch.ini.example`,
прогнать `build_all.bat` для финального stage в `dist/`.
