unit GB007160B8;
interface
type
TRC = record X: Integer; end;
TL = class(TObject)
  procedure dep_00425D38;
end;
TV = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual;
  procedure V5; virtual; procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual;
  procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual;
  procedure V15; virtual; procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual; procedure V24; virtual;
  procedure V25; virtual; procedure V26; virtual; procedure V27; virtual; procedure V28; virtual; procedure V29; virtual;
  procedure V30; virtual;
  procedure dep_00828630;
  procedure dep_00828450;
end;
TQ = class(TObject)
  procedure dep_0076CAC4;
  procedure dep_0076CAF4;
end;
T68 = class(TObject)
  function dep_007406D0: TQ;
  procedure dep_00740878(B: Boolean);
  procedure dep_00741258;
end;
T88 = class(TObject)
  procedure dep_00760CB8;
end;
T50 = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: T88;
end;
T6C = class(TObject)
  procedure dep_00735B6C;
  procedure dep_00735BE0;
end;
TE8 = class(TObject)
  procedure dep_005D8460;
end;
TEC = class(TObject)
  procedure dep_005D9E14;
end;
TR1 = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: TE8;
  FEC: TEC;
end;
TR2 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TL;
end;
T64 = class(TObject)
  procedure dep_0073D864;
end;
T60 = class(TObject)
  procedure dep_0078FFB0;
end;
TR3 = class(TObject)
  procedure dep_005733F0;
end;
T18 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Byte;
  procedure dep_00576E08(B: Integer);
end;
TG60 = class(TObject)
  procedure dep_007DCBC0;
end;
T4 = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TG60;
end;
T5C = class(TObject)
  F4: T4;
  Pad0: array[0..$18-8-1] of Byte;
  F18: T18;
  procedure dep_00739268(O: T18);
  procedure dep_00739B6C(A, C: TRC; P1: Byte);
end;
T168 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TL;
end;
T1A8 = class(TObject)
  procedure dep_0071DE84;
end;
TX = class(TObject)
  Pad0: array[0..$40-$4-1] of Byte;
  F40: AnsiString;
  F44: AnsiString;
  Pad1: array[0..$50-$48-1] of Byte;
  F50: T50;
  Pad2: array[0..$5C-$54-1] of Byte;
  F5C: T5C;
  F60: T60;
  F64: T64;
  F68: T68;
  F6C: T6C;
  Pad3: array[0..$74-$70-1] of Byte;
  F74: Byte;
  Pad4: array[0..$7C-$75-1] of Byte;
  F7C: AnsiString;
  F80: AnsiString;
  Pad5: array[0..$EA-$84-1] of Byte;
  FEA: Boolean;
  Pad6: array[0..$EC-$EB-1] of Byte;
  FEC: AnsiString;
  Pad7: array[0..$F1-$F0-1] of Byte;
  FF1: Boolean;
  Pad8: array[0..$F4-$F2-1] of Byte;
  FF4: AnsiString;
  FF8: AnsiString;
  FFC: AnsiString;
  F100: Integer;
  F104: Integer;
  F108: Integer;
  Pad9: array[0..$110-$10C-1] of Byte;
  F110: Int64;
  F118: Integer;
  F11C: Integer;
  F120: Integer;
  F124: AnsiString;
  F128: AnsiString;
  F12C: AnsiString;
  F130: AnsiString;
  F134: AnsiString;
  F138: AnsiString;
  F13C: AnsiString;
  F140: AnsiString;
  F144: AnsiString;
  F148: AnsiString;
  F14C: Boolean;
  Pad10: array[0..$150-$14D-1] of Byte;
  F150: AnsiString;
  F154: Boolean;
  Pad11: array[0..$158-$155-1] of Byte;
  F158: Integer;
  F15C: Integer;
  F160: Integer;
  Pad12: array[0..$168-$164-1] of Byte;
  F168: T168;
  Pad13: array[0..$198-$16C-1] of Byte;
  F198: Boolean;
  Pad14: array[0..$1A8-$199-1] of Byte;
  F1A8: T1A8;
  procedure dep_00717B14;
  procedure dep_00717B2C;
  function dep_007101F0: TR1;
  function dep_00710260: TR2;
  function dep_00710238: TV;
  function dep_00710068: TR3;
  procedure dep_00710080(B: Byte; P: Pointer);
  procedure sub_007160B8(A, C: TRC; P1: Byte; P2: Integer);
