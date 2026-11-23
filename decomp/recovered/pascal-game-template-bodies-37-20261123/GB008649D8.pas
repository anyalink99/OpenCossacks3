unit GB008649D8;
interface
type
TV008649D8 = class;
TV008649D8 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Byte;
  procedure sub_008649D8;
end;
function dep_0070599C: Boolean;
function dep_00705944: Integer;
procedure dep_0070EA28(P0: Integer; P1: TObject);
implementation
function dep_0070599C: Boolean;
begin Result := False; end;
function dep_00705944: Integer;
begin Result := 0; end;
procedure dep_0070EA28(P0: Integer; P1: TObject);
begin end;
procedure TV008649D8.sub_008649D8;
begin
  F18 := 1;
  if not dep_0070599C then Exit;
  dep_0070EA28(dep_00705944, Self);
end;
end.
