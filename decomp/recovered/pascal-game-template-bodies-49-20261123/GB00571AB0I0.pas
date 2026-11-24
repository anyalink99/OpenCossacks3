unit GB00571AB0I0;
interface
type
TV00571AB0 = class;
TW00571AB0_1 = class;
TV00571AB0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00571AB0_1;
  function sub_00571AB0(A: Integer): Boolean;
end;
TW00571AB0_1 = class(TObject)
  Pad0: array[0..803] of Byte;
  F328: Byte;
end;
function dep_005723AC(P0: TObject; P1: Integer): Boolean;
implementation
function dep_005723AC(P0: TObject; P1: Integer): Boolean;
begin Result := False; end;
function TV00571AB0.sub_00571AB0(A: Integer): Boolean;
begin
  if ((FC) = nil) or ((FC).F328 = 0) or (not dep_005723AC((FC), A)) then begin
Result := False;
end else begin
Result := True;
end;
end;
end.
