//extra GC0084332C
unit GB0084332C;
{$G+}
interface
uses GC0084332C;
type
TR = class(TObject)
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
  procedure dep_008960F4(O: TObject; const Name: AnsiString; X: Integer);
end;
TV0084332C = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Boolean;
  F1C: TObject;
  F20: AnsiString;
  F24: Boolean;
  F28: TObject;
  F2C: Byte;
  F30: AnsiString;
  F34: Boolean;
  function dep_0083959C(R: TR): Boolean;
  function sub_0084332C(R: TR): Boolean;
end;
function dep_00895358(const P: TR0084332C; N: Integer; const S: AnsiString; Def: Integer): Byte;
implementation
function TR.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean; begin Result := False; end;
procedure TR.dep_008960F4(O: TObject; const Name: AnsiString; X: Integer); begin end;
function TV0084332C.dep_0083959C(R: TR): Boolean; begin Result := False; end;
function dep_00895358(const P: TR0084332C; N: Integer; const S: AnsiString; Def: Integer): Byte; begin Result := 0; end;
function TV0084332C.sub_0084332C(R: TR): Boolean;
var S: AnsiString; B: Boolean;
begin
  R := R;
  R := R;
  R := R;
  R := R;
  Result := False;
  if dep_0083959C(R) then begin
    if R.dep_00895F6C(S, 'BaseName') then FC := S;
    if R.dep_00895F6C(S, 'RaceName') then F10 := S;
    if R.dep_00895F6C(S, 'DefaultMeshName') then F14 := S else F14 := '';
    if R.dep_00895DFC(B, 'RandomMeshName') then F18 := B else F18 := False;
    R.dep_008960F4(F1C, 'Mesh', 0);
    if R.dep_00895F6C(S, 'DefaultMaterialName') then F20 := S else F20 := '';
    if R.dep_00895DFC(B, 'RandomMaterialName') then F24 := B else F24 := False;
    R.dep_008960F4(F28, 'Materials', 0);
    if R.dep_00895F6C(S, 'Option') then
      F2C := dep_00895358(dep_008F5E20, 2, S, F2C);
    if R.dep_00895F6C(S, 'StartStateName') then F30 := S;
    if R.dep_00895DFC(B, 'Useable') then F34 := B;
    Result := True;
  end;
end;
end.
