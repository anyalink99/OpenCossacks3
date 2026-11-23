unit GB0062B660;
interface
type
TV0062B660 = class;
TW0062B660_1 = class;
TW0062B660_2 = class;
TW0062B660_3 = class;
TV0062B660 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0062B660_3;
  function dep_0062B77C: Integer;
  function dep_0062B754(P0: Integer): TW0062B660_1;
  procedure sub_0062B660(A: Integer);
end;
TW0062B660_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0062B660_2;
end;
TW0062B660_2 = class(TObject)

end;
TW0062B660_3 = class(TObject)
  procedure dep_0089E128(P0: Integer);
end;
implementation
function TV0062B660.dep_0062B77C: Integer;
begin Result := 0; end;
function TV0062B660.dep_0062B754(P0: Integer): TW0062B660_1;
begin Result := nil; end;
procedure TW0062B660_3.dep_0089E128(P0: Integer);
begin end;
procedure TV0062B660.sub_0062B660(A: Integer);
begin
  if A < 0 then Exit;
  if A >= dep_0062B77C then Exit;
  if (dep_0062B754(A).F8 <> nil) and (dep_0062B754(A).F8 <> nil) then begin
dep_0062B754(A).F8.Free;
end;
  FC.dep_0089E128(A);
end;
end.
