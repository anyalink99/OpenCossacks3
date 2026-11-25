unit GB006256F4;
{$G+}
interface
uses GC006256F4;
type
TNode = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008959F8(const Name: AnsiString): TNode;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TNode;
end;
TGO = class(TObject)
  function dep_007CCD38(const S: AnsiString; B: Boolean): TObject;
  function dep_007C7D48: AnsiString;
end;
TC007C3160 = class(TGO)
end;
TV = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..7] of Byte;
  F14: TObject;
  F18: Integer;
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C(const S: AnsiString); virtual;
  procedure dep_006250E8;
  function dep_004CC5C8: TGO;
  procedure dep_0062504C(X: TObject);
  function sub_006256F4(A: TNode): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TNode.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TNode.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TNode.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TNode.dep_008959F8(const Name: AnsiString): TNode; begin Result := nil; end;
function TNode.dep_008959B0: Integer; begin Result := 0; end;
function TNode.dep_00895D5C(I: Integer): TNode; begin Result := nil; end;
function TGO.dep_007CCD38(const S: AnsiString; B: Boolean): TObject; begin Result := nil; end;
function TGO.dep_007C7D48: AnsiString; begin end;
procedure TV.V00; begin end;
procedure TV.V04; begin end;
procedure TV.V08; begin end;
procedure TV.V0C(const S: AnsiString); begin end;
procedure TV.dep_006250E8; begin end;
function TV.dep_004CC5C8: TGO; begin Result := nil; end;
procedure TV.dep_0062504C(X: TObject); begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TV.sub_006256F4(A: TNode): Boolean;
var B: Boolean; I, N: Integer; L: TNode; Sb, Sa: AnsiString; W: TNode; X: TObject;
begin
  Result := False;
  if A <> nil then
  begin
    V0C(A.dep_00896BAC('Name', F8));
    dep_006250E8;
    L := A.dep_008959F8('Objects');
    if (L <> nil) and (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then
      for I := 0 to L.dep_008959B0 - 1 do
      begin
        W := L.dep_00895D5C(I);
        X := nil;
        B := W.dep_008967B4('IsChild', False);
        N := W.dep_00896A8C('UniqId', 0);
        Sa := W.dep_00896BAC('CustomName', '');
        Sb := W.dep_00896BAC('PlayerName', '');
        if (Sa <> '') and B then
          X := dep_004CC5C8.dep_007CCD38(Sa, True)
        else if dep_0040BE30(Sa, dep_004CC5C8.dep_007C7D48) then
          X := dep_004CC5C8
        else if N > 0 then
          X := dep_008FA508.dep_00710238.dep_00828528(N)
        else if Sa <> '' then
          X := dep_008FA508.F60.dep_0078F998(Sb, Sa);
        if X <> nil then dep_0062504C(X);
      end;
    B := A.dep_008967B4('TLFObjectChild', False);
    N := A.dep_00896A8C('TLFObjectID', 0);
    Sa := A.dep_00896BAC('TLFObjectCustom', '');
    Sb := A.dep_00896BAC('TLFObjectPlayer', '');
    if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then
    begin
      X := nil;
      if (Sa <> '') and B then
        X := dep_004CC5C8.dep_007CCD38(Sa, True)
      else if dep_0040BE30(Sa, dep_004CC5C8.dep_007C7D48) then
        X := dep_004CC5C8
      else if N > 0 then
        X := dep_008FA508.dep_00710238.dep_00828528(N)
      else if Sa <> '' then
        X := dep_008FA508.F60.dep_0078F998(Sb, Sa);
      if X <> nil then F14 := X else F14 := dep_004CC5C8;
    end
    else
      F14 := dep_004CC5C8;
    F18 := -1;
    Result := True;
  end;
end;
end.
