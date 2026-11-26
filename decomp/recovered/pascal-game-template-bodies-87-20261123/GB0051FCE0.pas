unit GB0051FCE0;
interface
type
TY = class(TObject)
  procedure V0(A, B, C: Integer); virtual;
end;
TX = class(TObject)
  F4: Integer;
  F8: TY;
  procedure M(A, B, C: Integer);
end;
implementation
procedure TY.V0(A, B, C: Integer); begin end;
procedure TX.M(A, B, C: Integer);
begin
  if F8 <> nil then F8.V0(A, B, C);
end;
end.
