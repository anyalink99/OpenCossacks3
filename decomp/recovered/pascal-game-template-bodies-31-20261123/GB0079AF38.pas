unit GB0079AF38;
interface
type
TV0079AF38 = class;
TW0079AF38_1 = class;
TW0079AF38_2 = class;
TV0079AF38 = class(TObject)
  F4: TW0079AF38_2;
  function dep_0079AF6C: Integer;
  function sub_0079AF38(A: Integer): Integer;
end;
TW0079AF38_1 = class(TObject)
  F4: Integer;
end;
TW0079AF38_2 = class(TObject)
  function dep_0079AC88(P0: Integer): TW0079AF38_1;
end;
implementation
function TV0079AF38.dep_0079AF6C: Integer;
begin Result := 0; end;
function TW0079AF38_2.dep_0079AC88(P0: Integer): TW0079AF38_1;
begin Result := nil; end;
function TV0079AF38.sub_0079AF38(A: Integer): Integer;
begin
  if dep_0079AF6C > 0 then begin
if A < dep_0079AF6C then begin
Result := F4.dep_0079AC88(A).F4;
Exit;
end;
end;
  Result := 0;
end;
end.
