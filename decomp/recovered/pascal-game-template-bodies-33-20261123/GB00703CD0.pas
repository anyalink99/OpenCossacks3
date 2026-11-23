unit GB00703CD0;
interface
type
TV00703CD0 = class;
TV00703CD0 = class(TObject)
  Pad0: array[0..639] of Byte;
  F284: Integer;
  procedure sub_00703CD0(A: Integer);
end;
function dep_00705944: Integer;
function dep_0070E9FC(P0: Integer; P1: Integer): Integer;
implementation
function dep_00705944: Integer;
begin Result := 0; end;
function dep_0070E9FC(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
procedure TV00703CD0.sub_00703CD0(A: Integer);
begin
  if A <> 0 then begin
F284 := dep_0070E9FC(dep_00705944, A);
Exit;
end;
  F284 := 0;
end;
end.
