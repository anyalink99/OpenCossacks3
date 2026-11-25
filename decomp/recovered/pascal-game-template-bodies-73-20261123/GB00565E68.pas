unit GB00565E68;
interface
type
TSave = record
  B4: Byte;
  I8, IC, I10, I14, I18, I1C, I20, I24, I28, I2C: Integer;
  B30, B31: Byte;
end;
TPR = record A, B: Integer; end;
PPR = ^TPR;
TP = class(TObject)
  Pad0: array[0..$102-5] of Byte;
  F102: Byte;
end;
TIt = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: Integer;
  Pad1: array[0..$85-$6C-1] of Byte;
  F85: Byte;
end;
TF8 = class(TObject)
  F4: Pointer;
  F8: ^TObject;
end;
TFC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: ^TObject;
  function dep_0089DF30(I: Integer): TIt;
end;
TQ = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TQ;
  Pad1: array[0..3] of Byte;
  Pad2: array[0..3] of Byte;
end;
TQ2 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TQ1 = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TQ2;
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TFC;
  F10: Integer;
  Pad1: array[0..$24-$14-1] of Byte;
  F24: Integer;
end;
TIter = class(TObject)
  procedure dep_004F00DC(P: TP);
  function dep_004F025C(const X: TPR): Boolean;
end;
TR = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TE;
  F14: TIter;
end;
TV = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Integer;
  Pad1: array[0..$E4-$3C-1] of Byte;
  FE4, FE8: Integer;
  Pad2: array[0..$F0-$EC-1] of Byte;
  FF0, FF4: Integer;
  FF8: Byte;
  Pad3: array[0..$104-$F9-1] of Byte;
  F104: Byte;
  Pad4: array[0..$124-$105-1] of Byte;
  F124, F128, F12C: Integer;
  Pad5: array[0..$14C-$130-1] of Byte;
  F14C: Integer;
  Pad6: array[0..$15C-$150-1] of Byte;
  F15C, F160: Integer;
  procedure dep_00565560(I: Integer);
  procedure dep_005655E8(I: Integer);
  procedure dep_00553610(P: TP);
  procedure sub_00565E68(P: TP; R: TR);
end;
function dep_00561528(X: TObject): TQ1;
procedure dep_004AFDCC;
procedure dep_004AFDBC;
procedure dep_004AFD7C(X: Integer); stdcall;
implementation
function dep_00561528(X: TObject): TQ1; begin Result := nil; end;
procedure dep_004AFDCC; begin end;
procedure dep_004AFDBC; begin end;
procedure dep_004AFD7C(X: Integer); stdcall; begin end;
procedure TIter.dep_004F00DC(P: TP); begin end;
function TIter.dep_004F025C(const X: TPR): Boolean; begin Result := False; end;
function TFC.dep_0089DF30(I: Integer): TIt; begin Result := nil; end;
procedure TV.dep_00565560(I: Integer); begin end;
procedure TV.dep_005655E8(I: Integer); begin end;
procedure TV.dep_00553610(P: TP); begin end;
procedure TV.sub_00565E68(P: TP; R: TR);
var V: Integer; S: TSave; E: TE;
begin
  E := R.F10;
  if dep_00561528(E.FC.F8^).F60.FC > 1 then V := E.F24 else V := 0;
  S.IC := F15C;
  S.I10 := F160;
  S.B4 := FF8;
  S.I8 := F14C;
  S.I14 := FF0;
  S.I18 := F124;
  S.I1C := F128;
  S.I20 := F12C;
  S.I24 := FE4;
  S.I28 := FE8;
  S.I2C := FF4;
  S.B30 := F104;
  dep_00565560(E.F10);
  dep_005655E8(0);
  FF8 := E.FC.dep_0089DF30(0).F85;
  F14C := E.FC.dep_0089DF30(0).F68;
  FF0 := V;
  F124 := -1;
  F128 := -1;
  F12C := -1;
  FE4 := V;
  FE8 := V;
  FF4 := 0;
  F104 := 0;
  S.B31 := P.F102;
  P.F102 := 0;
  dep_004AFDCC;
  dep_004AFD7C(F38);
  if R.F14 <> nil then begin
    R.F14.dep_004F00DC(P);
    repeat
      dep_00553610(P);
    until not R.F14.dep_004F025C(PPR(P)^);
  end else
    dep_00553610(P);
  dep_004AFDBC;
  P.F102 := S.B31;
  dep_00565560(S.IC);
  dep_005655E8(S.I10);
  FF8 := S.B4;
  F14C := S.I8;
  FF0 := S.I14;
  F124 := S.I18;
  F128 := S.I1C;
  F12C := S.I20;
  FE4 := S.I24;
  FE8 := S.I28;
  FF4 := S.I2C;
  F104 := S.B30;
end;
end.
