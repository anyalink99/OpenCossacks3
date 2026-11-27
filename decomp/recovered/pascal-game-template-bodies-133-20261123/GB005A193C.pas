unit GB005A193C;
interface
type
TRec16 = record A, B, C, D: Single; end;
PRec16 = ^TRec16;
TW = class(TObject)
  Pad: array[4..$CF] of Byte;
  FD0: Word; PadD2: Word;
  FD4: Word; PadD6: Word;
  FD8: Word;
end;
TS = class(TObject)
  Pad: array[4..$27] of Byte;
  F28: Single;
  function dep_007EB634: Boolean;
  function dep_007EB6F0: TW;
end;
TA = class(TObject)
  function dep_00872EE0: Word;
  function dep_00872EEC: Word;
  function dep_00872EF8: Word;
end;
TX = class(TObject)
  Pad: array[4..$A3] of Byte;
  FA4: TA;
  Pad1: array[$A8..$FF] of Byte;
  F100: TS;
  procedure sub_005A193C(P2, P3: Word; A1, A2, A3, A4, A5, A6: Integer; R: PRec16);
end;
function dep_004A2DB0(const A, B: TRec16; T: Single): TRec16;
implementation
function TS.dep_007EB634: Boolean; begin Result := False; end;
function TS.dep_007EB6F0: TW; begin Result := nil; end;
function TA.dep_00872EE0: Word; begin Result := 0; end;
function TA.dep_00872EEC: Word; begin Result := 0; end;
function TA.dep_00872EF8: Word; begin Result := 0; end;
function dep_004A2DB0(const A, B: TRec16; T: Single): TRec16; begin end;
procedure TX.sub_005A193C(P2, P3: Word; A1, A2, A3, A4, A5, A6: Integer; R: PRec16);
  function dep_005A1780(X, Y, Z: Word): TRec16;
  begin
    Result.A := P2 + P3;
  end;
begin
  if FA4 <> nil then
  begin
    R^ := dep_005A1780(FA4.dep_00872EE0, FA4.dep_00872EEC, FA4.dep_00872EF8);
    R := R;
    if F100 <> nil then
      if F100.dep_007EB634 then
      begin
        R^ := dep_004A2DB0(R^, dep_005A1780(F100.dep_007EB6F0.FD0, F100.dep_007EB6F0.FD4, F100.dep_007EB6F0.FD8), F100.F28);
      end;
  end;
end;
end.
