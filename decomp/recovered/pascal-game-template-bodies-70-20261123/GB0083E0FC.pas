unit GB0083E0FC;
interface
type
TW2 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
end;
TW0 = class(TObject)
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
  function dep_008967B4(const Name: AnsiString; D: Boolean): Boolean;
  function dep_008959F8(const Name: AnsiString): TW2;
end;
TV0083E0FC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Boolean;
  Pad1: array[0..2] of Byte;
  F14: AnsiString;
  Pad2: array[0..3] of Byte;
  F1C: Boolean;
  function dep_0083959C(A: TW0): Boolean;
  procedure dep_0083E2EC(P: TObject);
  procedure dep_0083E2B4(I: Integer; V: Integer);
  function sub_0083E0FC(A: TW0): Boolean;
end;
function dep_0089554C(O: TObject): Integer;
implementation
function dep_0089554C(O: TObject): Integer;
begin Result := 0; end;
function TW2.dep_008959B0: Integer;
begin Result := 0; end;
function TW2.dep_00895D5C(I: Integer): TObject;
begin Result := nil; end;
function TW0.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
begin Result := False; end;
function TW0.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
begin Result := False; end;
function TW0.dep_008967B4(const Name: AnsiString; D: Boolean): Boolean;
begin Result := False; end;
function TW0.dep_008959F8(const Name: AnsiString): TW2;
begin Result := nil; end;
function TV0083E0FC.dep_0083959C(A: TW0): Boolean;
begin Result := False; end;
procedure TV0083E0FC.dep_0083E2EC(P: TObject);
begin end;
procedure TV0083E0FC.dep_0083E2B4(I: Integer; V: Integer);
begin end;
function TV0083E0FC.sub_0083E0FC(A: TW0): Boolean;
var S: AnsiString; B: Boolean; L: TW2; I: Integer;
begin
  Result := False;
  if dep_0083959C(A) then begin
    dep_0083E2EC(nil);
    if A.dep_00895F6C(S, 'LODActorName') then FC := S;
    if A.dep_00895DFC(B, 'RandomMeshName') then F10 := B;
    if A.dep_00895F6C(S, 'DefaultMeshName') then F14 := S;
    F1C := A.dep_008967B4('UseParentTLFToPosition', False);
    L := A.dep_008959F8('UseableMeshes');
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do
        dep_0083E2B4(I, dep_0089554C(L.dep_00895D5C(I)));
    Result := True;
  end;
end;
end.
