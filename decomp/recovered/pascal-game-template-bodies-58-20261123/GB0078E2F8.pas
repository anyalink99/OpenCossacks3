unit GB0078E2F8;
interface
type
TV0078E2F8 = class;
TV0078E2F8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..55] of Byte;
  F44: Byte;
  function dep_0078E3DC: Integer;
  function dep_0078E3D0: Integer;
  function sub_0078E2F8: Byte;
end;
implementation
function TV0078E2F8.dep_0078E3DC: Integer;
begin Result := 0; end;
function TV0078E2F8.dep_0078E3D0: Integer;
begin Result := 0; end;
function TV0078E2F8.sub_0078E2F8: Byte;
begin
  if (dep_0078E3DC <> 0) and (dep_0078E3D0 <> 0) and (F8 <> 0) then begin
Result := F44;
Exit;
end;
  Result := 0;
end;
end.
