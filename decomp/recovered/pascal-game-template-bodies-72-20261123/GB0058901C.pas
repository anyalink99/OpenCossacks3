unit GB0058901C;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TQ = class(TObject)
  function dep_0058486C: TVec4;
end;
TO20 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TQ;
end;
TK = class(TObject)
  function dep_00587600(I: Integer): TO20;
end;
TSeq = class(TObject)
  function dep_00872EEC: Word;
  function dep_00872EC8: Word;
  function dep_00872EE0: Word;
end;
TOb = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  Pad1: array[0..$C8-$18-1] of Byte;
  FC8: Integer;
  Pad2: array[0..$D0-$CC-1] of Byte;
  FD0: Integer;
  FD4: Integer;
end;
TL = class(TObject)
  function dep_00585A24: Integer;
  function dep_005859F0(I: Integer): TO20;
end;
TF = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Single;
end;
TV0058901C = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TSeq;
  F38: TL;
  F3C: TF;
  function dep_0058840C: TO20;
  function dep_005882C0(I: Integer): TK;
  function dep_005882D8(A, B: TQ; T: Single): TVec4;
  function dep_0058A9D4: TOb;
  function sub_0058901C: TVec4;
end;
function dep_004A21E8(A, B, C, D: Single): TVec4;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4;
implementation
function TQ.dep_0058486C: TVec4; begin end;
function TK.dep_00587600(I: Integer): TO20; begin Result := nil; end;
function TSeq.dep_00872EEC: Word; begin Result := 0; end;
function TSeq.dep_00872EC8: Word; begin Result := 0; end;
function TSeq.dep_00872EE0: Word; begin Result := 0; end;
function TL.dep_00585A24: Integer; begin Result := 0; end;
function TL.dep_005859F0(I: Integer): TO20; begin Result := nil; end;
function TV0058901C.dep_0058840C: TO20; begin Result := nil; end;
function TV0058901C.dep_005882C0(I: Integer): TK; begin Result := nil; end;
function TV0058901C.dep_005882D8(A, B: TQ; T: Single): TVec4; begin end;
function TV0058901C.dep_0058A9D4: TOb; begin Result := nil; end;
function dep_004A21E8(A, B, C, D: Single): TVec4; begin end;
function dep_004A2DB0(const A, B: TVec4; T: Single): TVec4; begin end;
function TV0058901C.sub_0058901C: TVec4;
var L: TSeq; O: TOb;
begin
  if dep_0058840C <> nil then
    Result := dep_0058840C.F20.dep_0058486C
  else
  begin
    L := F34;
    if L <> nil then
      Result := dep_005882D8(dep_005882C0(L.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0).F20,
        dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0 + 1).F20,
        F34.dep_00872EEC / 60)
    else
      Result := dep_004A21E8(1, 1, 1, 1);
  end;
  O := dep_0058A9D4;
  if O <> nil then
  begin
    if (O.F14 >= 0) and (O.F14 < F38.dep_00585A24) then
      Result := dep_004A2DB0(Result, F38.dep_005859F0(O.F14).F20.dep_0058486C, F3C.F28)
    else
      Result := dep_004A2DB0(Result, dep_005882D8(dep_005882C0(O.FC8 - 1).dep_00587600(O.FD0).F20,
        dep_005882C0(O.FC8 - 1).dep_00587600(O.FD0 + 1).F20, O.FD4 / 60), F3C.F28);
  end;
end;
end.
