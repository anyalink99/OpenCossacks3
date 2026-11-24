unit GB004C224C;
interface
type
TV004C224C = class;
TW004C224C_1 = class;
TP004C224C = class(TObject) destructor Destroy; override; end;
TV004C224C = class(TP004C224C)
  F4: TW004C224C_1;
  destructor Destroy; override;
end;
TW004C224C_1 = class(TObject)
  procedure dep_00402EAC;
end;
implementation
procedure TW004C224C_1.dep_00402EAC;
begin end;
destructor TP004C224C.Destroy;
begin end;
destructor TV004C224C.Destroy;
begin
  if F4 <> nil then begin
F4.dep_00402EAC;
F4 := nil;
end;
  inherited Destroy;
end;
end.
