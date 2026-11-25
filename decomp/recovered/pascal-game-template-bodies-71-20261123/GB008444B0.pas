unit GB008444B0;
//EXTRA u/GC008444B0.pas
{$G+}
interface
uses GC008444B0;
type
TN = class(TObject)
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  procedure dep_00895F10(var S: Single; const Name: AnsiString);
  procedure dep_00895DFC(var B: Boolean; const Name: AnsiString);
  function dep_008968D4(const Name: AnsiString; const D: TVec4; N: Integer): TVec4;
  function dep_00896BAC(const Name, D: AnsiString): AnsiString;
end;
TW20 = class(TObject)
  procedure dep_004E9A90(const V: TVec4);
end;
TV008444B0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: Single;
  F14: Single;
  F18: Boolean;
  F19: Boolean;
  Pad2: array[0..1] of Byte;
  F1C: Single;
  F20: TW20;
  F24: AnsiString;
  F28: AnsiString;
  function dep_0083959C(X: TN): Boolean;
  function sub_008444B0(X: TN): Boolean;
end;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Default: Integer): Byte;
implementation
function TN.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
procedure TN.dep_00895F10(var S: Single; const Name: AnsiString); begin end;
procedure TN.dep_00895DFC(var B: Boolean; const Name: AnsiString); begin end;
function TN.dep_008968D4(const Name: AnsiString; const D: TVec4; N: Integer): TVec4; begin Result.X := 0; end;
function TN.dep_00896BAC(const Name, D: AnsiString): AnsiString; begin Result := ''; end;
procedure TW20.dep_004E9A90(const V: TVec4); begin end;
function TV008444B0.dep_0083959C(X: TN): Boolean; begin Result := False; end;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Default: Integer): Byte; begin Result := 0; end;
function TV008444B0.sub_008444B0(X: TN): Boolean;
var S: AnsiString;
begin
  Result := False;
  if dep_0083959C(X) then begin
    if X.dep_00895F6C(S, 'SelectionOption') then
      FC := dep_00895358(dep_008F5E14, S, FC);
    X.dep_00895F10(F10, 'SelectionSize');
    X.dep_00895F10(F14, 'SelectionOffsetY');
    X.dep_00895DFC(F18, 'SelectionAutoScale');
    X.dep_00895DFC(F19, 'SelectionTerrainCollide');
    X.dep_00895F10(F1C, 'SelectionWidth');
    F20.dep_004E9A90(X.dep_008968D4('SelectionColor', dep_008F4B04, 4));
    F24 := X.dep_00896BAC('MaterialName', '');
    F28 := X.dep_00896BAC('MaterialLibraryName', '');
    Result := True;
  end;
end;
end.
