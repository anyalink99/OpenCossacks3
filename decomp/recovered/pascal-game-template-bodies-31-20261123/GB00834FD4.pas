unit GB00834FD4;
interface
type
TW00834FD4_0 = class;
TV00834FD4 = class;
TW00834FD4_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
TV00834FD4 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00834E0C(P0: Integer): Integer;
  procedure sub_00834FD4(A: TW00834FD4_0);
end;
procedure dep_00834CE8(P0: Integer; P1: TObject);
implementation
procedure TW00834FD4_0.V0;
begin end;
procedure TW00834FD4_0.V1;
begin end;
procedure TW00834FD4_0.V2;
begin end;
procedure TW00834FD4_0.V3;
begin end;
procedure TW00834FD4_0.V4(var P0; P1: Integer);
begin end;
function TV00834FD4.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00834FD4.dep_00834E0C(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00834CE8(P0: Integer; P1: TObject);
begin end;
procedure TV00834FD4.sub_00834FD4(A: TW00834FD4_0);
var S4: Integer; L0: Integer; I1: Integer;
begin
  if A = nil then Exit;
  S4 := dep_00425DDC;
  A.V4(S4, 4);
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
dep_00834CE8(dep_00834E0C(I1), A);
end;
end;
end.
