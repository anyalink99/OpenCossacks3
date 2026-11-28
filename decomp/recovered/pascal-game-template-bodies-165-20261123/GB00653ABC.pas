unit GB00653ABC;
interface
uses Classes;
type
TD = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  Pad1: array[0..2] of Byte;
  F1C: TStrings;
  F20: TStrings;
  F24: TStrings;
  F28: TStrings;
end;
TE = class(TObject)
  function dep_0083F060(I: Integer): TD;
end;
TF = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TE;
  function dep_00846754(E: TE): Boolean;
end;
TOb = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TF;
  function dep_007C7CD4: Integer;
  function dep_007C749C: Integer;
  function dep_007C7CA4: AnsiString;
end;
TW1 = class(TObject)
  function dep_00706090(A: Integer): TOb;
end;
function dep_00705944: TW1;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function sub_00653ABC(A: Integer): Boolean; stdcall;
implementation
function TE.dep_0083F060(I: Integer): TD; begin Result := nil; end;
function TF.dep_00846754(E: TE): Boolean; begin Result := False; end;
function TOb.dep_007C7CD4: Integer; begin Result := 0; end;
function TOb.dep_007C749C: Integer; begin Result := 0; end;
function TOb.dep_007C7CA4: AnsiString; begin end;
function TW1.dep_00706090(A: Integer): TOb; begin Result := nil; end;
function dep_00705944: TW1; begin Result := nil; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function sub_00653ABC(A: Integer): Boolean; stdcall;
var O: TOb; D: TD;
begin
  Result := False;
  O := dep_00705944.dep_00706090(A);
  if O <> nil then
    if O.FC8.dep_00846754(O.FC8.F24) then
      if O.dep_007C7CD4 >= 0 then
      begin
        D := O.FC8.F24.dep_0083F060(O.dep_007C749C);
        if (D <> nil) and D.F18 and (D.F1C.Count > 0) and (D.F20.Count > 0) and (D.F24.Count > 0) and
          (D.F28.Count > 0) and dep_0040BE30(D.F1C[0], O.dep_007C7CA4) and dep_0040BE30(D.F20[0], O.dep_007C7CA4) and
          dep_0040BE30(D.F24[0], O.dep_007C7CA4) and dep_0040BE30(D.F28[0], O.dep_007C7CA4) then
          Result := True;
      end;
end;
end.
