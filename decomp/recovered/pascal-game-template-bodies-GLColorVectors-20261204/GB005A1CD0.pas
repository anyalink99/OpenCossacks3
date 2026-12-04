unit GB005A1CD0;
{$G+}
interface
uses GC005A1CD0;
type
TWR = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_008968D4(const Name: AnsiString; const Def: TC4; N: Integer): TC4;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
end;
TV005A1CD0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: TC4;
  F3C: Boolean;
  function sub_005A1CD0(A: TWR): Boolean;
end;
implementation
function TWR.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TWR.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TWR.dep_008968D4(const Name: AnsiString; const Def: TC4; N: Integer): TC4; begin end;
function TWR.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TV005A1CD0.sub_005A1CD0(A: TWR): Boolean;
begin
  Result := False;
  if A <> nil then begin
    FC := A.dep_00896BAC('Name', '<noname>');
    F10 := A.dep_00896B1C('LeftTop.X', 0);
    F14 := A.dep_00896B1C('LeftTop.Y', 0);
    F18 := A.dep_00896B1C('RightBottom.X', 0);
    F1C := A.dep_00896B1C('RightBottom.Y', 0);
    F20 := A.dep_00896B1C('Width', 2);
    F24 := A.dep_00896B1C('Height', 2);
    F28 := A.dep_00896B1C('CriticalScale', 0);
    F2C := A.dep_008968D4('CriticalColor', clrTransparent, 4);
    F3C := A.dep_008967B4('NoZoom', False);
    Result := True;
  end;
end;
end.
