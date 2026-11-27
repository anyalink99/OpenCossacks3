unit GB00676BEC;
interface
type
TQ = class(TObject)
  procedure dep_007424FC(V: Integer);
end;
TR = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
  F64: Integer;
  F68: Integer;
  F6C: Integer;
  F70: Integer;
  F74: Integer;
  F78: Integer;
  F7C: Integer;
end;
TB = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TQ;
end;
TA = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TB;
  function dep_00705DBC: TR;
end;
function dep_00705944: TA;
procedure sub_00676BEC(K: Integer); stdcall;
implementation
procedure TQ.dep_007424FC(V: Integer); begin end;
function TA.dep_00705DBC: TR; begin Result := nil; end;
function dep_00705944: TA; begin Result := nil; end;
procedure sub_00676BEC(K: Integer); stdcall;
begin
  case K of
    1: dep_00705944.F4C.F68.dep_007424FC(dep_00705944.dep_00705DBC.F5C);
    2: dep_00705944.F4C.F68.dep_007424FC(dep_00705944.dep_00705DBC.F64);
    3: dep_00705944.F4C.F68.dep_007424FC(dep_00705944.dep_00705DBC.F4C);
    4: dep_00705944.F4C.F68.dep_007424FC(dep_00705944.dep_00705DBC.F54);
    5: dep_00705944.F4C.F68.dep_007424FC(dep_00705944.dep_00705DBC.F60);
    6: dep_00705944.F4C.F68.dep_007424FC(dep_00705944.dep_00705DBC.F68);
    7: dep_00705944.F4C.F68.dep_007424FC(dep_00705944.dep_00705DBC.F50);
    8: dep_00705944.F4C.F68.dep_007424FC(dep_00705944.dep_00705DBC.F58);
    9: dep_00705944.F4C.F68.dep_007424FC(dep_00705944.dep_00705DBC.F70);
    10: dep_00705944.F4C.F68.dep_007424FC(dep_00705944.dep_00705DBC.F78);
    11: dep_00705944.F4C.F68.dep_007424FC(dep_00705944.dep_00705DBC.F7C);
  else
    dep_00705944.F4C.F68.dep_007424FC(dep_00705944.dep_00705DBC.F74);
  end;
end;
end.
