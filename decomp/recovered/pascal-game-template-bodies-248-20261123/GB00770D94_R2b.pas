unit GB00770D94_R2b;
interface
uses Classes;
type
TX = class(TObject)
  Pad0: array[0..$388-5] of Byte;
  F388: TStrings;
  procedure sub_00770D94(const S: string);
end;
implementation
procedure TX.sub_00770D94(const S: string);
var I: Integer;
begin
  while F388.IndexOf(S) >= 0 do begin
    I := F388.IndexOf(S);
    F388.Delete(I);
  end;
end;
end.
