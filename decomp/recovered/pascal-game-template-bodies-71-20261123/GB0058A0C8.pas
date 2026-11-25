unit GB0058A0C8;
interface
type
TWR = class(TObject)
  Pad0: array[0..$43] of Byte;
  F48: Single;
end;
TWK = class(TObject)
  function dep_00587600(I: Integer): TWR;
end;
TW34 = class(TObject)
  function dep_00872EC8: Word;
  function dep_00872EE0: Word;
  function dep_00872EEC: Word;
end;
TW38 = class(TObject)
  function dep_00585A24: Integer;
  function dep_005859F0(I: Integer): TWR;
end;
TW3C = class(TObject)
  Pad0: array[0..$23] of Byte;
  F28: Single;
end;
TWO = class(TObject)
  Pad0: array[0..$F] of Byte;
  F14: Integer;
  Pad1: array[0..$AF] of Byte;
  FC8: Integer;
  Pad2: array[0..3] of Byte;
  FD0: Integer;
  FD4: Integer;
end;
TV0058A0C8 = class(TObject)
  Pad0: array[0..$2F] of Byte;
  F34: TW34;
  F38: TW38;
  F3C: TW3C;
  function dep_0058840C: TWR;
  function dep_005882C0(I: Integer): TWK;
  function dep_0058A9D4: TWO;
  function sub_0058A0C8: Single;
end;
function dep_004A2B6C(A, B, T: Single): Single;
implementation
function TWK.dep_00587600(I: Integer): TWR; begin Result := nil; end;
function TW34.dep_00872EC8: Word; begin Result := 0; end;
function TW34.dep_00872EE0: Word; begin Result := 0; end;
function TW34.dep_00872EEC: Word; begin Result := 0; end;
function TW38.dep_00585A24: Integer; begin Result := 0; end;
function TW38.dep_005859F0(I: Integer): TWR; begin Result := nil; end;
function TV0058A0C8.dep_0058840C: TWR; begin Result := nil; end;
function TV0058A0C8.dep_005882C0(I: Integer): TWK; begin Result := nil; end;
function TV0058A0C8.dep_0058A9D4: TWO; begin Result := nil; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function TV0058A0C8.sub_0058A0C8: Single;
var T: TW34; O: TWO;
begin
  if dep_0058840C <> nil then Result := dep_0058840C.F48
  else begin
    T := F34;
    if T <> nil then
      Result := dep_004A2B6C(dep_005882C0(T.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0).F48,
        dep_005882C0(F34.dep_00872EC8 - 1).dep_00587600(F34.dep_00872EE0 + 1).F48,
        F34.dep_00872EEC / 60)
    else Result := 0.8;
  end;
  O := dep_0058A9D4;
  if O <> nil then
    if (O.F14 >= 0) and (O.F14 < F38.dep_00585A24) then
      Result := dep_004A2B6C(Result, F38.dep_005859F0(O.F14).F48, F3C.F28)
    else
      Result := dep_004A2B6C(Result, dep_004A2B6C(dep_005882C0(O.FC8 - 1).dep_00587600(O.FD0).F48,
        dep_005882C0(O.FC8 - 1).dep_00587600(O.FD0 + 1).F48, O.FD4 / 60), F3C.F28);
end;
end.
