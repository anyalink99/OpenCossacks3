unit GB00513498;
interface
type
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Integer;
  F28: Integer;
  F2C: PChar;
  function sub_00513498: PChar;
end;
function dep_00406B74(P: Pointer): Integer;
implementation
function dep_00406B74(P: Pointer): Integer; begin Result := 0; end;
function TX.sub_00513498: PChar;
begin
  if dep_00406B74(F2C) > 0 then Result := @F2C[F24] else Result := nil;
end;
end.
