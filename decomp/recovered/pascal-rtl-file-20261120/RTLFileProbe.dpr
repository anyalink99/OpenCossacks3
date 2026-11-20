library RTLFileProbe;

uses
  SysUtils in '..\pascal-fast-rtl-123\SysUtils.pas',
  TypInfo in '..\pascal-fast-rtl-123\TypInfo.pas',
  Classes in '..\pascal-fast-rtl-123\Classes.pas';

procedure KeepFileMethods(Stream: TMemoryStream; const FileName: string);
begin
  Stream.LoadFromFile(FileName);
  Stream.SaveToFile(FileName);
end;

exports KeepFileMethods;

begin
end.
