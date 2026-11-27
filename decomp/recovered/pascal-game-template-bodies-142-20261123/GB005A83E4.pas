unit GB005A83E4;
interface
type
TRc = record L, T, R, B: Integer; end;
TP = class(TObject)
  Pad0: array[0..$A8-5] of Byte; FA8, FAC: Integer; Pad1: array[0..7] of Byte; FB8, FBC: Integer; Pad2: array[0..5] of Byte; FC6: Boolean;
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
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual; procedure
  V37; virtual;
  procedure V38(P: Integer; B: Boolean; C: Byte); virtual;
end;
TXGuiScroll = class(TP)
  Pad3: array[0..$268-$C8-1] of Byte; F268, F26C, F270: TP; F274: Single; Pad4: array[0..$290-$278-1] of Byte; F290: Boolean;
  procedure V38(P: Integer; B: Boolean; C: Byte); override;
end;
implementation
procedure TP.V00; begin end; procedure TP.V01; begin end; procedure TP.V02; begin end; procedure TP.V03; begin end; procedure TP.V04; begin end; procedure TP.V05; begin end; procedure TP.V06; begin end; procedure TP.V07; begin end; procedure TP.V08; begin end; procedure TP.V09; begin end; procedure TP.V10; begin end; procedure TP.V11; begin end; procedure TP.V12; begin end; procedure TP.V13; begin end; procedure TP.V14; begin end; procedure TP.V15; begin end; procedure TP.V16; begin end; procedure TP.V17; begin end; procedure TP.V18; begin end; procedure TP.V19; begin end; procedure TP.V20; begin end; procedure TP.V21; begin end; procedure TP.V22; begin end; procedure TP.V23; begin end; procedure TP.V24; begin end; procedure TP.V25; begin end; procedure TP.V26; begin end; procedure TP.V27; begin end; procedure TP.V28; begin end; procedure TP.V29; begin end; procedure TP.V30; begin end;
  procedure TP.V31; begin end; procedure TP.V32; begin end; procedure TP.V33; begin end; procedure TP.V34; begin end; procedure TP.V35; begin end; procedure TP.V36; begin end; procedure TP.V37; begin end;
procedure TP.V38(P: Integer; B: Boolean; C: Byte); begin end;
procedure TXGuiScroll.V38(P: Integer; B: Boolean; C: Byte);
var L: Integer;
begin
  inherited V38(P * 1, B, C);
  P := P; P := P;
  if FC6 then Exit;
  if F290 then begin
    L := FA8;
    if L > 0 then begin
      F268.FB8 := Round((L - F26C.FA8 - F270.FA8 - F268.FA8 + F26C.FB8 - F270.FB8) * F274 / L) + (F270.FB8 + F270.FA8);
      F270.FC6 := False; F26C.FC6 := False; F268.FC6 := False;
      F270.V38(P * 1, True, C); F26C.V38(P * 1, True, C); F268.V38(P * 1, True, C);
      F270.FC6 := True; F26C.FC6 := True; F268.FC6 := True;
    end;
  end else begin
    L := FAC;
    if L > 0 then begin
      F268.FBC := Round((L - F26C.FAC - F270.FAC - F268.FAC + F26C.FBC - F270.FBC) * F274 / L) + (F270.FBC + F270.FAC);
      F270.FC6 := False; F26C.FC6 := False; F268.FC6 := False;
      F270.V38(P * 1, True, C); F26C.V38(P * 1, True, C); F268.V38(P * 1, True, C);
      F270.FC6 := True; F26C.FC6 := True; F268.FC6 := True;
    end;
  end;
end;
end.