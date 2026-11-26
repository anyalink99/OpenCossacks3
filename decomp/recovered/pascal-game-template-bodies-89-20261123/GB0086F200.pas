unit GB0086F200;
interface
type
TE = class(TObject)
  function dep_00863C3C(P: TObject): Integer;
end;
TD = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TE;
end;
TC = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TD;
end;
TB = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC;
  procedure dep_007CA4F8(I: Integer);
end;
TX = class(TObject)
  F4: Integer;
  F8: TB;
  Pad0: array[0..$34-$C-1] of Byte;
  F34: Pointer;
  Pad1: array[0..$4C-$38-1] of Byte;
  F4C: Integer;
  procedure sub_0086F200;
end;
implementation
function TE.dep_00863C3C(P: TObject): Integer; begin Result := 0; end;
procedure TB.dep_007CA4F8(I: Integer); begin end;
procedure TX.sub_0086F200;
begin
  if F34 <> nil then begin
  if F4C < 0 then F4C := F8.FC8.F28.F10.dep_00863C3C(TObject(F34));
  F8.dep_007CA4F8(F4C);
  end;
end;
end.
