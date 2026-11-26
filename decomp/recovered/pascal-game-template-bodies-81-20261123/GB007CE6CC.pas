unit GB007CE6CC;
interface
type
TOb = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
  Pad1: array[0..$16C-$AC-1] of Byte;
  F16C: Integer;
  function dep_007CE3C0: Integer;
  function dep_007CE3CC(I: Integer): TOb;
  function dep_007CC714(O: TOb): Byte;
  function sub_007CE6CC: Integer;
end;
function dep_0078EB78(A, B: Integer): Boolean;
implementation
function TX.dep_007CE3C0: Integer; begin Result := 0; end;
function TX.dep_007CE3CC(I: Integer): TOb; begin Result := nil; end;
function TX.dep_007CC714(O: TOb): Byte; begin Result := 0; end;
function dep_0078EB78(A, B: Integer): Boolean; begin Result := False; end;
function TX.sub_007CE6CC: Integer;
var I: Integer; O: TOb;
begin
  if F16C < 0 then begin
    F16C := 0;
    for I := 0 to dep_007CE3C0 - 1 do begin
      O := dep_007CE3CC(I);
      if ((FA8 = O.FA8) or dep_0078EB78(FA8, O.FA8)) and (dep_007CC714(O) = 2) then
        Inc(F16C);
    end;
  end;
  Result := F16C;
end;
end.
