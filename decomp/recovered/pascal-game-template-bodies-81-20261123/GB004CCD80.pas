unit GB004CCD80;
interface
type
TA24 = class(TObject)
  function dep_0089DD90(P: TObject): Integer;
end;
TA = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TA24;
end;
TI = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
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
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  class function V31: Boolean; virtual;
  class function V32: Boolean; virtual;
  procedure V33; virtual; procedure V34; virtual; procedure V35; virtual;
  procedure V36(A: TA; B: Integer); virtual;
end;
TX = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_004C49A8(I: Integer): TI;
  procedure sub_004CCD80(A: TA; B: Integer);
end;
implementation
function TA24.dep_0089DD90(P: TObject): Integer; begin Result := 0; end;
procedure TI.V00; begin end;
procedure TI.V01; begin end;
procedure TI.V02; begin end;
procedure TI.V03; begin end;
procedure TI.V04; begin end;
procedure TI.V05; begin end;
procedure TI.V06; begin end;
procedure TI.V07; begin end;
procedure TI.V08; begin end;
procedure TI.V09; begin end;
procedure TI.V10; begin end;
procedure TI.V11; begin end;
procedure TI.V12; begin end;
procedure TI.V13; begin end;
procedure TI.V14; begin end;
procedure TI.V15; begin end;
procedure TI.V16; begin end;
procedure TI.V17; begin end;
procedure TI.V18; begin end;
procedure TI.V19; begin end;
procedure TI.V20; begin end;
procedure TI.V21; begin end;
procedure TI.V22; begin end;
procedure TI.V23; begin end;
procedure TI.V24; begin end;
procedure TI.V25; begin end;
procedure TI.V26; begin end;
procedure TI.V27; begin end;
procedure TI.V28; begin end;
procedure TI.V29; begin end;
procedure TI.V30; begin end;
class function TI.V31: Boolean; begin Result := False; end;
class function TI.V32: Boolean; begin Result := False; end;
procedure TI.V33; begin end; procedure TI.V34; begin end; procedure TI.V35; begin end;
procedure TI.V36(A: TA; B: Integer); begin end;
function TX.dep_004C49A8(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_004CCD80(A: TA; B: Integer);
var I: Integer; O: TI;
begin
  for I := 0 to FC - 1 do begin
    O := dep_004C49A8(I);
    if O.V31 then
      O.V36(A, B)
    else if O.V32 and (A <> nil) then
      A.F24.dep_0089DD90(dep_004C49A8(I));
  end;
end;
end.
