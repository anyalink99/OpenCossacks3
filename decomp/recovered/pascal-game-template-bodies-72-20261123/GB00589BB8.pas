unit GB00589BB8;
interface
type
TI = class(TObject)
  Pad0: array[0..$3A-5] of Byte;
  F3A: Word;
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
TV00589BB8 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TS;
  F38: TL;
  F3C: TF;
  function dep_0058840C: TI;
  function dep_005882C0(I: Integer): TR;
  function dep_0058A9D4: TP;
  function sub_00589BB8: Single;
end;
function dep_004A2B6C(A, B, T: Single): Single;
implementation
function TR.dep_00587600(J: Integer): TI; begin Result := nil; end;
function TS.dep_00872EEC: Word; begin Result := 0; end;
function TS.dep_00872EC8: Word; begin Result := 0; end;
function TS.dep_00872EE0: Word; begin Result := 0; end;
function TL.dep_00585A24: Integer; begin Result := 0; end;
function TL.dep_005859F0(I: Integer): TI; begin Result := nil; end;
function TV00589BB8.dep_0058840C: TI; begin Result := nil; end;
function TV00589BB8.dep_005882C0(I: Integer): TR; begin Result := nil; end;
function TV00589BB8.dep_0058A9D4: TP; begin Result := nil; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function TV00589BB8.sub_00589BB8: Single;
var P: TP;
begin
  if dep_0058840C <> nil then
    Result := dep_0058840C.F3A
  else if F34 <> nil then
    Result := dep_004A2B6C(dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0).F3A,
      dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0 + 1).F3A, F34.dep_00872EEC / 60)
  else
    Result := 50;
  P := dep_0058A9D4;
  if P <> nil then
    if (P.F14 >= 0) and (P.F14 < F38.dep_00585A24) then
      Result := dep_004A2B6C(Result, F38.dep_005859F0(P.F14).F3A, F3C.F28)
    else
      Result := dep_004A2B6C(Result, dep_004A2B6C(dep_005882C0(P.FC8 - 1).dep_00587600(P.FD0).F3A,
        dep_005882C0(P.FC8 - 1).dep_00587600(P.FD0 + 1).F3A, P.FD4 / 60), F3C.F28);
end;
end.
