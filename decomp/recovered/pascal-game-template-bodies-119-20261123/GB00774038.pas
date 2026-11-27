unit GB00774038;
interface
{$G+}
uses GC00774038;
type
TS8 = set of 0..7;
TV14 = class(TObject)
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
  procedure V15; virtual;
  procedure V16(I: Integer); virtual;
end;
TC1C = class(TObject)
  procedure dep_004E9A90(const V: TVec4);
end;
T30 = class(TObject)
  Pad0: array[0..$11C-5] of Byte;
  F11C: TC1C;
  procedure dep_004D286C(B: Boolean);
  procedure dep_004D285C(B: Boolean);
end;
TC004C9270 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: T30;
  F34: TObject;
  F38: TObject;
  constructor dep_004D2C0C(AOwner: TObject);
end;
T24 = class(TObject)
  procedure dep_004EA3E0(O: TObject);
  procedure dep_004EA400(O: TObject);
end;
TM = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: T24;
  procedure dep_004EC220(B: Boolean);
  procedure dep_004EC124(B: Boolean);
  procedure dep_004EBF9C(const S: AnsiString);
  procedure dep_004EC104(B: Byte);
  procedure dep_004EC0F4(B: Boolean);
end;
TA0 = class(TObject)
  function dep_004EF158: TM;
  procedure dep_004EF140(S: TS8);
  procedure dep_004EF2A0(B: Byte);
end;
TC004E8A78 = class(TA0)
  constructor dep_004EED98(AOwner: TObject);
end;
TC008745AC = class(TObject)
  constructor dep_008772B4(AOwner: TObject);
end;
T44 = class(TObject)
  procedure dep_00890D34(I: Integer; S: Single);
end;
TC005A1B90 = class(TObject)
  constructor dep_005A1EDC;
end;
TC0089D1DC = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  F18: Boolean;
  constructor dep_0089DD0C;
  procedure dep_0089E0C8(I: Integer);
end;
TC004A8D5C = class(TV14)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  Pad1: array[0..$19-$14-1] of Byte;
  F19: Boolean;
  constructor dep_004AA4E4;
  procedure V16(I: Integer); override;
end;
TC004BF7C0 = class(TObject)
  constructor dep_004C151C;
end;
TC004229D8 = class(TObject)
end;
TP = class(TV14)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TS8;
  Pad1: array[0..$44-$3D-1] of Byte;
  F44: T44;
  Pad2: array[0..$A0-$48-1] of Byte;
  FA0: TA0;
  Pad3: array[0..$180-$A4-1] of Byte;
  F180: Integer;
  F184: TC004C9270;
  Pad4: array[0..$190-$188-1] of Byte;
  F190: Boolean;
  Pad5: array[0..$1FC-$191-1] of Byte;
  F1FC: Boolean;
  Pad6: array[0..$200-$1FD-1] of Byte;
  F200: TC008745AC;
  Pad7: array[0..$20C-$204-1] of Byte;
  F20C: Boolean;
  F20D: Boolean;
  Pad8: array[0..$210-$20E-1] of Byte;
  F210: Single;
  F214: Single;
  F218: Single;
  F21C: TC005A1B90;
  F220: TC0089D1DC;
  F224: TC004A8D5C;
  F228: TC004BF7C0;
  F22C: Boolean;
  Pad9: array[0..$230-$22D-1] of Byte;
  F230: TC004E8A78;
  F234: Boolean;
  Pad10: array[0..$238-$235-1] of Byte;
  F238: TC0089D1DC;
  F23C: TObject;
  F240: TObject;
  procedure V14(B: Boolean); override;
  procedure dep_00876B7C(S: Single);
  procedure dep_00876B9C(S: Single);
  procedure dep_00774020(I: Integer);
  procedure dep_0077402C(I: Integer);
  procedure dep_00771BE0;
  constructor Create(AOwner: TObject);
