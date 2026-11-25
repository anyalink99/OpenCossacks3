unit GB0085A2A0;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13, e14, e15);
TES = set of TE;
TNode = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008959F8(const Name: AnsiString): TNode;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TNode;
  function dep_00895594: TObject;
end;
TU = class(TObject)
  procedure dep_00859640(N: TNode);
end;
TV = class(TObject)
  Pad0: array[0..3] of Byte;
  F8, FC: AnsiString;
  F10: TES;
  Pad1: array[0..$20-$12-1] of Byte;
  F20, F24: AnsiString;
  F28, F29: Boolean;
  Pad2: array[0..1] of Byte;
  F2C: Integer;
  F30: Boolean;
  procedure dep_00859D2C;
  procedure dep_00859E7C(O: TObject);
  function dep_00859DE4: TU;
  procedure sub_0085A2A0(A: TNode);
end;
function dep_004C3618(const S: AnsiString): Boolean;
function dep_0089A764(const S: AnsiString): AnsiString;
var dep_008FAC28, dep_008FAC2C, dep_008FAC30, dep_008FAC34, dep_008FAC38, dep_008FAC3C, dep_008FAC40, dep_008FAC44, dep_008FAC48, dep_008FAC4C, dep_008FAC50: Pointer;
implementation
function TNode.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TNode.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TNode.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TNode.dep_008959F8(const Name: AnsiString): TNode; begin Result := nil; end;
function TNode.dep_008959B0: Integer; begin Result := 0; end;
function TNode.dep_00895D5C(I: Integer): TNode; begin Result := nil; end;
function TNode.dep_00895594: TObject; begin Result := nil; end;
procedure TU.dep_00859640(N: TNode); begin end;
procedure TV.dep_00859D2C; begin end;
procedure TV.dep_00859E7C(O: TObject); begin end;
function TV.dep_00859DE4: TU; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function dep_0089A764(const S: AnsiString): AnsiString; begin end;
procedure TV.sub_0085A2A0(A: TNode);
var I: Integer; L: TNode;
begin
  if A <> nil then
  begin
    dep_00859D2C;
    F20 := A.dep_00896BAC('vertex', '');
    F24 := A.dep_00896BAC('fragment', '');
    F28 := A.dep_008967B4('tangentSpace', False);
    F29 := A.dep_008967B4('boneMatrices', False);
    F2C := A.dep_00896A8C('boneMatricesCount', 0);
    if dep_004C3618(F20) then F8 := dep_0089A764(F20);
    if dep_004C3618(F24) then FC := dep_0089A764(F24);
    if A.dep_008967B4(AnsiString(dep_008FAC28), False) then F10 := F10 + [e0];
    if A.dep_008967B4(AnsiString(dep_008FAC2C), False) then F10 := F10 + [e1];
    if A.dep_008967B4(AnsiString(dep_008FAC30), False) then F10 := F10 + [e2];
    if A.dep_008967B4(AnsiString(dep_008FAC34), False) then F10 := F10 + [e3];
    if A.dep_008967B4(AnsiString(dep_008FAC38), False) then F10 := F10 + [e4];
    if A.dep_008967B4(AnsiString(dep_008FAC3C), False) then F10 := F10 + [e5];
    if A.dep_008967B4(AnsiString(dep_008FAC40), False) then F10 := F10 + [e6];
    if A.dep_008967B4(AnsiString(dep_008FAC44), False) then F10 := F10 + [e7];
    if A.dep_008967B4(AnsiString(dep_008FAC48), False) then F10 := F10 + [e8];
    if A.dep_008967B4(AnsiString(dep_008FAC4C), False) then F10 := F10 + [e9];
    if A.dep_008967B4(AnsiString(dep_008FAC50), False) then F10 := F10 + [e10];
    F30 := A.dep_008967B4('decal', False);
    L := A.dep_008959F8('usedtexlevels');
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do
        dep_00859E7C(L.dep_00895D5C(I).dep_00895594);
    L := A.dep_008959F8('uniforms');
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do
        dep_00859DE4.dep_00859640(L.dep_00895D5C(I));
  end;
end;
end.
