unit GB004F0A0C;
interface
type
TA = class(TObject)
  procedure dep_004EFD18;
end;
TX = class;
TB = class(TObject)
  function dep_004F0D48(P: TObject): TX;
end;
TX = class(TObject)
  F4: TB;
  Pad0: array[0..$18-8-1] of Byte;
  F18: TA;
  Pad1: array[0..$68-$1C-1] of Byte;
  F68: Pointer;
  procedure sub_004F0A0C;
end;
implementation
procedure TA.dep_004EFD18; begin end;
function TB.dep_004F0D48(P: TObject): TX; begin Result := nil; end;
procedure TX.sub_004F0A0C;
var O: TX;
begin
  F18.dep_004EFD18;
  if F68 <> nil then begin
    O := F4.dep_004F0D48(TObject(F68));
    if O <> nil then O.sub_004F0A0C;
  end;
end;
end.
