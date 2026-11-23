unit GB0079AF04;
interface
type
TV0079AF04 = class;
TW0079AF04_1 = class;
TV0079AF04 = class(TObject)
  F4: TW0079AF04_1;
  F8: Byte;
  function dep_0079AF6C: Integer;
  procedure sub_0079AF04(A: Integer; B: Integer);
end;
TW0079AF04_1 = class(TObject)
  procedure dep_0089DEC0(P0: Integer; P1: Integer);
end;
implementation
function TV0079AF04.dep_0079AF6C: Integer;
begin Result := 0; end;
procedure TW0079AF04_1.dep_0089DEC0(P0: Integer; P1: Integer);
begin end;
procedure TV0079AF04.sub_0079AF04(A: Integer; B: Integer);
begin
  if A >= dep_0079AF6C then Exit;
  if B >= dep_0079AF6C then Exit;
  F4.dep_0089DEC0(A, B);
  F8 := 0;
end;
end.
