unit GB007324DC;
interface
type
TS8 = set of 0..7;
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Integer;
end;
{$A1}
TP = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TVec3;
  F54: TVec3;
  F60: Byte;
  F61: Byte;
  Pad1: array[0..1] of Byte;
  F64: TVec3;
  F70: TVec3;
  Pad2: array[0..$9C-$7C-1] of Byte;
  F9C: Single;
  Pad3: array[0..$A3-$A0-1] of Byte;
  FA3: Byte;
  FA4: Byte;
  Pad4: array[0..$B8-$A5-1] of Byte;
  FB8: Byte;
  FB9: Byte;
  FBA: Byte;
  FBB: Byte;
  FBC: Byte;
  FBD: Byte;
  Pad5: array[0..$144-$BE-1] of Byte;
  F144: Byte;
  F145: Byte;
  Pad6: array[0..$15C-$146-1] of Byte;
  F15C: Boolean;
  Pad7: array[0..$16C-$15D-1] of Byte;
  F16C: Boolean;
  Pad8: array[0..2] of Byte;
  F170: Single;
  F174: Single;
  F178: Single;
  function dep_007B049C: TX;
end;
{$A8}
TF4 = class(TObject)
  procedure dep_005B4620(var S: Byte; N: Integer);
  procedure dep_005B4788(I: Integer);
  procedure dep_005B46AC(const V: TVec3; A, B: Single);
  procedure dep_005B46E0(A, B, C: Single);
  procedure dep_005B46A0(const V: TVec3);
  procedure dep_005B468C(A: Single);
  procedure dep_005B4568;
  procedure dep_005B4874(B: Byte);
  procedure dep_005B4574;
end;
{$A1}
TS = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  Pad1: array[0..$E8-$1D-1] of Byte;
  FE8: Byte;
  Pad2: array[0..$F0-$E9-1] of Byte;
  FF0: Byte;
  FF1: Byte;
  Pad3: array[0..1] of Byte;
  FF4: TF4;
  Pad4: array[0..$130-$F8-1] of Byte;
  F130: Boolean;
  F131: Boolean;
  Pad5: array[0..$13C-$132-1] of Byte;
  F13C: Integer;
  F140: Single;
  F144: Single;
  procedure dep_00733124(P: TP);
  procedure dep_007341A4(F: TF4; P: TP);
  function sub_007324DC(P: TP; const C: TVec3): Boolean;
end;
{$A8}
procedure dep_008CE250(B: Boolean; const Msg: AnsiString);
implementation
function TP.dep_007B049C: TX; begin Result := nil; end;
procedure TF4.dep_005B4620(var S: Byte; N: Integer); begin end;
procedure TF4.dep_005B4788(I: Integer); begin end;
procedure TF4.dep_005B46AC(const V: TVec3; A, B: Single); begin end;
procedure TF4.dep_005B46E0(A, B, C: Single); begin end;
procedure TF4.dep_005B46A0(const V: TVec3); begin end;
procedure TF4.dep_005B468C(A: Single); begin end;
procedure TF4.dep_005B4568; begin end;
procedure TF4.dep_005B4874(B: Byte); begin end;
procedure TF4.dep_005B4574; begin end;
procedure TS.dep_00733124(P: TP); begin end;
procedure TS.dep_007341A4(F: TF4; P: TP); begin end;
procedure dep_008CE250(B: Boolean; const Msg: AnsiString); begin end;
function TS.sub_007324DC(P: TP; const C: TVec3): Boolean;
var L: Byte;
begin
  Result := True;
  if (FF1 = 0) or not F130 or not F131 then Exit;
  if FF1 = 1 then begin
    Result := FF0 = 1;
    Exit;
  end else if FF1 = 3 then begin
    if FE8 <> 3 then begin
      Result := True;
      Exit;
    end;
    if not (F1C in [2, 3]) then begin
      Result := FF0 = 1;
      Exit;
    end;
  end else dep_008CE250(FF1 = 2, '');
  if P.F15C then dep_00733124(P);
  L := 2;
  FF4.dep_005B4620(L, 1);
  dep_007341A4(FF4, P);
  FF4.dep_005B4788(P.dep_007B049C.F4C);
  if F13C > 0 then begin
    FF4.dep_005B46AC(P.F48, F140, F144);
    FF4.dep_005B46AC(P.F54, F140, F144);
    FF4.dep_005B46AC(P.F64, F140, F144);
    FF4.dep_005B46AC(P.F70, F140, F144);
    FF4.dep_005B46E0(P.F9C, F140, F144);
  end else begin
    FF4.dep_005B46A0(P.F48);
    FF4.dep_005B46A0(P.F54);
    FF4.dep_005B46A0(P.F64);
    FF4.dep_005B46A0(P.F70);
    FF4.dep_005B468C(P.F9C);
  end;
  FF4.dep_005B4568;
  FF4.dep_005B4874(P.F61);
  FF4.dep_005B4874(P.FBA);
  FF4.dep_005B4874(P.FBB);
  FF4.dep_005B4874(P.FBC);
  FF4.dep_005B4874(P.FBD);
  FF4.dep_005B4874(P.FA3);
  FF4.dep_005B4874(P.FA4);
  FF4.dep_005B4874(P.FB8);
  FF4.dep_005B4874(P.FB9);
  FF4.dep_005B4874(P.F60);
  FF4.dep_005B4874(P.F144);
  FF4.dep_005B4874(P.F145);
  FF4.dep_005B4874(Byte(P.F16C));
  FF4.dep_005B4574;
  if F13C > 0 then begin
    if P.F16C then begin
      FF4.dep_005B46E0(P.F178, F140, F144);
      FF4.dep_005B46E0(P.F170, F140, F144);
      FF4.dep_005B46E0(P.F174, F140, F144);
    end;
    FF4.dep_005B46AC(C, F140, F144);
  end else begin
    if P.F16C then begin
      FF4.dep_005B468C(P.F178);
      FF4.dep_005B468C(P.F170);
      FF4.dep_005B468C(P.F174);
    end;
    FF4.dep_005B46A0(C);
  end;
end;
end.
