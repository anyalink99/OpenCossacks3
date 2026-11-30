unit GB008E5684_R3;
{ _Unit455: three per-thread WideStrings and a TFormatSettings global; its finalization clears the strings (the TFormatSettings global is finalized by the compiler after it). }
interface
uses SysUtils;
threadvar
  dep_0090D020: WideString;
  dep_0090D024: WideString;
  dep_0090D028: WideString;
var
  dep_00905F80: TFormatSettings;
procedure sub_008E5684;
implementation
procedure sub_008E5684;
begin end;
initialization
finalization
  dep_0090D020 := '';
  dep_0090D024 := '';
  dep_0090D028 := '';
end.
