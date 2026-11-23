unit GB0082AA94;
interface
type
TV0082AA94 = class;
TV0082AA94 = class(TObject)
  function dep_004A9E20(P0: Integer): Integer;
  procedure dep_004A9C10(P0: Integer);
  procedure sub_0082AA94(A: Integer);
end;
implementation
function TV0082AA94.dep_004A9E20(P0: Integer): Integer;
begin Result := 0; end;
procedure TV0082AA94.dep_004A9C10(P0: Integer);
begin end;
procedure TV0082AA94.sub_0082AA94(A: Integer);
begin
  if dep_004A9E20(A) >= 0 then Exit;
  dep_004A9C10(A);
end;
end.
