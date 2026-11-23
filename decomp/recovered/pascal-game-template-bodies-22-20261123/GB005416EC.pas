unit GB005416EC;
interface
type
TW005416EC_0 = class;
TW005416EC_1 = class;
TV005416EC = class;
TW005416EC_0 = class(TObject)
  procedure dep_0089DD90(P0: Integer);
end;
TW005416EC_1 = class(TObject)
  F4: TW005416EC_0;
end;
TV005416EC = class(TObject)
  function dep_005416B4(P0: Integer): TW005416EC_1;
  procedure sub_005416EC(A: Integer; B: Integer);
end;
implementation
procedure TW005416EC_0.dep_0089DD90(P0: Integer);
begin end;
function TV005416EC.dep_005416B4(P0: Integer): TW005416EC_1;
begin Result := nil; end;
procedure TV005416EC.sub_005416EC(A: Integer; B: Integer);
begin
  dep_005416B4(A).F4.dep_0089DD90(B);
end;
end.
