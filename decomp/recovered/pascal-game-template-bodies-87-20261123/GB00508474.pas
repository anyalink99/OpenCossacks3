unit GB00508474;
interface
type
TP = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3: Pointer; virtual;
end;
TY = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9(P: TP); virtual;
end;
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TY;
  procedure dep_005063C8(P: TP);
  procedure dep_0089D870(R: Pointer);
  procedure sub_00508474(P: TP);
end;
implementation
procedure TP.V0; begin end;
procedure TP.V1; begin end;
procedure TP.V2; begin end;
function TP.V3: Pointer; begin Result := nil; end;
procedure TY.V0; begin end;
procedure TY.V1; begin end;
procedure TY.V2; begin end;
procedure TY.V3; begin end;
procedure TY.V4; begin end;
procedure TY.V5; begin end;
procedure TY.V6; begin end;
procedure TY.V7; begin end;
procedure TY.V8; begin end;
procedure TY.V9(P: TP); begin end;
procedure TX.dep_005063C8(P: TP); begin end;
procedure TX.dep_0089D870(R: Pointer); begin end;
procedure TX.sub_00508474(P: TP);
var R: Pointer;
begin
  dep_005063C8(P);
  R := P.V3;
  if R = nil then F24.V9(P) else dep_0089D870(R);
end;
end.
