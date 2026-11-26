unit GB0050794C;
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3: TObject; virtual;
end;
TW = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9(S: TS); virtual;
end;
TP = class(TObject)
  procedure dep_005063C8(S: TS);
end;
TX = class(TP)
  Pad0: array[0..$24-5] of Byte;
  F24: TW;
  F28: TW;
  procedure dep_0089D870(O: TObject);
  procedure sub_0050794C(S: TS);
end;
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
function TS.V3: TObject; begin Result := nil; end;
procedure TW.V0; begin end;
procedure TW.V1; begin end;
procedure TW.V2; begin end;
procedure TW.V3; begin end;
procedure TW.V4; begin end;
procedure TW.V5; begin end;
procedure TW.V6; begin end;
procedure TW.V7; begin end;
procedure TW.V8; begin end;
procedure TW.V9(S: TS); begin end;
procedure TP.dep_005063C8(S: TS); begin end;
procedure TX.dep_0089D870(O: TObject); begin end;
procedure TX.sub_0050794C(S: TS);
var L: TObject;
begin
  dep_005063C8(S);
  L := S.V3;
  if L = nil then begin
    F24.V9(S);
    F28.V9(S);
  end else dep_0089D870(L);
end;
end.