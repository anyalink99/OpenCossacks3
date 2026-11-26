unit GB004A19B0;
interface
type
TP004A19B0 = class(TObject)
  constructor Create;
end;
TV004A19B0 = class(TP004A19B0)
  Pad0: array[0..$14-5] of Byte;
  F14: AnsiString;
  F18: Word;
  procedure dep_00428498(const S: AnsiString);
  procedure dep_00427C84(V: Int64);
  constructor Create(const A: AnsiString; B: Word);
end;
implementation
constructor TP004A19B0.Create; begin end;
procedure TV004A19B0.dep_00428498(const S: AnsiString); begin end;
procedure TV004A19B0.dep_00427C84(V: Int64); begin end;
constructor TV004A19B0.Create(const A: AnsiString; B: Word);
begin
  F14 := A;
  F18 := B;
  inherited Create;
  if (F14 <> '') and (B and 1 = 0) then begin
    dep_00428498(A);
    dep_00427C84(0);
  end;
end;
end.
