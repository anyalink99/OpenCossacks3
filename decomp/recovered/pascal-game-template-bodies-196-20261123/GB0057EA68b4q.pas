unit GB0057EA68b4q;
//SYM TXButton.MouseUp
//BINDS {"GB0057EA68.TP0057EA68.MouseUp": 8822808}
interface
type
TEvt = procedure(Sender: TObject) of object;
TP0057EA68 = class(TObject)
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
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure V42; virtual;
  procedure V43; virtual;
  procedure V44; virtual;
  procedure V45; virtual;
  procedure V46; virtual;
  procedure V47; virtual;
  procedure V48; virtual;
  procedure V49; virtual;
  procedure V50; virtual;
  procedure V51; virtual;
  procedure V52; virtual;
  procedure V53; virtual;
  procedure V54; virtual;
  procedure V55; virtual;
  procedure V56; virtual;
  procedure V57; virtual;
  procedure V58; virtual;
  procedure MouseUp(Button, Shift: Byte; X, Y: Integer); virtual;
  function dep_0086A5B4(X, Y: Integer): Boolean;
  procedure dep_00867DA4(K: Byte);
end;
TQ = class(TP0057EA68)
  procedure MouseUp(Button, Shift: Byte; X, Y: Integer); override;
end;
TXButton = class(TP0057EA68)
  Pad: array[4..$26F] of Byte; F270: Integer; Pad2: array[$274..$27B] of Byte; F27C: Integer;
  Pad3: array[$280..$283] of Byte; F284: Boolean; Pad4: array[$285..$28F] of Byte;
  F290: TEvt; F298: TEvt; F2A0: TQ; Pad5: Byte; F2A5: Byte; F2A6: Boolean;
  procedure MouseUp(Button, Shift: Byte; X, Y: Integer); override;
end;
implementation
procedure TP0057EA68.V0; begin end;
procedure TP0057EA68.V1; begin end;
procedure TP0057EA68.V2; begin end;
procedure TP0057EA68.V3; begin end;
procedure TP0057EA68.V4; begin end;
procedure TP0057EA68.V5; begin end;
procedure TP0057EA68.V6; begin end;
procedure TP0057EA68.V7; begin end;
procedure TP0057EA68.V8; begin end;
procedure TP0057EA68.V9; begin end;
procedure TP0057EA68.V10; begin end;
procedure TP0057EA68.V11; begin end;
procedure TP0057EA68.V12; begin end;
procedure TP0057EA68.V13; begin end;
procedure TP0057EA68.V14; begin end;
procedure TP0057EA68.V15; begin end;
procedure TP0057EA68.V16; begin end;
procedure TP0057EA68.V17; begin end;
procedure TP0057EA68.V18; begin end;
procedure TP0057EA68.V19; begin end;
procedure TP0057EA68.V20; begin end;
procedure TP0057EA68.V21; begin end;
procedure TP0057EA68.V22; begin end;
procedure TP0057EA68.V23; begin end;
procedure TP0057EA68.V24; begin end;
procedure TP0057EA68.V25; begin end;
procedure TP0057EA68.V26; begin end;
procedure TP0057EA68.V27; begin end;
procedure TP0057EA68.V28; begin end;
procedure TP0057EA68.V29; begin end;
procedure TP0057EA68.V30; begin end;
procedure TP0057EA68.V31; begin end;
procedure TP0057EA68.V32; begin end;
procedure TP0057EA68.V33; begin end;
procedure TP0057EA68.V34; begin end;
procedure TP0057EA68.V35; begin end;
procedure TP0057EA68.V36; begin end;
procedure TP0057EA68.V37; begin end;
procedure TP0057EA68.V38; begin end;
procedure TP0057EA68.V39; begin end;
procedure TP0057EA68.V40; begin end;
procedure TP0057EA68.V41; begin end;
procedure TP0057EA68.V42; begin end;
procedure TP0057EA68.V43; begin end;
procedure TP0057EA68.V44; begin end;
procedure TP0057EA68.V45; begin end;
procedure TP0057EA68.V46; begin end;
procedure TP0057EA68.V47; begin end;
procedure TP0057EA68.V48; begin end;
procedure TP0057EA68.V49; begin end;
procedure TP0057EA68.V50; begin end;
procedure TP0057EA68.V51; begin end;
procedure TP0057EA68.V52; begin end;
procedure TP0057EA68.V53; begin end;
procedure TP0057EA68.V54; begin end;
procedure TP0057EA68.V55; begin end;
procedure TP0057EA68.V56; begin end;
procedure TP0057EA68.V57; begin end;
procedure TP0057EA68.V58; begin end;
procedure TP0057EA68.MouseUp(Button, Shift: Byte; X, Y: Integer); begin end;
function TP0057EA68.dep_0086A5B4(X, Y: Integer): Boolean; begin Result := False; end;
procedure TP0057EA68.dep_00867DA4(K: Byte); begin end;
procedure TQ.MouseUp(Button, Shift: Byte; X, Y: Integer); begin end;
procedure TXButton.MouseUp(Button, Shift: Byte; X, Y: Integer);
var BA: Byte absolute Button; SA: Byte absolute Shift;
begin
  X := X; X := X; Y := Y;
  if Assigned(F2A0) then
    F2A0.MouseUp(Button, Shift, X, Y)
  else
  begin
    inherited MouseUp(Button, Shift, X, Y);
    if F284 then
    begin
      case F2A5 of
        0: F27C := F270;
        1: begin F27C := F270; F2A6 := not F2A6; end;
      end;
      if Assigned(F290) then F290(Self);
      if Assigned(F298) and F284 and dep_0086A5B4(X, Y) then F298(Self);
      dep_00867DA4(2);
      dep_00867DA4(3);
    end;
  end;
end;
end.
