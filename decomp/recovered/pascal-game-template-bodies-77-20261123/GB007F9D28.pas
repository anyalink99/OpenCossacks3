unit GB007F9D28;
interface
type
TF = class(TObject)
  Pad0: array[0..$B4-$4-1] of Byte;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  Pad1: array[0..$F0-$C0-1] of Byte;
  FF0: Integer;
  function dep_0056A5A0: AnsiString;
end;
TC007C3160 = class(TObject)
  Pad0: array[0..$A4-$4-1] of Byte;
  FA4: TF;
  function dep_007C770C: Integer;
  function dep_007C76EC: Integer;
end;
TV007F9D28 = class(TObject)
  Pad0: array[0..$25-$4-1] of Byte;
  F25: Boolean;
  Pad1: array[0..$28-$26-1] of Byte;
  F28: AnsiString;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  function dep_004CC5C8: TObject;
  function sub_007F9D28: Boolean;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TF.dep_0056A5A0: AnsiString; begin end;
function TC007C3160.dep_007C770C: Integer; begin Result := 0; end;
function TC007C3160.dep_007C76EC: Integer; begin Result := 0; end;
function TV007F9D28.dep_004CC5C8: TObject; begin Result := nil; end;
function TV007F9D28.sub_007F9D28: Boolean;
var X: TC007C3160;
begin
  if dep_004CC5C8 is TC007C3160 then
  begin
    X := TC007C3160(dep_004CC5C8);
    Result := (X.dep_007C770C > X.dep_007C76EC) and (not F25 or (X.FA4.FBC = -1))
      and ((F28 = '') or dep_0040BE30(X.FA4.dep_0056A5A0, F28))
      and ((F2C = -1) or (F2C = X.FA4.FF0))
      and ((F30 = -1) or (X.FA4.FB4 >= F30))
      and ((F34 = -1) or (X.FA4.FB4 <= F34));
  end
  else
    Result := False;
end;
end.
