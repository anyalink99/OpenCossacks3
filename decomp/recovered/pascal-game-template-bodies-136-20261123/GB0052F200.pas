unit GB0052F200;
interface
type
TR = record A, B, C: Integer; end;
TX = class(TObject)
  F4: array of TR;
  F8: Integer;
  FC: Integer;
  procedure sub_0052F200(A, B: Integer);
end;
implementation
procedure TX.sub_0052F200(A, B: Integer);
begin
  if F8 >= High(F4) then SetLength(F4, F8 + 128);
  F4[F8].A := A;
  F4[F8].B := B;
  F4[F8].C := FC;
  Inc(F8);
end;
end.
