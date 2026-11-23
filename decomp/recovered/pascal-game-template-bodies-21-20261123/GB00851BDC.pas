unit GB00851BDC;
interface
type
TV00851BDC = class;
TW00851BDC_1 = class;
TV00851BDC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: TW00851BDC_1;
  function dep_00852284: Integer;
  procedure sub_00851BDC(A: Integer);
end;
TW00851BDC_1 = class(TObject)
  Pad0: array[0..299] of Byte;
  F130: Byte;
  procedure dep_00856080;
end;
procedure dep_00852F5C(P0: Integer; P1: TObject);
implementation
function TV00851BDC.dep_00852284: Integer;
begin Result := 0; end;
procedure TW00851BDC_1.dep_00856080;
begin end;
procedure dep_00852F5C(P0: Integer; P1: TObject);
begin end;
procedure TV00851BDC.sub_00851BDC(A: Integer);
var T0: Integer;
begin
  FC := A;
  T0 := FC;
  if Pointer(T0) <> nil then begin
dep_00852F5C(T0, F10);
end else begin
F10.dep_00856080;
end;
  F10.F130 := dep_00852284;
end;
end.
