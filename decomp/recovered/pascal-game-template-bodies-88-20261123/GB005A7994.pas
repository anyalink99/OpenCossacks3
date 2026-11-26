unit GB005A7994;
interface
type
TXEditControl = class(TObject)
  Pad0: array[0..$1C0-5] of Byte;
  F1C0: AnsiString;
  Pad1: array[0..$278-$1C4-1] of Byte;
  F278: Integer;
  Pad2: array[0..3] of Byte;
  F280: Integer;
  Pad3: array[0..3] of Byte;
  F288: Integer;
  procedure M320(const S: AnsiString);
end;
implementation
procedure TXEditControl.M320(const S: AnsiString);
begin
  F1C0 := S;
  if (F280 <> 0) and (Length(F1C0) > F280) then
    Delete(F1C0, F280, Length(F1C0));
  F278 := Length(F1C0) + 1;
  if F278 <= 1 then F288 := 0;
end;
end.
