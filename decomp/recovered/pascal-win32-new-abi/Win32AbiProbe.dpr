library Win32AbiProbe;

uses Windows in '..\pascal-win32-value-helpers\Windows.pas',
  Types in '..\pascal-win32-value-helpers\Types.pas';

exports
  CreateWindowEx,
  CreateWindowExW,
  CreateWindow,
  CreateWindowExA,
  CreateWindowA,
  CreateWindowW,
  GetWindowTask,
  GetCurrentTime,
  MakeWord,
  MakeLong,
  HiWord,
  GlobalDiscard,
  GetFreeSpace;

begin
end.
