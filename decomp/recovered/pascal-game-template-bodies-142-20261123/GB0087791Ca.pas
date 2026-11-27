unit GB0087791Ca;
interface
type
TCol = record R, G, B, A: Single; end;
TM = class(TObject)
  Pad: array[0..$18-5] of Byte;
  C: TCol;
end;
TC008749C8 = class(TObject)
  Pad: array[0..$E8-5] of Byte;
  FE8: TM;
end;
TD = class(TObject)
  function dep_Dyn: TObject; dynamic;
end;
TX = class(TObject)
  F4: TD;
  Pad: array[0..$1C-9] of Byte;
  F1C: TM;
  function IsStoredColor: Boolean;
end;
function dep_004A3830(const A, B: TCol): Boolean;
implementation
function TD.dep_Dyn: TObject; begin Result := nil; end;
function dep_004A3830(const A, B: TCol): Boolean; begin Result := False; end;
function TX.IsStoredColor: Boolean;
begin
  Result := not dep_004A3830((F4.dep_Dyn as TC008749C8).FE8.C, F1C.C);
end;
end.
