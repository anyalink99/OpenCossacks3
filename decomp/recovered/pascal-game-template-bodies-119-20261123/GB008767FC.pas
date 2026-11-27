unit GB008767FC;
interface
{$G+}
uses GC008767FC;
type
TTm = record D0, D8: Double; end;
TEv = procedure(Sender: TObject) of object;
TC40 = class(TObject)
  function dep_00872DBC: Double;
end;
TX = class(TObject)
  Pad0: array[4..$63] of Byte;
  F64: Boolean;
  Pad1: array[$65..$AF] of Byte;
  FB0, FB4: Single;
  Pad2: array[$B8..$CF] of Byte;
  FD0: Single;
  Pad3: array[$D4..$DB] of Byte;
  FDC: Single;
  Pad4: array[$E0..$EB] of Byte;
  FEC: Single;
  Pad5: array[$F0..$F3] of Byte;
  FF4, FF8: Single;
  Pad6: array[$FC..$FF] of Byte;
  F100: TEv;
  F108, F109, F10A: Boolean;
  Pad7: Byte;
  F10C: Single;
  Pad8: array[$110..$137] of Byte;
  F138: TVec3;
  F144: TVec3;
  F150, F154, F158, F15C: Single;
  Pad9: array[$160..$163] of Byte;
  F164, F168, F16C: Single;
  PadA: array[$170..$173] of Byte;
  F174, F175, F176, F177: Boolean;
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
  procedure dep_004CBB04(const T: TTm);
  procedure sub_008767FC(const T: TTm);
end;
function dep_00872CE4: TC40;
function dep_004A3858(const A, B: TVec3): Boolean;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A6A20(const A: TVec3): TVec3;
implementation
function TC40.dep_00872DBC: Double; begin Result := 0; end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14(B: Boolean); begin end;
procedure TX.dep_004CBB04(const T: TTm); begin end;
function dep_00872CE4: TC40; begin Result := nil; end;
function dep_004A3858(const A, B: TVec3): Boolean; begin Result := False; end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A6A20(const A: TVec3): TVec3; begin end;
procedure TX.sub_008767FC(const T: TTm);
var S0: Double;
begin
  dep_004CBB04(T);
  if not F177 then Exit;
  if FB4 <> 0 then
  begin
    if F150 > 0 then
      F154 := dep_00872CE4.dep_00872DBC * T.D0 / F150 + F154
    else
      F154 := 1;
    if F154 >= 1 then
    begin
      FB0 := FB0 + FB4;
      F154 := 0;
    end;
  end;
  if not dep_004A3858(dep_008F4A98, F138) then
  begin
    if F158 > 0 then
      F15C := dep_00872CE4.dep_00872DBC * T.D0 / F158 + F15C
    else
      F15C := 1;
    if F15C >= 1 then
    begin
      F144 := dep_004A2338(F144, F138);
      F144 := dep_004A6A20(F144);
      F15C := 0;
    end;
  end;
  if F168 > 0 then
  begin
    F16C := dep_00872CE4.dep_00872DBC * T.D0 / F168 + F16C;
    if F16C > 1 then
    begin
      if F174 then
      begin
        F168 := 0;
        F16C := 0;
      end;
      if F164 = 0 then
      begin
        if F176 and F64 then V14(False);
        if F175 and F177 then F177 := False;
      end;
    end;
  end;
  if FD0 + FDC + FEC > 0 then
  begin
    if F10A then
    begin
      FF4 := (T.D8 - FF8) * 2 + FF4;
      if FF4 > FF8 then
      begin
        FF4 := T.D8;
        F10A := False;
        if Assigned(F100) then F100(Self);
        if not F108 then
        begin
          FD0 := 0;
          FDC := 0;
          FEC := 0;
        end;
      end;
    end;
    if FF4 = 0 then FF4 := T.D8;
    S0 := FF4 + FD0 + FDC + FEC;
    if S0 + F10C < T.D8 then
    begin
      FF8 := T.D8;
      if Assigned(F100) then F100(Self);
      if F108 then
      begin
        if F109 then
          F10A := True
        else
        begin
          F10A := False;
          FF4 := T.D8;
        end;
      end
      else
      begin
        FD0 := 0;
        FDC := 0;
        FEC := 0;
      end;
    end
    else if T.D8 <= S0 then
      FF8 := T.D8;
  end;
end;
end.
