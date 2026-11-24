unit GB00884C08;
interface
type
TV00884C08 = class;
TW00884C08_1 = class;
TW00884C08_2 = class;
TV00884C08 = class(TObject)
  procedure dep_004CC950(P0: TObject);
  function dep_00884BC0: TW00884C08_2;
  procedure sub_00884C08(A: TW00884C08_1);
end;
TW00884C08_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042DA78(P0: Integer);
end;
TW00884C08_2 = class(TObject)
  Pad0: array[0..235] of Byte;
  FF0: Integer;
end;
implementation
procedure TV00884C08.dep_004CC950(P0: TObject);
begin end;
function TV00884C08.dep_00884BC0: TW00884C08_2;
begin Result := nil; end;
procedure TW00884C08_1.dep_0042C238(P0: Integer);
begin end;
procedure TW00884C08_1.dep_0042DA78(P0: Integer);
begin end;
procedure TV00884C08.sub_00884C08(A: TW00884C08_1);
begin
  dep_004CC950(A);
  A.dep_0042C238(0);
  if Pointer(dep_00884BC0) <> nil then begin
A.dep_0042DA78(dep_00884BC0.FF0);
Exit;
end;
  A.dep_0042DA78(0);
end;
end.
