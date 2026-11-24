unit GB00515A68I0;
interface
type
TW00515A68_0 = class;
TV00515A68 = class;
TW00515A68_2 = class;
TW00515A68_3 = class;
TW00515A68_4 = class;
TW00515A68_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0051706C(P0: Integer): TW00515A68_2;
end;
TV00515A68 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW00515A68_0;
  procedure dep_0051610C(P0: TObject; P1: Integer; P2: Integer);
  procedure sub_00515A68(A: Byte);
end;
TW00515A68_2 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00515A68_4;
end;
TW00515A68_3 = class(TObject)
  Pad0: array[0..65] of Byte;
  F46: Byte;
end;
TW00515A68_4 = class(TObject)
  function dep_005151E8: TW00515A68_3;
end;
implementation
function TW00515A68_0.dep_0051706C(P0: Integer): TW00515A68_2;
begin Result := nil; end;
procedure TV00515A68.dep_0051610C(P0: TObject; P1: Integer; P2: Integer);
begin end;
function TW00515A68_4.dep_005151E8: TW00515A68_3;
begin Result := nil; end;
procedure TV00515A68.sub_00515A68(A: Byte);
var I1: Integer; L2: TW00515A68_2;
begin
  for I1 := ((F24.FC) - 1) downto 0 do begin
L2 := F24.dep_0051706C(I1);
if (Pointer(L2.F18.dep_005151E8) <> nil) and (A = L2.F18.dep_005151E8.F46) then begin
dep_0051610C(L2, 0, 0);
end;
end;
end;
end.
