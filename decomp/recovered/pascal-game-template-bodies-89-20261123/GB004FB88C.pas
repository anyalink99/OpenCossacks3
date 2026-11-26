unit GB004FB88C;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Integer;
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
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24(A, B: TL; T: Single); virtual;
end;
TA = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TL;
  F10: TL;
end;
T60 = class(TObject)
  function dep_004FB73C(P: TObject): TA;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TL;
  F10: TL;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: T60;
  procedure dep_004FB848(P: TObject);
  procedure sub_004FB88C(P1, P2: TObject; T: Single);
end;
implementation
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
procedure TL.V5; begin end;
procedure TL.V6; begin end;
procedure TL.V7; begin end;
procedure TL.V8; begin end;
procedure TL.V9; begin end;
procedure TL.V10; begin end;
procedure TL.V11; begin end;
procedure TL.V12; begin end;
procedure TL.V13; begin end;
procedure TL.V14; begin end;
procedure TL.V15; begin end;
procedure TL.V16; begin end;
procedure TL.V17; begin end;
procedure TL.V18; begin end;
procedure TL.V19; begin end;
procedure TL.V20; begin end;
procedure TL.V21; begin end;
procedure TL.V22; begin end;
procedure TL.V23; begin end;
procedure TL.V24(A, B: TL; T: Single); begin end;
function T60.dep_004FB73C(P: TObject): TA; begin Result := nil; end;
procedure TX.dep_004FB848(P: TObject); begin end;
procedure TX.sub_004FB88C(P1, P2: TObject; T: Single);
var A, B: TA;
begin
  if T = 0 then
    dep_004FB848(P1)
  else if T = 1 then
    dep_004FB848(P2)
  else
  begin
    A := F60.dep_004FB73C(P1);
    B := F60.dep_004FB73C(P2);
    if A.FC.F8 > 0 then
      FC.V24(A.FC, B.FC, T);
    if A.F10.F8 > 0 then
    begin
      F10.V24(A.F10, B.F10, T);
      F10.V19;
    end;
  end;
end;
end.