end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
var dep_008FA504: AnsiString;
implementation
procedure TL.dep_00425D38; begin end;
procedure TV.V0; begin end; procedure TV.V1; begin end; procedure TV.V2; begin end; procedure TV.V3; begin end; procedure TV.V4; begin end;
procedure TV.V5; begin end; procedure TV.V6; begin end; procedure TV.V7; begin end; procedure TV.V8; begin end; procedure TV.V9; begin end;
procedure TV.V10; begin end; procedure TV.V11; begin end; procedure TV.V12; begin end; procedure TV.V13; begin end; procedure TV.V14; begin end;
procedure TV.V15; begin end; procedure TV.V16; begin end; procedure TV.V17; begin end; procedure TV.V18; begin end; procedure TV.V19; begin end;
procedure TV.V20; begin end; procedure TV.V21; begin end; procedure TV.V22; begin end; procedure TV.V23; begin end; procedure TV.V24; begin end;
procedure TV.V25; begin end; procedure TV.V26; begin end; procedure TV.V27; begin end; procedure TV.V28; begin end; procedure TV.V29; begin end;
procedure TV.V30; begin end;
procedure TV.dep_00828630; begin end;
procedure TV.dep_00828450; begin end;
procedure TQ.dep_0076CAC4; begin end;
procedure TQ.dep_0076CAF4; begin end;
function T68.dep_007406D0: TQ; begin Result := nil; end;
procedure T68.dep_00740878(B: Boolean); begin end;
procedure T68.dep_00741258; begin end;
procedure T88.dep_00760CB8; begin end;
procedure T6C.dep_00735B6C; begin end;
procedure T6C.dep_00735BE0; begin end;
procedure TE8.dep_005D8460; begin end;
procedure TEC.dep_005D9E14; begin end;
procedure T64.dep_0073D864; begin end;
procedure T60.dep_0078FFB0; begin end;
procedure TR3.dep_005733F0; begin end;
procedure T18.dep_00576E08(B: Integer); begin end;
procedure TG60.dep_007DCBC0; begin end;
procedure T5C.dep_00739268(O: T18); begin end;
procedure T5C.dep_00739B6C(A, C: TRC; P1: Byte); begin end;
procedure T1A8.dep_0071DE84; begin end;
procedure TX.dep_00717B14; begin end;
procedure TX.dep_00717B2C; begin end;
function TX.dep_007101F0: TR1; begin Result := nil; end;
function TX.dep_00710260: TR2; begin Result := nil; end;
function TX.dep_00710238: TV; begin Result := nil; end;
function TX.dep_00710068: TR3; begin Result := nil; end;
procedure TX.dep_00710080(B: Byte; P: Pointer); begin end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin Result := ''; end;
procedure TX.sub_007160B8(A, C: TRC; P1: Byte; P2: Integer);
var B: Byte;
begin
  dep_00717B14;
  B := F74;
  if F74 = 2 then F68.dep_007406D0.dep_0076CAC4;
  F74 := 0;
  F50.F88.dep_00760CB8;
  F6C.dep_00735B6C;
  F198 := False;
  dep_007101F0.FE8.dep_005D8460;
  dep_007101F0.FEC.dep_005D9E14;
  dep_00710260.F34.dep_00425D38;
  F68.dep_00740878(False);
  F68.dep_00741258;
  F64.dep_0073D864;
  F60.dep_0078FFB0;
  dep_00710238.dep_00828630;
  dep_00710238.dep_00828450;
  dep_00710238.V30;
  dep_00710068.dep_005733F0;
  if Byte(P2) <> F5C.F18.F18 then begin
    F5C.F18.dep_00576E08(P2);
    F5C.dep_00739268(F5C.F18);
  end;
  F5C.dep_00739B6C(A, C, P1);
  if F5C.F4.F60 <> nil then F5C.F4.F60.dep_007DCBC0;
  F40 := '';
  F44 := '';
  FEA := False;
  FEC := '';
  FF1 := False;
  FF4 := '';
  FF8 := '';
  FFC := '';
  F100 := 256;
  F104 := 256;
  F108 := 5;
  F110 := Random(MaxInt);
  F118 := 0;
  F11C := 0;
  F120 := 0;
  F124 := '';
  F128 := '';
  F12C := '';
  F130 := '';
  F134 := '';
  F138 := '';
  F13C := '';
  F140 := '';
  F144 := '';
  F148 := '';
  F14C := True;
  F150 := '';
  F154 := False;
  F158 := 256;
  F15C := 256;
  F160 := 0;
  F168.F30.dep_00425D38;
  F7C := '';
  F80 := dep_0040DDF8('OSWMap13.Map.Ver[%s]Build.Ver[%s]Core.Ver[%d]', ['0.0', dep_008FA504, 1]);
  F1A8.dep_0071DE84;
  dep_00710080(B, nil);
  F6C.dep_00735BE0;
  if F74 = 2 then F68.dep_007406D0.dep_0076CAF4;
  dep_00717B2C;
end;
end.
