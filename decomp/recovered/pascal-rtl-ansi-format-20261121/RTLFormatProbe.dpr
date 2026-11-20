library RTLFormatProbe;

uses
  SysUtils in '..\pascal-fast-rtl-123\SysUtils.pas';

function StrFmt(Buffer, Format: PChar; const Args: array of const): PChar;
var
  Saved: record P: PChar end;
begin
  if (Buffer <> nil) and (Format <> nil) then
  begin
    Buffer[FormatBuf(Buffer^, MaxInt, Format^, StrLen(Format), Args)] := #0;
    Saved.P := Buffer;
  end
  else
    Saved.P := nil;
  Result := Saved.P;
end;

exports StrFmt;

begin
end.
