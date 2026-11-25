unit GB005887E0;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TCo = class(TObject)
  function dep_0058486C: TVec4;
end;
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FCo: TCo;
end;
TR = class(TObject)
  function dep_00587600(J: Integer): TI;
end;
TS = class(TObject)
  function dep_00872EEC: Word;
  function dep_00872EC8: Word;
  function dep_00872EE0: Word;
end;
TL = class(TObject)
  function dep_00585A24: Integer;
  function dep_005859F0(I: Integer): TI;
end;
TF = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Single;
end;
TP = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  Pad1: array[0..$C8-$18-1] of Byte;
  FC8: Integer;
  Pad2: array[0..$D0-$CC-1] of Byte;
  FD0: Integer;
  FD4: Integer;
end;
TV005887E0 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TS;
  F38: TL;
  F3C: TF;
  function dep_0058840C: TI;
  function dep_005882C0(I: Integer): TR;
  function dep_005882D8(A, B: TCo; T: Single): TVec4;
  function dep_0058A9D4: TP;
  function sub_005887E0: TVec4;
end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
implementation
function TCo.dep_0058486C: TVec4; begin end;
function TR.dep_00587600(J: Integer): TI; begin Result := nil; end;
function TS.dep_00872EEC: Word; begin Result := 0; end;
function TS.dep_00872EC8: Word; begin Result := 0; end;
function TS.dep_00872EE0: Word; begin Result := 0; end;
function TL.dep_00585A24: Integer; begin Result := 0; end;
function TL.dep_005859F0(I: Integer): TI; begin Result := nil; end;
function TV005887E0.dep_0058840C: TI; begin Result := nil; end;
function TV005887E0.dep_005882C0(I: Integer): TR; begin Result := nil; end;
function TV005887E0.dep_005882D8(A, B: TCo; T: Single): TVec4; begin end;
function TV005887E0.dep_0058A9D4: TP; begin Result := nil; end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
function TV005887E0.sub_005887E0: TVec4;
var P: TP;
begin
  if dep_0058840C <> nil then
    Result := dep_0058840C.FCo.dep_0058486C
  else if F34 <> nil then
    Result := dep_005882D8(dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0).FCo,
      dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0 + 1).FCo, F34.dep_00872EEC / 60)
  else
    Result := dep_004A21E8(140 / 255, 160 / 255, 180 / 255, 3 / 255);
  P := dep_0058A9D4;
  if P <> nil then
    if (P.F14 >= 0) and (P.F14 < F38.dep_00585A24) then
      Result := dep_004A2DB0(Result, F38.dep_005859F0(P.F14).FCo.dep_0058486C, F3C.F28)
    else
      Result := dep_004A2DB0(Result, dep_005882D8(dep_005882C0(P.FC8 - 1).dep_00587600(P.FD0).FCo,
        dep_005882C0(P.FC8 - 1).dep_00587600(P.FD0 + 1).FCo, P.FD4 / 60), F3C.F28);
end;
end.
