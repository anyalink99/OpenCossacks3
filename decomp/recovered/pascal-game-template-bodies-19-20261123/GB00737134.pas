unit GB00737134;
interface
type
TW00737134_0 = class;
TV00737134 = class;
TW00737134_0 = class(TObject)
  function dep_005B3E30: Integer;
end;
TV00737134 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Byte;
  procedure dep_005BADFC(P0: TObject);
  procedure dep_005BA5E4(P0: TObject; P1: Integer; P2: Integer);
  procedure sub_00737134(A: TW00737134_0);
end;
implementation
function TW00737134_0.dep_005B3E30: Integer;
begin Result := 0; end;
procedure TV00737134.dep_005BADFC(P0: TObject);
begin end;
procedure TV00737134.dep_005BA5E4(P0: TObject; P1: Integer; P2: Integer);
begin end;
procedure TV00737134.sub_00737134(A: TW00737134_0);
begin
  if A.dep_005B3E30 <= 0 then Exit;
  if F1C = 1 then begin
dep_005BADFC(A);
end else begin
dep_005BA5E4(A, 0, 0);
end;
end;
end.
