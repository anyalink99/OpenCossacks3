unit GB0073DAB8;
interface
type
TR0073DAB8 = record A, B, C, D: Single; E: array[0..4] of Integer; end;
TW0073DAB8_7 = class(TObject)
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
  procedure V14(P: Boolean); virtual;
  procedure dep_00743D9C;
end;
TW0073DAB8_5 = class(TObject)
  Pad0: array[0..207] of Byte;
  FD4: Integer;
  FD8: Integer;
end;
TW0073DAB8_4 = class(TObject)
  Pad0: array[0..491] of Byte;
  F1F0: TR0073DAB8;
  Pad1: array[0..265] of Byte;
  F31E: Boolean;
  Pad2: array[0..44] of Byte;
  F34C: Boolean;
  Pad3: array[0..22] of Byte;
  F364: Boolean;
  procedure dep_007AB648(const R: TR0073DAB8);
  procedure dep_007AC124(P: Integer);
  procedure dep_007A93EC(P: Integer);
end;
TW0073DAB8_3 = class(TObject)
  procedure dep_005A6B60(P: Integer);
end;
TW0073DAB8_2 = class(TObject)
  procedure dep_0057C630(P: Integer);
end;
TW0073DAB8_1 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: TW0073DAB8_2;
  function dep_007174B4: TW0073DAB8_3;
  function dep_00710280: TW0073DAB8_4;
  function dep_007101F8: TW0073DAB8_5;
end;
TV0073DAB8 = class(TObject)
  F4: TW0073DAB8_1;
  function dep_0073E6C4: TW0073DAB8_7;
  procedure sub_0073DAB8;
end;
implementation
procedure TW0073DAB8_7.V0;
begin end;
procedure TW0073DAB8_7.V1;
begin end;
procedure TW0073DAB8_7.V2;
begin end;
procedure TW0073DAB8_7.V3;
begin end;
procedure TW0073DAB8_7.V4;
begin end;
procedure TW0073DAB8_7.V5;
begin end;
procedure TW0073DAB8_7.V6;
begin end;
procedure TW0073DAB8_7.V7;
begin end;
procedure TW0073DAB8_7.V8;
begin end;
procedure TW0073DAB8_7.V9;
begin end;
procedure TW0073DAB8_7.V10;
begin end;
procedure TW0073DAB8_7.V11;
begin end;
procedure TW0073DAB8_7.V12;
begin end;
procedure TW0073DAB8_7.V13;
begin end;
procedure TW0073DAB8_7.V14(P: Boolean);
begin end;
procedure TW0073DAB8_7.dep_00743D9C;
begin end;
procedure TW0073DAB8_4.dep_007AB648(const R: TR0073DAB8);
begin end;
procedure TW0073DAB8_4.dep_007AC124(P: Integer);
begin end;
procedure TW0073DAB8_4.dep_007A93EC(P: Integer);
begin end;
procedure TW0073DAB8_3.dep_005A6B60(P: Integer);
begin end;
procedure TW0073DAB8_2.dep_0057C630(P: Integer);
begin end;
function TW0073DAB8_1.dep_007174B4: TW0073DAB8_3;
begin Result := nil; end;
function TW0073DAB8_1.dep_00710280: TW0073DAB8_4;
begin Result := nil; end;
function TW0073DAB8_1.dep_007101F8: TW0073DAB8_5;
begin Result := nil; end;
function TV0073DAB8.dep_0073E6C4: TW0073DAB8_7;
begin Result := nil; end;
procedure TV0073DAB8.sub_0073DAB8;
var R: TR0073DAB8; P: TW0073DAB8_4;
begin
  F4.F54.dep_0057C630(0);
  F4.dep_007174B4.dep_005A6B60(0);
  P := F4.dep_00710280;
  if P <> nil then begin
    R := P.F1F0;
    R.A := -(F4.dep_007101F8.FD4 / 2 - 1);
    R.B := F4.dep_007101F8.FD4 / 2 - 1;
    R.C := -(F4.dep_007101F8.FD8 / 2 - 1);
    R.D := F4.dep_007101F8.FD8 / 2 - 1;
    P.dep_007AB648(R);
    P.dep_007AC124(0);
    P.F31E := True;
    P.dep_007A93EC(0);
    P.F34C := False;
    P.F364 := False;
  end;
  dep_0073E6C4.dep_00743D9C;
  dep_0073E6C4.V14(True);
end;
end.
