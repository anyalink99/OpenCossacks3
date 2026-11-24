unit GB00614A58;
interface
type
TW00614A58_0 = class;
TV00614A58 = class;
TW00614A58_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00614A58 = class(TObject)
  procedure dep_00614EA0(P0: Integer);
  procedure dep_00614EAC(P0: Integer);
  procedure dep_00614EB8(P0: Integer);
  procedure dep_00614EC4;
  procedure sub_00614A58(A: TW00614A58_0; B: Integer);
end;
implementation
function TW00614A58_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00614A58.dep_00614EA0(P0: Integer);
begin end;
procedure TV00614A58.dep_00614EAC(P0: Integer);
begin end;
procedure TV00614A58.dep_00614EB8(P0: Integer);
begin end;
procedure TV00614A58.dep_00614EC4;
begin end;
procedure TV00614A58.sub_00614A58(A: TW00614A58_0; B: Integer);
begin
  if A.dep_0040BE30('Add') then begin
dep_00614EA0(B);
end else begin
if A.dep_0040BE30('Delete') then begin
dep_00614EAC(B);
end else begin
if A.dep_0040BE30('Remove') then begin
dep_00614EB8(B);
end else begin
if not A.dep_0040BE30('Clear') then Exit;
dep_00614EC4;
end;
end;
end;
end;
end.