end;
implementation
procedure TV14.V0; begin end; procedure TV14.V1; begin end; procedure TV14.V2; begin end; procedure TV14.V3; begin end;
procedure TV14.V4; begin end; procedure TV14.V5; begin end; procedure TV14.V6; begin end; procedure TV14.V7; begin end;
procedure TV14.V8; begin end; procedure TV14.V9; begin end; procedure TV14.V10; begin end; procedure TV14.V11; begin end;
procedure TV14.V12; begin end; procedure TV14.V13; begin end;
procedure TV14.V14(B: Boolean); begin end;
procedure TV14.V15; begin end;
procedure TV14.V16(I: Integer); begin end;
procedure TC1C.dep_004E9A90(const V: TVec4); begin end;
procedure T30.dep_004D286C(B: Boolean); begin end;
procedure T30.dep_004D285C(B: Boolean); begin end;
constructor TC004C9270.dep_004D2C0C(AOwner: TObject); begin end;
procedure T24.dep_004EA3E0(O: TObject); begin end;
procedure T24.dep_004EA400(O: TObject); begin end;
procedure TM.dep_004EC220(B: Boolean); begin end;
procedure TM.dep_004EC124(B: Boolean); begin end;
procedure TM.dep_004EBF9C(const S: AnsiString); begin end;
procedure TM.dep_004EC104(B: Byte); begin end;
procedure TM.dep_004EC0F4(B: Boolean); begin end;
function TA0.dep_004EF158: TM; begin Result := nil; end;
procedure TA0.dep_004EF140(S: TS8); begin end;
procedure TA0.dep_004EF2A0(B: Byte); begin end;
constructor TC004E8A78.dep_004EED98(AOwner: TObject); begin end;
constructor TC008745AC.dep_008772B4(AOwner: TObject); begin end;
procedure T44.dep_00890D34(I: Integer; S: Single); begin end;
constructor TC005A1B90.dep_005A1EDC; begin end;
constructor TC0089D1DC.dep_0089DD0C; begin end;
procedure TC0089D1DC.dep_0089E0C8(I: Integer); begin end;
constructor TC004A8D5C.dep_004AA4E4; begin end;
constructor TC004BF7C0.dep_004C151C; begin end;
constructor TP.Create(AOwner: TObject); begin end;
procedure TX.dep_00876B7C(S: Single); begin end;
procedure TX.dep_00876B9C(S: Single); begin end;
procedure TX.dep_00774020(I: Integer); begin end;
procedure TX.dep_0077402C(I: Integer); begin end;
procedure TX.dep_00771BE0; begin end;
procedure TC004A8D5C.V16(I: Integer); begin end;
procedure TX.V14(B: Boolean); begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F180 := 0;
  F3C := F3C + [0, 3];
  dep_00876B7C(256);
  dep_00876B9C(256);
  F184 := TC004C9270.dep_004D2C0C(Self);
  F184.F30.F11C.dep_004E9A90(dep_008F590C);
  F184.F30.dep_004D286C(False);
  F184.F30.dep_004D285C(True);
  FA0.dep_004EF158.dep_004EC220(True);
  FA0.dep_004EF158.dep_004EC124(False);
  FA0.dep_004EF158.dep_004EBF9C('TOSWBlankImage');
  FA0.dep_004EF158.F24.dep_004EA3E0(F184.F34);
  FA0.dep_004EF158.F24.dep_004EA400(F184.F38);
  FA0.dep_004EF140([0, 1]);
  FA0.dep_004EF2A0(2);
  FA0.dep_004EF158.dep_004EC104(1);
  FA0.dep_004EF158.dep_004EC0F4(True);
  dep_00774020(256);
  dep_0077402C(256);
  F234 := False;
  F230 := TC004E8A78.dep_004EED98(Self);
  F230.dep_004EF140([0, 1]);
  F230.dep_004EF2A0(2);
  F230.dep_004EF158.dep_004EC104(1);
  F230.dep_004EF158.dep_004EC0F4(True);
  F230.dep_004EF158.dep_004EC124(False);
  V14(False);
  F190 := False;
  F1FC := True;
  F200 := TC008745AC.dep_008772B4(Self);
  F20C := True;
  F20D := False;
  F44.dep_00890D34(0, 0);
  F44.dep_00890D34(1, 0);
  F210 := 1.0;
  F214 := 0.5;
  F218 := 0.5;
  F21C := TC005A1B90.dep_005A1EDC;
  F220 := TC0089D1DC.dep_0089DD0C;
  F220.F18 := False;
  F220.dep_0089E0C8($8000);
  F220.F14 := $1000;
  F224 := TC004A8D5C.dep_004AA4E4;
  F224.F19 := False;
  F224.V16($8000);
  F224.F10 := $1000;
  F228 := TC004BF7C0.dep_004C151C;
  F22C := True;
  dep_00771BE0;
  F238 := TC0089D1DC.dep_0089DD0C;
  F238.F18 := False;
  F23C := TC004229D8.Create;
  F240 := TC004229D8.Create;
end;
end.
