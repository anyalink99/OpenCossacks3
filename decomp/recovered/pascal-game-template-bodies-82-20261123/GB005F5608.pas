unit GB005F5608;
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure M(B: Boolean); virtual;
end;
TX = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: Integer;
  Pad1: array[0..$190-$B0-1] of Byte;
  F190: Integer;
  Pad2: array[0..$274-$194-1] of Byte;
  F274: Integer;
  F278: Integer;
  F27C: Integer;
  Pad3: array[0..$2A8-$280-1] of Byte;
  F2A8: TV;
  function dep_005F5AE4: Integer;
  procedure sub_005F5608(V: Integer);
end;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.M(B: Boolean); begin end;
function TX.dep_005F5AE4: Integer; begin Result := 0; end;
procedure TX.sub_005F5608(V: Integer);
begin
  F274 := V;
  if F274 < 1 then begin
    F274 := (FAC + F190) div F27C;
    if F274 < 1 then F274 := 1;
  end;
  F2A8.M(dep_005F5AE4 > F274);
end;
end.
