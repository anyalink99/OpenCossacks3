unit GB005F6D24;
interface
type
TI = class(TObject)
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
  procedure V14(B: Boolean); virtual;
end;
TX = class(TObject)
  Pad0: array[0..$284-5] of Byte;
  F284: Boolean;
  procedure dep_0057E218;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TI;
  procedure M;
end;
implementation
procedure TI.V0; begin end;
procedure TI.V1; begin end;
procedure TI.V2; begin end;
procedure TI.V3; begin end;
procedure TI.V4; begin end;
procedure TI.V5; begin end;
procedure TI.V6; begin end;
procedure TI.V7; begin end;
procedure TI.V8; begin end;
procedure TI.V9; begin end;
procedure TI.V10; begin end;
procedure TI.V11; begin end;
procedure TI.V12; begin end;
procedure TI.V13; begin end;
procedure TI.V14(B: Boolean); begin end;
procedure TX.dep_0057E218; begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TI; begin Result := nil; end;
procedure TX.M;
var I: Integer;
begin
  dep_0057E218;
  for I := 0 to dep_004C9D90 - 1 do
    dep_004C9D70(I).V14(not F284);
end;
end.
