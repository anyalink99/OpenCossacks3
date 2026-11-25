unit GB004E9E70;
interface
type
TB16 = record R, G, B, A: Single; end;
TWR = class(TObject)
  function dep_0089667C(var B: TB16; const Name: AnsiString; N: Integer): Boolean;
  function dep_00895E58(var C: Integer; const Name: AnsiString): Boolean;
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
end;
TWM = class(TObject)
  procedure dep_004E9A90(const B: TB16);
end;
TV004E9E70 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TWM;
  F1C: TWM;
  F20: TWM;
  F24: TWM;
  F28: Byte;
  procedure dep_004EA064(C: Byte);
  procedure dep_004EA058(M: Integer);
  function sub_004E9E70(A: TWR): Boolean;
end;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Def: Integer): Integer;
var
  dep_008F5A6C: array[0..2] of AnsiString;
implementation
function TWR.dep_0089667C(var B: TB16; const Name: AnsiString; N: Integer): Boolean; begin Result := False; end;
function TWR.dep_00895E58(var C: Integer; const Name: AnsiString): Boolean; begin Result := False; end;
function TWR.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
procedure TWM.dep_004E9A90(const B: TB16); begin end;
procedure TV004E9E70.dep_004EA064(C: Byte); begin end;
procedure TV004E9E70.dep_004EA058(M: Integer); begin end;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TV004E9E70.sub_004E9E70(A: TWR): Boolean;
var S: AnsiString; C: Integer; B: TB16;
begin
  Result := False;
  if A <> nil then begin
    if A.dep_0089667C(B, 'Ambient', 4) then F18.dep_004E9A90(B);
    if A.dep_0089667C(B, 'Diffuse', 4) then F1C.dep_004E9A90(B);
    if A.dep_0089667C(B, 'Emission', 4) then F24.dep_004E9A90(B);
    if A.dep_0089667C(B, 'Specular', 4) then F20.dep_004E9A90(B);
    if A.dep_00895E58(C, 'Shininess') then dep_004EA064(C);
    S := '';
    A.dep_00895F6C(S, 'PolygonMode');
    dep_004EA058(dep_00895358(dep_008F5A6C, S, F28));
    Result := True;
  end;
end;
end.
