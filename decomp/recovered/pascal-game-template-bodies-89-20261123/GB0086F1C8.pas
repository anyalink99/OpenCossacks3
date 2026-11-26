unit GB0086F1C8;
interface
type
T10 = class(TObject)
  function dep_00863C3C(P: Integer): Integer;
end;
T28 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: T10;
end;
TC8 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: T28;
end;
T8 = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC8;
  procedure dep_007CA4F8(V: Integer);
end;
TX = class(TObject)
  F4: Integer;
  F8: T8;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: Pointer;
  Pad1: array[0..$48-$24-5] of Byte;
  F48: Integer;
  procedure sub_0086F1C8;
end;
implementation
function T10.dep_00863C3C(P: Integer): Integer; begin Result := 0; end;
procedure T8.dep_007CA4F8(V: Integer); begin end;
procedure TX.sub_0086F1C8;
begin
  if F24 = nil then Exit;
  if F48 < 0 then F48 := F8.FC8.F28.F10.dep_00863C3C(Integer(F24));
  F8.dep_007CA4F8(F48);
end;
end.
