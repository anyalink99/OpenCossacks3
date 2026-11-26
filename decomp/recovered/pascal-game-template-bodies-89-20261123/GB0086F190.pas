unit GB0086F190;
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
  Pad0: array[0..$20-$C-1] of Byte;
  F20: Pointer;
  Pad1: array[0..$44-$20-5] of Byte;
  F44: Integer;
  procedure sub_0086F190;
end;
implementation
function T10.dep_00863C3C(P: Integer): Integer; begin Result := 0; end;
procedure T8.dep_007CA4F8(V: Integer); begin end;
procedure TX.sub_0086F190;
begin
  if F20 = nil then Exit;
  if F44 < 0 then F44 := F8.FC8.F28.F10.dep_00863C3C(Integer(F20));
  F8.dep_007CA4F8(F44);
end;
end.
