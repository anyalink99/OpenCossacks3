unit XOverlayText;

{ Texts of the in-game overlay panels written in the engine (update banner,
  incomplete-installation warning, error panel) in English, Russian,
  Ukrainian and Polish; the other game languages show English.

  Texts with %s / %d are Format patterns (OvlTextFmt). The file is UTF-8,
  like the rest of the overlay text. }

{$IFDEF FPC}{$MODE DELPHI}{$H+}{$ENDIF}

interface

type
  TOvlLang = (olEn, olRu, olUk, olPl);

  TOvlText = (
    otUpdAvailable,
    otUpdApply,
    otUpdLater,
    otUpdDownloading,
    otUpdApplying,
    otUpdError,
    otClose,
    otInstTitle,
    otInstSub,
    otInstFix1,
    otInstFix2,
    otInstOpen,
    otInstContinue,
    otInstExit,
    otInstMore,
    otErrGame,
    otErrScriptCompile,
    otErrModScript,
    otErrAssert,
    otErrEngine,
    otErrCrash,
    otErrScriptStopped,
    otExNil,
    otExAccess,
    otExDivZero,
    otExRange,
    otExStack,
    otExLimit,
    otExMemory,
    otExFloat,
    otExConvert,
    otExPointer,
    otErrCount,
    otErrMeta,
    otFileReport,
    otFileLog,
    otFileDump,
    otGameRuns,
    otSendTwoFiles,
    otSendOneFile,
    otCopyText,
    otCopied,
    otScreenshot,
    otSaved,
    otLogsFolder,
    otCloseEsc,
    otShotSaved,
    otShotFailed
  );

function OvlText(Id: TOvlText; Lang: TOvlLang): AnsiString;
function OvlTextFmt(Id: TOvlText; Lang: TOvlLang; const Args: array of const): AnsiString;

implementation

uses
  SysUtils;

