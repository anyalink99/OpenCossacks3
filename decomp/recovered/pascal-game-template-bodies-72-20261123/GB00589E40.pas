unit GB00589E40;
interface
type
TO20 = class(TObject)
  Pad0: array[0..$3E-5] of Byte;
  F3E: Word;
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
TV00589E40 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TSeq;
  F38: TL;
  F3C: TF;
  function dep_0058840C: TO20;
  function dep_005882C0(I: Integer): TK;
  function dep_0058A9D4: TOb;
  function sub_00589E40: Single;
end;
function dep_004A2B6C(A, B, T: Single): Single;
implementation
function TK.dep_00587600(I: Integer): TO20; begin Result := nil; end;
function TSeq.dep_00872EEC: Word; begin Result := 0; end;
function TSeq.dep_00872EC8: Word; begin Result := 0; end;
function TSeq.dep_00872EE0: Word; begin Result := 0; end;
function TL.dep_00585A24: Integer; begin Result := 0; end;
function TL.dep_005859F0(I: Integer): TO20; begin Result := nil; end;
function TV00589E40.dep_0058840C: TO20; begin Result := nil; end;
function TV00589E40.dep_005882C0(I: Integer): TK; begin Result := nil; end;
function TV00589E40.dep_0058A9D4: TOb; begin Result := nil; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function TV00589E40.sub_00589E40: Single;
var L: TSeq; O: TOb;
begin
  if dep_0058840C <> nil then
    Result := dep_0058840C.F3E
  else
  begin
    L := F34;
    if L <> nil then
      Result := dep_004A2B6C(dep_005882C0(L.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0).F3E,
        dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0 + 1).F3E,
        F34.dep_00872EEC / 60)
    else
      Result := 20;
  end;
  O := dep_0058A9D4;
  if O <> nil then
  begin
    if (O.F14 >= 0) and (O.F14 < F38.dep_00585A24) then
      Result := dep_004A2B6C(Result, F38.dep_005859F0(O.F14).F3E, F3C.F28)
    else
      Result := dep_004A2B6C(Result, dep_004A2B6C(dep_005882C0(O.FC8 - 1).dep_00587600(O.FD0).F3E,
        dep_005882C0(O.FC8 - 1).dep_00587600(O.FD0 + 1).F3E, O.FD4 / 60), F3C.F28);
  end;
end;
end.
