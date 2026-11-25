unit GB008137A4;
interface
{$G+}
uses GC008137A4;
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(O: TObject); virtual;
end;
TC1C = class(TObject)
  procedure dep_004E9A90(const V: TVec4);
end;
TK = class(TV)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TC1C;
end;
{$A1}
TM = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Boolean;
  Pad1: array[0..$23-$1D-1] of Byte;
  F23: Boolean;
  Pad2: array[0..$28-$24-1] of Byte;
  F28: Byte;
  Pad3: array[0..$58-$29-1] of Byte;
  F58: Byte;
  procedure dep_004EC240(B: Byte);
  procedure dep_004EC220(B: Boolean);
  procedure dep_004EC06C(B: Byte);
  procedure dep_004EC104(B: Byte);
  procedure dep_004EC0F4(B: Boolean);
  procedure dep_004EC124(B: Boolean);
  procedure dep_004EC114(B: Boolean);
end;
{$A8}
TS = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TK;
  function dep_004EF158: TM;
  function dep_004EF108: TK;
end;
TR = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TS;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004F0BE4(I: Integer): TR;
end;
TAC = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TL;
end;
TH = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
end;
TA4 = class(TObject)
  function dep_0082E3E4: TH;
end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA4;
  Pad1: array[0..$AC-$A8-1] of Byte;
  FAC: TAC;
  Pad2: array[0..$16C-$B0-1] of Byte;
  F16C: TS;
  function dep_0081366C: Boolean;
  procedure dep_00813688;
  procedure dep_008136B4;
  procedure sub_008137A4;
end;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2(O: TObject); begin end;
procedure TC1C.dep_004E9A90(const V: TVec4); begin end;
procedure TM.dep_004EC240(B: Byte); begin end;
procedure TM.dep_004EC220(B: Boolean); begin end;
procedure TM.dep_004EC06C(B: Byte); begin end;
procedure TM.dep_004EC104(B: Byte); begin end;
procedure TM.dep_004EC0F4(B: Boolean); begin end;
procedure TM.dep_004EC124(B: Boolean); begin end;
procedure TM.dep_004EC114(B: Boolean); begin end;
function TS.dep_004EF158: TM; begin Result := nil; end;
function TS.dep_004EF108: TK; begin Result := nil; end;
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_004F0BE4(I: Integer): TR; begin Result := nil; end;
function TA4.dep_0082E3E4: TH; begin Result := nil; end;
function TX.dep_0081366C: Boolean; begin Result := False; end;
procedure TX.dep_00813688; begin end;
procedure TX.dep_008136B4; begin end;
procedure TX.sub_008137A4;
var S: TS; N: Integer;
begin
  S := nil;
  N := 1;
  if (FA4 <> nil) and (FA4.dep_0082E3E4 <> nil) then N := FA4.dep_0082E3E4.F8;
  if (FAC <> nil) and (N < FAC.F34.dep_00425DDC) then S := FAC.F34.dep_004F0BE4(N).F18;
  if S <> nil then begin
    F16C.dep_004EF158.dep_004EC240(S.dep_004EF158.F58);
    F16C.dep_004EF158.dep_004EC220(True);
    F16C.F18.V2(S.F18);
    F16C.dep_004EF108.V2(S.dep_004EF108);
    F16C.F18.F1C.dep_004E9A90(dep_008F590C);
    F16C.dep_004EF108.F1C.dep_004E9A90(dep_008F590C);
    F16C.dep_004EF158.dep_004EC06C(S.dep_004EF158.F28);
    F16C.dep_004EF158.dep_004EC104(5);
    F16C.dep_004EF158.dep_004EC0F4(True);
    F16C.dep_004EF158.dep_004EC124(S.dep_004EF158.F23);
    F16C.dep_004EF158.dep_004EC114(S.dep_004EF158.F1C);
  end else begin
    F16C.dep_004EF158.dep_004EC124(False);
    F16C.dep_004EF158.dep_004EC114(True);
    F16C.F18.F1C.dep_004E9A90(dep_008F590C);
    F16C.dep_004EF108.F1C.dep_004E9A90(dep_008F590C);
    F16C.dep_004EF158.dep_004EC104(5);
    F16C.dep_004EF158.dep_004EC0F4(True);
  end;
  if dep_0081366C then dep_00813688 else dep_008136B4;
end;
end.
