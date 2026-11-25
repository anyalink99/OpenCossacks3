unit GB00732A2C;
interface
type
TVec = record X, Y, Z: Single; end;
TF4C = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TObject;
end;
{$A1}
TA = class(TObject)
  Pad0: array[0..$61-5] of Byte;
  F61: Byte;
  Pad1: array[0..1] of Byte;
  F64: TVec;
  F70: TVec;
  Pad2: array[0..$9C-$7C-1] of Byte;
  F9C: Single;
  Pad3: array[0..$A3-$A0-1] of Byte;
  FA3: Byte;
  FA4: Byte;
  Pad4: array[0..$BD-$A5-1] of Byte;
  FBD: Byte;
  Pad5: array[0..$15C-$BE-1] of Byte;
  F15C: Boolean;
end;
TG = class(TObject)
  procedure dep_005B4620(const Buf; N: Integer);
  procedure dep_005B4788(O: TObject);
  procedure dep_005B46AC(const V: TVec; S1, S2: Single);
  procedure dep_005B46E0(S0, S1, S2: Single);
  procedure dep_005B46A0(const V: TVec);
  procedure dep_005B468C(S0: Single);
  procedure dep_005B4568;
  procedure dep_005B4874(B: Byte);
  procedure dep_005B4574;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  Pad1: array[0..$E8-$1D-1] of Byte;
  FE8: Byte;
  Pad2: array[0..$F0-$E9-1] of Byte;
  FF0: Byte;
  FF1: Byte;
  Pad3: array[0..1] of Byte;
  FF4: TG;
  Pad4: array[0..$130-$F8-1] of Byte;
  F130: Boolean;
  F131: Boolean;
  Pad5: array[0..$13C-$132-1] of Byte;
  F13C: Integer;
  F140: Single;
  F144: Single;
  procedure dep_00733124(A: TA);
  procedure dep_007341A4(G: TG; A: TA);
  function sub_00732A2C(A: TA): Boolean;
end;
{$A8}
function dep_007B049C(A: TA): TF4C;
procedure dep_008CE250(B: Boolean; S: AnsiString);
implementation
procedure TG.dep_005B4620(const Buf; N: Integer); begin end;
procedure TG.dep_005B4788(O: TObject); begin end;
procedure TG.dep_005B46AC(const V: TVec; S1, S2: Single); begin end;
procedure TG.dep_005B46E0(S0, S1, S2: Single); begin end;
procedure TG.dep_005B46A0(const V: TVec); begin end;
procedure TG.dep_005B468C(S0: Single); begin end;
procedure TG.dep_005B4568; begin end;
procedure TG.dep_005B4874(B: Byte); begin end;
procedure TG.dep_005B4574; begin end;
procedure TX.dep_00733124(A: TA); begin end;
procedure TX.dep_007341A4(G: TG; A: TA); begin end;
function dep_007B049C(A: TA): TF4C; begin Result := nil; end;
procedure dep_008CE250(B: Boolean; S: AnsiString); begin end;
function TX.sub_00732A2C(A: TA): Boolean;
var B: Byte;
begin
  Result := True;
  if FF1 <> 0 then if F130 then if F131 then begin
    if FF1 = 1 then begin
      Result := FF0 = 1;
      Exit;
    end else if FF1 = 3 then begin
      if FE8 <> 3 then begin
        Result := True;
        Exit;
      end;
      if not (F1C in [2..3]) then begin
        Result := FF0 = 1;
        Exit;
      end;
    end else
      dep_008CE250(FF1 = 2, '');
    if A.F15C then dep_00733124(A);
    B := 3;
    FF4.dep_005B4620(B, 1);
    dep_007341A4(FF4, A);
    FF4.dep_005B4788(dep_007B049C(A).F4C);
    if F13C > 0 then begin
      FF4.dep_005B46AC(A.F64, F140, F144);
      FF4.dep_005B46AC(A.F70, F140, F144);
      FF4.dep_005B46E0(A.F9C, F140, F144);
    end else begin
      FF4.dep_005B46A0(A.F64);
      FF4.dep_005B46A0(A.F70);
      FF4.dep_005B468C(A.F9C);
    end;
    FF4.dep_005B4568;
    FF4.dep_005B4874(A.F61);
    FF4.dep_005B4874(A.FBD);
    FF4.dep_005B4874(A.FA3);
    FF4.dep_005B4874(A.FA4);
    FF4.dep_005B4574;
  end;
end;
end.
