unit GB00515968I0;
interface
type
TW00515968_0 = class;
TV00515968 = class;
TW00515968_2 = class;
TW00515968_3 = class;
TW00515968_4 = class;
TW00515968_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0051706C(P0: Integer): TW00515968_2;
end;
TV00515968 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW00515968_0;
  procedure dep_00516054(P0: TObject; P1: Integer; P2: Integer);
  procedure sub_00515968(A: Byte);
end;
TW00515968_2 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00515968_4;
end;
TW00515968_3 = class(TObject)
  Pad0: array[0..65] of Byte;
  F46: Byte;
end;
TW00515968_4 = class(TObject)
  function dep_005151E8: TW00515968_3;
end;
implementation
function TW00515968_0.dep_0051706C(P0: Integer): TW00515968_2;
begin Result := nil; end;
procedure TV00515968.dep_00516054(P0: TObject; P1: Integer; P2: Integer);
begin end;
function TW00515968_4.dep_005151E8: TW00515968_3;
begin Result := nil; end;
procedure TV00515968.sub_00515968(A: Byte);
var I1: Integer; L2: TW00515968_2;
begin
  for I1 := ((F24.FC) - 1) downto 0 do begin
L2 := F24.dep_0051706C(I1);
if (Pointer(L2.F18.dep_005151E8) <> nil) and (A = L2.F18.dep_005151E8.F46) then begin
dep_00516054(L2, 0, 0);
end;
end;
end;
end.
