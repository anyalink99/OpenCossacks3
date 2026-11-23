unit GB00562260;
interface
type
TV00562260 = class;
TW00562260_1 = class;
TW00562260_2 = class;
TW00562260_3 = class;
TV00562260 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00562260_3;
  Pad1: array[0..7] of Byte;
  F18: Byte;
  Pad2: array[0..2] of Byte;
  F1C: TW00562260_1;
  procedure dep_00562618;
  function dep_00562434: Integer;
  procedure sub_00562260;
end;
TW00562260_1 = class(TObject)
  procedure dep_0055DEC4;
end;
TW00562260_2 = class(TObject)

end;
TW00562260_3 = class(TObject)
  function dep_0089DF30(P0: Integer): TW00562260_2;
  procedure dep_0089DE54(P0: Integer);
end;
implementation
procedure TV00562260.dep_00562618;
begin end;
function TV00562260.dep_00562434: Integer;
begin Result := 0; end;
procedure TW00562260_1.dep_0055DEC4;
begin end;
function TW00562260_3.dep_0089DF30(P0: Integer): TW00562260_2;
begin Result := nil; end;
procedure TW00562260_3.dep_0089DE54(P0: Integer);
begin end;
procedure TV00562260.sub_00562260;
var L0: Integer; I1: Integer;
begin
  dep_00562618;
  if F1C <> nil then begin
F1C.dep_0055DEC4;
end;
  L0 := dep_00562434;
  for I1 := (L0 - 1) downto 0 do begin
FC.dep_0089DF30(I1).Destroy;
FC.dep_0089DE54(I1);
end;
  F18 := 0;
end;
end.
