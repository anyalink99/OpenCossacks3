unit GB0056DE60;
{$G+}
interface
uses GC0056DE60;
type
TW0056DE60_0 = class;
TW0056DE60_1 = class;
TW0056DE60_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0056DE60_1;
  F1C: Integer;
end;
TW0056DE60_1 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: Integer;
  F48: Integer;
end;
TV0056DE60 = class(TObject) procedure sub_0056DE60(A: TW0056DE60_0); end;
implementation
procedure TV0056DE60.sub_0056DE60(A: TW0056DE60_0);
begin
  dep_009031D8(A.F1C, -1);
  if A.F18.F44 > 1 then begin
dep_009031DC(A.F1C, 2);
end else begin
dep_009031DC(A.F1C, 1);
end;
  if A.F18.F48 > 0 then begin
dep_009031B8(A.F1C, A.F18.F48);
end;
  dep_009031D8(A.F1C, 0);
end;
end.
