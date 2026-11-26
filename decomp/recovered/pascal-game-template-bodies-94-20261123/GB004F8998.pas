unit GB004F8998;
interface
type
TM = record A: array[0..15] of Single; end;
TMA = array[0..1000] of TM;
PMA = ^TMA;
TQ = class(TObject)
  function dep_004F7CC8: PMA;
end;
TW = class(TObject)
  function dep_004F8CB0: TQ;
end;
TV = class(TObject)
  Pad: array[0..$20-5] of Byte;
  F20: TM;
end;
TX = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C: TW;
  F20: TM;
  F60: TV;
  F64: Integer;
  procedure dep_004F85A8;
  procedure sub_004F8998;
end;
function dep_004A405C(const A, B: TM): TM;
implementation
function TQ.dep_004F7CC8: PMA; begin Result := nil; end;
function TW.dep_004F8CB0: TQ; begin Result := nil; end;
procedure TX.dep_004F85A8; begin end;
function dep_004A405C(const A, B: TM): TM; begin end;
procedure TX.sub_004F8998;
begin
  F20 := dep_004A405C(F1C.dep_004F8CB0.dep_004F7CC8^[F64], F60.F20);
  dep_004F85A8;
end;
end.
