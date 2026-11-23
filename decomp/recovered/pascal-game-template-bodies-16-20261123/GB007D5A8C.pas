unit GB007D5A8C;
interface
type
TV007D5A8C = class;
TW007D5A8C_1 = class;
TV007D5A8C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW007D5A8C_1;
  function dep_007D1E20: Integer;
  procedure sub_007D5A8C(A: Integer);
end;
TW007D5A8C_1 = class(TObject)
  function dep_0089DF30(P0: Integer): Integer;
  procedure dep_0089DE54(P0: Integer);
end;
procedure dep_007D08D0(P0: Integer);
implementation
function TV007D5A8C.dep_007D1E20: Integer;
begin Result := 0; end;
function TW007D5A8C_1.dep_0089DF30(P0: Integer): Integer;
begin Result := 0; end;
procedure TW007D5A8C_1.dep_0089DE54(P0: Integer);
begin end;
procedure dep_007D08D0(P0: Integer);
begin end;
procedure TV007D5A8C.sub_007D5A8C(A: Integer);
begin
  if A < 0 then Exit;
  if A >= dep_007D1E20 then Exit;
  dep_007D08D0(FC.dep_0089DF30(A));
  FC.dep_0089DE54(A);
end;
end.
