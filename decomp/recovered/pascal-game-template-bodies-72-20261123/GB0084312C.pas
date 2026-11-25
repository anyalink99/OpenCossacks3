unit GB0084312C;
{$G+}
interface
uses GC0084312C;
type
TW0 = class(TObject)
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
  function dep_008960F4(O: TObject; const Name: AnsiString; P: Integer): Boolean;
end;
TV0084312C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Boolean;
  Pad1: array[0..2] of Byte;
  F1C: TObject;
  F20: AnsiString;
  F24: Boolean;
  Pad2: array[0..2] of Byte;
  F28: TObject;
  F2C: Byte;
  Pad3: array[0..2] of Byte;
  F30: AnsiString;
  F34: Boolean;
  function dep_008394E8(A: TW0): Boolean;
  function sub_0084312C(A: TW0): Boolean;
end;
implementation
function TW0.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TW0.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean; begin Result := False; end;
function TW0.dep_008960F4(O: TObject; const Name: AnsiString; P: Integer): Boolean; begin Result := False; end;
function TV0084312C.dep_008394E8(A: TW0): Boolean; begin Result := False; end;
function TV0084312C.sub_0084312C(A: TW0): Boolean;
var S: AnsiString;
begin
  Result := False;
  if dep_008394E8(A) then
  begin
    A.dep_00895F6C(FC, 'BaseName');
    A.dep_00895F6C(F10, 'RaceName');
    A.dep_00895F6C(F14, 'DefaultMeshName');
    A.dep_00895DFC(F18, 'RandomMeshName');
    A.dep_008960F4(F1C, 'Mesh', 0);
    A.dep_00895F6C(F20, 'DefaultMaterialName');
    A.dep_00895DFC(F24, 'RandomMaterialName');
    A.dep_008960F4(F28, 'Materials', 0);
    S := dep_008F5E20[F2C];
    A.dep_00895F6C(S, 'Option');
    A.dep_00895F6C(F30, 'StartStateName');
    A.dep_00895DFC(F34, 'Useable');
    Result := True;
  end;
end;
end.
