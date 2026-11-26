unit GB0070BE60;
interface
type
TIt = class(TObject)
  Pad0: array[0..$C-4-1] of Byte;
  FC: Boolean;
  Pad1: array[0..$14-$D-1] of Byte;
  F14: Integer;
end;
TL = class(TObject)
  function dep_00866CF0: Integer;
  function dep_00866D3C(I: Integer): TIt;
  function dep_00866E6C(I: Integer): TObject;
end;
TOw = class(TObject)
  Pad0: array[0..$1C-4-1] of Byte;
  F1C: TL;
end;
function dep_0070BDD4(A, X: TObject): Integer;
function dep_0051F52C(X: TObject): Boolean;
function sub_0070BE60(A: TObject; O: TOw): Integer;
implementation
function TL.dep_00866CF0: Integer; begin Result := 0; end;
function TL.dep_00866D3C(I: Integer): TIt; begin Result := nil; end;
function TL.dep_00866E6C(I: Integer): TObject; begin Result := nil; end;
function dep_0070BDD4(A, X: TObject): Integer; begin Result := 0; end;
function dep_0051F52C(X: TObject): Boolean; begin Result := False; end;
function sub_0070BE60(A: TObject; O: TOw): Integer;
var I: Integer; It: TIt; X: TObject;
begin
  Result := 0;
  if O.F1C <> nil then
    for I := 0 to O.F1C.dep_00866CF0 - 1 do
    begin
      It := O.F1C.dep_00866D3C(I);
      if It.FC then
      begin
        X := O.F1C.dep_00866E6C(I);
        if X <> nil then
        begin
          It.F14 := dep_0070BDD4(A, X);
          if (It.F14 = -1) and dep_0051F52C(X) then
            It.F14 := -2;
        end;
        Inc(Result);
      end;
    end;
end;
end.
