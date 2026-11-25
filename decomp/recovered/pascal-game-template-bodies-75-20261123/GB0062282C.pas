unit GB0062282C;
{$G+}
interface
uses GC0062282C;
type
TN = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TC007C3160 = class(TObject)
  function dep_007CCD38(const S: AnsiString; B: Boolean): TObject;
  function dep_007C7D48: AnsiString;
end;
TV = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: AnsiString;
  Pad1: array[0..$14-$C-1] of Byte;
  F14: TObject;
  F18: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  procedure dep_00622230;
  function dep_004CC5C8: TObject;
  procedure dep_00622194(O: TObject);
  function sub_0062282C(A: TN): Boolean;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TN.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TC007C3160.dep_007CCD38(const S: AnsiString; B: Boolean): TObject; begin Result := nil; end;
function TC007C3160.dep_007C7D48: AnsiString; begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3(const S: AnsiString); begin end;
procedure TV.dep_00622230; begin end;
function TV.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TV.dep_00622194(O: TObject); begin end;
function TV.sub_0062282C(A: TN): Boolean;
var B: Boolean; I, N: Integer; L: TN; S2, S1: AnsiString; W: TN; O: TObject;
begin
  Result := False;
  if A <> nil then begin
    V3(A.dep_00896BAC('Name', F8));
    dep_00622230;
    L := A.dep_008959F8('Objects');
    if (L <> nil) and (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then
      for I := 0 to L.dep_008959B0 - 1 do begin
        W := L.dep_00895D5C(I);
        O := nil;
        B := W.dep_008967B4('IsChild', False);
        N := W.dep_00896A8C('UniqId', 0);
        S1 := W.dep_00896BAC('CustomName', '');
        S2 := W.dep_00896BAC('PlayerName', '');
{$B+}
        if (S1 <> '') and B then
{$B-}
          O := TC007C3160(dep_004CC5C8).dep_007CCD38(S1, True)
        else if dep_0040BE30(S1, TC007C3160(dep_004CC5C8).dep_007C7D48) then
          O := dep_004CC5C8
        else if N > 0 then
          O := dep_008FA508.dep_00710238.dep_00828528(N)
        else if S1 <> '' then
          O := dep_008FA508.F60.dep_0078F998(S2, S1);
        if O <> nil then dep_00622194(O);
      end;
    B := A.dep_008967B4('TLFObjectChild', False);
    N := A.dep_00896A8C('TLFObjectID', 0);
    S1 := A.dep_00896BAC('TLFObjectCustom', '');
    S2 := A.dep_00896BAC('TLFObjectPlayer', '');
    if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then begin
      O := nil;
{$B+}
      if (S1 <> '') and B then
{$B-}
        O := TC007C3160(dep_004CC5C8).dep_007CCD38(S1, True)
      else if dep_0040BE30(S1, TC007C3160(dep_004CC5C8).dep_007C7D48) then
        O := dep_004CC5C8
      else if N > 0 then
        O := dep_008FA508.dep_00710238.dep_00828528(N)
      else if S1 <> '' then
        O := dep_008FA508.F60.dep_0078F998(S2, S1);
      if O <> nil then F14 := O else F14 := dep_004CC5C8;
    end else
      F14 := dep_004CC5C8;
    F18 := -1;
    Result := True;
  end;
end;
end.
