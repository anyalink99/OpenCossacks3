unit GB004C39A8;
interface
type
TL = class(TObject)
  function dep_0089CEE4(P: Pointer): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TL;
  function sub_004C39A8(P: Pointer): Boolean;
end;
function dep_004A1708(P: Pointer): Boolean;
implementation
function TL.dep_0089CEE4(P: Pointer): Integer; begin Result := 0; end;
function dep_004A1708(P: Pointer): Boolean; begin Result := False; end;
function TX.sub_004C39A8(P: Pointer): Boolean;
begin
  Result := dep_004A1708(P);
  if not Result then Result := F38.dep_0089CEE4(P) <> 0;
end;
end.
