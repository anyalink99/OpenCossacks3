unit GB005D61B0;
interface
type
TW005D61B0_0 = class;
TV005D61B0 = class;
TW005D61B0_2 = class;
TW005D61B0_0 = class(TObject)

end;
TV005D61B0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: TW005D61B0_2;
  F10: Integer;
  function dep_005D618C(P0: Integer): Integer;
  procedure sub_005D61B0(A: Integer);
end;
TW005D61B0_2 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: Byte;
end;
procedure dep_005D56E8(P0: TObject; P1: Integer);
procedure dep_005D3FB8(P0: TObject; P1: TObject; P2: Byte);
implementation
function TV005D61B0.dep_005D618C(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_005D56E8(P0: TObject; P1: Integer);
begin end;
procedure dep_005D3FB8(P0: TObject; P1: TObject; P2: Byte);
begin end;
procedure TV005D61B0.sub_005D61B0(A: Integer);
var L0: TW005D61B0_0;
begin
  L0 := TW005D61B0_0(dep_005D618C(A));
  if L0 <> nil then begin
if F10 <> 0 then begin
dep_005D56E8(L0, F10);
end;
if FC <> nil then begin
dep_005D3FB8(L0, FC, 1);
end;
F8 := A;
end else begin
FC.F40 := 0;
F8 := -1;
end;
end;
end.
