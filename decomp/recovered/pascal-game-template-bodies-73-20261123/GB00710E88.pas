unit GB00710E88;
interface
type
TVec4 = record X, Y, Z, W: Integer; end;
TPt = record X, Y: Integer; end;
TQ = class(TObject)
  function dep_004CA428: TVec4;
end;
TG = class(TObject)
  procedure dep_005A6B80(B: Boolean);
end;
TF64 = class(TObject)
  procedure dep_0073C330(A: TObject; P1, P2, P3, P4: Single);
end;
TF68 = class(TObject)
  procedure dep_00740AB8(A: TObject; P1, P2, P3, P4: Single);
end;
TW = class(TObject)
  procedure dep_0083632C(A: TObject; P1, P2, P3, P4: Single);
end;
TF28 = class(TObject)
  procedure dep_00851FD0(A: TObject; P1, P2, P3, P4: Single);
end;
TF5C = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TF28;
end;
TF88 = class(TObject)
  procedure dep_00835528(const R: TVec4);
end;
TR = class(TObject)
  procedure dep_00478FCC;
end;
TF54 = class(TObject)
  function dep_0057C5A4: TR;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Pointer;
  F34: Pointer;
  Pad1: array[0..$54-$38-1] of Byte;
  F54: TF54;
  Pad2: array[0..$5C-$58-1] of Byte;
  F5C: TF5C;
  Pad3: array[0..$64-$60-1] of Byte;
  F64: TF64;
  F68: TF68;
  Pad4: array[0..$74-$6C-1] of Byte;
  F74: Byte;
  Pad5: array[0..$88-$75-1] of Byte;
  F88: TF88;
  Pad6: array[0..$94-$8C-1] of Byte;
  F94: TPt;
  F9C: TPt;
  Pad7: array[0..$D0-$A4-1] of Byte;
  FD0: Byte;
  Pad8: array[0..$D8-$D1-1] of Byte;
  FD8: TVec4;
  Pad9: array[0..$EA-$E8-1] of Byte;
  FEA: Boolean;
  Pad10: array[0..$EC-$EB-1] of Byte;
  FEC: Integer;
  FF0: Boolean;
  FF1: Boolean;
  Pad11: array[0..$154-$F2-1] of Byte;
  F154: Boolean;
  Pad12: array[0..$158-$155-1] of Byte;
  F158: Integer;
  F15C: Integer;
  F160: Byte;
  Pad13: array[0..$164-$161-1] of Byte;
  F164: Boolean;
  Pad14: array[0..$16C-$165-1] of Byte;
  F16C: Boolean;
  Pad15: array[0..$17D-$16D-1] of Byte;
  F17D: Boolean;
  Pad16: array[0..$180-$17E-1] of Byte;
  F180: TVec4;
  function dep_00710280: TQ;
  procedure dep_00716A2C(A: TObject; B: Byte; P1, P2: Integer);
  function dep_00717594: Boolean;
  function dep_007174B4: TG;
  function dep_007102A4: TW;
  procedure dep_00714270(A: Integer; B: Integer; C: Integer);
  procedure dep_00712FB4(B: Boolean);
  procedure dep_007160B8(A, B: Integer; C: Byte; D: Integer);
  procedure dep_007102AC;
  procedure sub_00710E88(A: TObject; P1, P2, P3, P4: Single);
end;
{$A8}
function dep_004A3830(const A, B: TVec4): Boolean;
procedure dep_0057A978(A, B: Pointer);
implementation
function TQ.dep_004CA428: TVec4; begin end;
procedure TG.dep_005A6B80(B: Boolean); begin end;
procedure TF64.dep_0073C330(A: TObject; P1, P2, P3, P4: Single); begin end;
procedure TF68.dep_00740AB8(A: TObject; P1, P2, P3, P4: Single); begin end;
procedure TW.dep_0083632C(A: TObject; P1, P2, P3, P4: Single); begin end;
procedure TF28.dep_00851FD0(A: TObject; P1, P2, P3, P4: Single); begin end;
procedure TF88.dep_00835528(const R: TVec4); begin end;
procedure TR.dep_00478FCC; begin end;
function TF54.dep_0057C5A4: TR; begin Result := nil; end;
function TX.dep_00710280: TQ; begin Result := nil; end;
procedure TX.dep_00716A2C(A: TObject; B: Byte; P1, P2: Integer); begin end;
function TX.dep_00717594: Boolean; begin Result := False; end;
function TX.dep_007174B4: TG; begin Result := nil; end;
function TX.dep_007102A4: TW; begin Result := nil; end;
procedure TX.dep_00714270(A: Integer; B: Integer; C: Integer); begin end;
procedure TX.dep_00712FB4(B: Boolean); begin end;
procedure TX.dep_007160B8(A, B: Integer; C: Byte; D: Integer); begin end;
procedure TX.dep_007102AC; begin end;
function dep_004A3830(const A, B: TVec4): Boolean; begin Result := False; end;
procedure dep_0057A978(A, B: Pointer); begin end;
procedure TX.sub_00710E88(A: TObject; P1, P2, P3, P4: Single);
var R: TVec4; B: Boolean;
begin
  R.X := FD8.X;
  R.Y := FD8.Y;
  R.Z := FD8.Z;
  R.W := FD8.W;
  F9C := F94;
  if F17D or not dep_004A3830(dep_00710280.dep_004CA428, F180) then begin
    F17D := True;
    dep_00716A2C(A, FD0, F94.X, F94.Y);
  end;
  F180 := dep_00710280.dep_004CA428;
  B := dep_00717594;
  if B then dep_007174B4.dep_005A6B80(False);
  if F74 = 1 then F64.dep_0073C330(A, P1, P2, P3, P4)
  else if F74 = 2 then F68.dep_00740AB8(A, P1, P2, P3, P4);
  dep_007102A4.dep_0083632C(A, P1, P2, P3, P4);
  F5C.F28.dep_00851FD0(A, P1, P2, P3, P4);
  F88.dep_00835528(R);
  if B then dep_0057A978(F30, F34)
  else dep_007174B4.dep_005A6B80(True);
  if FF0 then begin
    FF0 := False;
    F54.dep_0057C5A4.dep_00478FCC;
  end else if FEA then dep_00714270(FEC, 0, 0)
  else if FF1 then dep_00712FB4(False)
  else if F154 then dep_007160B8(F158, F15C, F160, 0)
  else if F164 then dep_007102AC;
  F16C := False;
end;
end.
