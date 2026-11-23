unit GB008283C0;
interface
type
TV008283C0 = class;
TV008283C0 = class(TObject)
  Pad0: array[0..399] of Byte;
  F194: Integer;
  procedure dep_004C9E8C(P0: Integer);
  procedure dep_00822398(P0: Integer);
  function dep_004C9D90: Integer;
  procedure sub_008283C0(A: Integer);
end;
implementation
procedure TV008283C0.dep_004C9E8C(P0: Integer);
begin end;
procedure TV008283C0.dep_00822398(P0: Integer);
begin end;
function TV008283C0.dep_004C9D90: Integer;
begin Result := 0; end;
procedure TV008283C0.sub_008283C0(A: Integer);
begin
  dep_004C9E8C(A);
  F194 := (F194 + 1);
  dep_00822398(A);
  if dep_004C9D90 <= F194 then Exit;
  F194 := dep_004C9D90;
end;
end.