const
  cOvlTexts: array[TOvlText, TOvlLang] of AnsiString = (
    { otUpdAvailable }
    ('OpenCossacks3 v%s available',
     'Доступно обновление OpenCossacks3 v%s',
     'Доступне оновлення OpenCossacks3 v%s',
     'Dostępna aktualizacja OpenCossacks3 v%s'),
    { otUpdApply }
    ('Update',
     'Обновить',
     'Оновити',
     'Aktualizuj'),
    { otUpdLater }
    ('Later',
     'Позже',
     'Пізніше',
     'Później'),
    { otUpdDownloading }
    ('Downloading update... %d%%',
     'Загрузка обновления... %d%%',
     'Завантаження оновлення... %d%%',
     'Pobieranie aktualizacji... %d%%'),
    { otUpdApplying }
    ('Applying update and restarting...',
     'Применение обновления и перезапуск...',
     'Встановлення оновлення та перезапуск...',
     'Instalowanie aktualizacji i ponowne uruchamianie...'),
    { otUpdError }
    ('Update error: %s',
     'Ошибка обновления: %s',
     'Помилка оновлення: %s',
     'Błąd aktualizacji: %s'),
    { otClose }
    ('Close',
     'Закрыть',
     'Закрити',
     'Zamknij'),
    { otInstTitle }
    ('Incomplete OpenCossacks3 Installation',
     'Неполная установка OpenCossacks3 (Win64)',
     'Неповне встановлення OpenCossacks3 (Win64)',
     'Niepełna instalacja OpenCossacks3 (Win64)'),
    { otInstSub }
    ('It looks like only cossacks.exe was replaced without the win64/ folder.',
     'Похоже, вы заменили только cossacks.exe без папки win64/.',
     'Схоже, ви замінили лише cossacks.exe без теки win64/.',
     'Wygląda na to, że podmieniono tylko cossacks.exe bez folderu win64/.'),
    { otInstFix1 }
    ('Extract the ENTIRE release zip (including the win64/ folder) into your game directory.',
     'Распакуйте ВЕСЬ архив релиза (включая папку win64/) в папку с игрой.',
     'Розпакуйте ВЕСЬ архів релізу (разом із текою win64/) у теку з грою.',
     'Rozpakuj CAŁE archiwum wydania (razem z folderem win64/) do folderu gry.'),
    { otInstFix2 }
    ('A full diagnostic report has been saved to oc3_diag.log next to cossacks.exe.',
     'Подробный диагностический отчет сохранен в oc3_diag.log рядом с cossacks.exe.',
     'Докладний діагностичний звіт збережено в oc3_diag.log поруч із cossacks.exe.',
     'Pełny raport diagnostyczny zapisano w oc3_diag.log obok cossacks.exe.'),
    { otInstOpen }
    ('Open Game Folder',
     'Открыть папку игры',
     'Відкрити теку гри',
     'Otwórz folder gry'),
    { otInstContinue }
    ('Continue (Esc)',
     'Продолжить (Esc)',
     'Продовжити (Esc)',
     'Kontynuuj (Esc)'),
    { otInstExit }
    ('Exit',
     'Выход',
     'Вихід',
     'Wyjście'),
    { otInstMore }
    ('... and %d more (see oc3_diag.log)',
     '... и еще %d (см. oc3_diag.log)',
     '... і ще %d (див. oc3_diag.log)',
     '... i %d więcej (zob. oc3_diag.log)'),
    { otErrGame }
    ('Game error',
     'Ошибка игры',
     'Помилка гри',
     'Błąd gry'),
    { otErrScriptCompile }
    ('Script did not compile',
     'Скрипт не скомпилирован',
     'Скрипт не скомпільовано',
     'Skrypt się nie skompilował'),
    { otErrModScript }
    ('Mod script error',
     'Ошибка в скрипте мода',
     'Помилка в скрипті мода',
     'Błąd w skrypcie moda'),
    { otErrAssert }
    ('Engine check failed',
     'Сбой проверки в движке',
     'Збій перевірки в рушії',
     'Nieudana kontrola w silniku'),
    { otErrEngine }
    ('Engine error',
     'Ошибка движка',
     'Помилка рушія',
     'Błąd silnika'),
    { otErrCrash }
    ('The game crashed',
     'Игра аварийно завершилась',
     'Гра аварійно завершилася',
     'Gra uległa awarii'),
    { otErrScriptStopped }
    ('Script "%s" stopped with an error',
     'Скрипт "%s" остановился из-за ошибки',
     'Скрипт "%s" зупинився через помилку',
     'Skrypt "%s" zatrzymał się z powodu błędu'),
    { otExNil }
    ('An engine function got an empty or already deleted object (for example a wrong handle). This is usually a mistake in the script, on the line shown.',
     'Функции движка передали пустой или уже удалённый объект (например, неверный хэндл). Обычно это ошибка в скрипте, в указанной строке.',
     'Функції рушія передали порожній або вже видалений об''єкт (наприклад, неправильний хендл). Зазвичай це помилка в скрипті, у вказаному рядку.',
     'Funkcja silnika otrzymała pusty lub już usunięty obiekt (np. błędny uchwyt). Zwykle to błąd w skrypcie, we wskazanej linii.'),
    { otExAccess }
    ('The engine accessed memory it must not access.',
     'Движок обратился к памяти, к которой нельзя обращаться.',
     'Рушій звернувся до пам''яті, до якої не можна звертатися.',
     'Silnik odwołał się do pamięci, do której nie ma dostępu.'),
    { otExDivZero }
    ('Division by zero.',
     'Деление на ноль.',
     'Ділення на нуль.',
     'Dzielenie przez zero.'),
    { otExRange }
    ('An index went outside an array or list.',
     'Номер элемента вышел за границы массива или списка.',
     'Номер елемента вийшов за межі масиву або списку.',
     'Indeks wyszedł poza zakres tablicy lub listy.'),
    { otExStack }
    ('Calls nested too deep (most likely endless recursion).',
     'Слишком глубокая вложенность вызовов (скорее всего, бесконечная рекурсия).',
     'Занадто глибока вкладеність викликів (найімовірніше, нескінченна рекурсія).',
     'Zbyt głębokie zagnieżdżenie wywołań (najpewniej nieskończona rekurencja).'),
    { otExLimit }
    ('The script ran too long (most likely an endless loop) and was stopped.',
     'Скрипт работал слишком долго (скорее всего, бесконечный цикл) и был остановлен.',
     'Скрипт працював занадто довго (найімовірніше, нескінченний цикл) і був зупинений.',
     'Skrypt działał zbyt długo (najpewniej nieskończona pętla) i został zatrzymany.'),
    { otExMemory }
    ('Out of memory.',
     'Не хватило памяти.',
     'Не вистачило пам''яті.',
     'Zabrakło pamięci.'),
    { otExFloat }
    ('An invalid floating-point operation (for example the result is infinite).',
     'Недопустимая операция с дробным числом (например, результат бесконечность).',
     'Неприпустима операція з дробовим числом (наприклад, результат - нескінченність).',
     'Niedozwolona operacja na liczbie zmiennoprzecinkowej (np. wynik jest nieskończony).'),
    { otExConvert }
    ('A value could not be converted, for example text to a number.',
     'Не удалось преобразовать значение, например текст в число.',
     'Не вдалося перетворити значення, наприклад текст на число.',
     'Nie udało się przekształcić wartości, np. tekstu na liczbę.'),
    { otExPointer }
    ('Memory is corrupted: an invalid pointer is being freed.',
     'Память повреждена: освобождается неверный указатель.',
     'Пам''ять пошкоджено: звільняється неправильний вказівник.',
     'Pamięć jest uszkodzona: zwalniany jest nieprawidłowy wskaźnik.'),
    { otErrCount }
    ('Errors: %d',
     'Ошибки: %d',
     'Помилки: %d',
     'Błędy: %d'),
    { otErrMeta }
    ('Times: %d   |   first %s, last %s   |   OpenCossacks3 v%s',
     'Повторов: %d   |   впервые %s, последний раз %s   |   OpenCossacks3 v%s',
     'Повторів: %d   |   уперше %s, востаннє %s   |   OpenCossacks3 v%s',
     'Powtórzeń: %d   |   pierwszy raz %s, ostatnio %s   |   OpenCossacks3 v%s'),
    { otFileReport }
    ('Report: %s',
     'Отчёт: %s',
     'Звіт: %s',
     'Raport: %s'),
    { otFileLog }
    ('Log: %s',
     'Лог: %s',
     'Лог: %s',
     'Log: %s'),
    { otFileDump }
    ('Dump: %s',
     'Дамп: %s',
     'Дамп: %s',
     'Zrzut pamięci: %s'),
    { otGameRuns }
    ('The game keeps running. ',
     'Игра продолжается. ',
     'Гра продовжується. ',
     'Gra działa dalej. '),
    { otSendTwoFiles }
    ('Send these two files to the developers ("Open logs folder").',
     'Отправьте разработчикам эти два файла (кнопка "Папка с логами").',
     'Надішліть розробникам ці два файли (кнопка "Тека з логами").',
     'Wyślij te dwa pliki twórcom (przycisk "Folder z logami").'),
    { otSendOneFile }
    ('Send this file to the developers ("Open logs folder").',
     'Отправьте разработчикам этот файл (кнопка "Папка с логами").',
     'Надішліть розробникам цей файл (кнопка "Тека з логами").',
     'Wyślij ten plik twórcom (przycisk "Folder z logami").'),
    { otCopyText }
    ('Copy text',
     'Скопировать текст',
     'Скопіювати текст',
     'Kopiuj tekst'),
    { otCopied }
    ('Copied',
     'Скопировано',
     'Скопійовано',
     'Skopiowano'),
    { otScreenshot }
    ('Screenshot',
     'Скриншот',
     'Знімок екрана',
     'Zrzut ekranu'),
    { otSaved }
    ('Saved',
     'Сохранено',
     'Збережено',
     'Zapisano'),
    { otLogsFolder }
    ('Open logs folder',
     'Папка с логами',
     'Тека з логами',
     'Folder z logami'),
    { otCloseEsc }
    ('Close (Esc)',
     'Закрыть (Esc)',
     'Закрити (Esc)',
     'Zamknij (Esc)'),
    { otShotSaved }
    ('Screenshot saved: %s',
     'Скриншот сохранён: %s',
     'Знімок збережено: %s',
     'Zapisano zrzut ekranu: %s'),
    { otShotFailed }
    ('Could not save the screenshot',
     'Не удалось сохранить скриншот',
     'Не вдалося зберегти знімок',
     'Nie udało się zapisać zrzutu ekranu')
  );

function OvlText(Id: TOvlText; Lang: TOvlLang): AnsiString;
begin
  Result := cOvlTexts[Id, Lang];
  if Result = '' then
    Result := cOvlTexts[Id, olEn];
end;

function OvlTextFmt(Id: TOvlText; Lang: TOvlLang; const Args: array of const): AnsiString;
begin
  try
    Result := AnsiString(Format(string(OvlText(Id, Lang)), Args));
  except
    Result := AnsiString(Format(string(cOvlTexts[Id, olEn]), Args));
  end;
end;

end.
