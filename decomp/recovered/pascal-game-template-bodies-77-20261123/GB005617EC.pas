unit GB005617EC;
{$G+}
interface
uses GC005617EC;
type
TR = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TR;
  function dep_00895F10(var F: Single; const Name: AnsiString): Boolean;
  function dep_00895E58(var I: Integer; const Name: AnsiString): Boolean;
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
end;
TItem = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: Integer;
  F6C, F6D: Boolean;
  F70, F74, F78, F7C: Integer;
  F80: AnsiString;
  Pad1: Byte;
  F85: Byte;
  procedure dep_00560BD8(X: Single);
  procedure dep_00560C00(Y: Single);
  procedure dep_0056119C(const S: AnsiString);
end;
TV = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  function dep_005623E0(X, Y: Single): TItem;
  function dep_005622B0: TItem;
  function sub_005617EC(A: TR): Boolean;
end;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Def: Integer): Byte;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
function TR.dep_008959B0: Integer; begin Result := 0; end;
function TR.dep_00895D5C(I: Integer): TR; begin Result := nil; end;
function TR.dep_00895F10(var F: Single; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895E58(var I: Integer; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean; begin Result := False; end;
procedure TItem.dep_00560BD8(X: Single); begin end;
procedure TItem.dep_00560C00(Y: Single); begin end;
procedure TItem.dep_0056119C(const S: AnsiString); begin end;
function TV.dep_005623E0(X, Y: Single): TItem; begin Result := nil; end;
function TV.dep_005622B0: TItem; begin Result := nil; end;
function dep_00895358(const Names: array of AnsiString; const S: AnsiString; Def: Integer): Byte; begin Result := 0; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function TV.sub_005617EC(A: TR): Boolean;
var
  Item: TItem;
  N: TR;
  S: AnsiString;
  X: Single;
  Y: Single;
  I: Integer;
  V1: Integer;
  V4: Integer;
  V3: Integer;
  V2: Integer;
  V5: Integer;
  B1: Boolean;
  B2: Boolean;
begin Item := Item;
  Result := False;
  if A <> nil then begin
    for I := 0 to A.dep_008959B0 - 1 do begin
      N := A.dep_00895D5C(I);
      X := 0;
      Y := 0;
      if N.dep_00895F10(X, 'DistanceMin') and N.dep_00895F10(Y, 'DistanceMax') then begin
        Item := dep_005623E0(X, Y);
        if Item = nil then begin
          Item := dep_005622B0;
          Item.dep_00560BD8(X);
          Item.dep_00560C00(Y);
        end;
        V1 := 1;
        N.dep_00895E58(V1, 'ScaleFrames');
        Item.F68 := V1;
        S := '';
        N.dep_00895F6C(S, 'FrameInterpolation');
        Item.F85 := dep_00895358(dep_008F5DF4, S, Item.F85);
        B1 := False;
        N.dep_00895DFC(B1, 'TangentSpace');
        Item.F6C := B1;
        B2 := False;
        N.dep_00895DFC(B2, 'TangentSpaceFake');
        Item.F6D := B2;
        V2 := 1;
        N.dep_00895E58(V2, 'BinormalsTexCoordIndex');
        Item.F70 := V2;
        V3 := 2;
        N.dep_00895E58(V3, 'TangentsTexCoordIndex');
        Item.F74 := V3;
        V4 := 4;
        N.dep_00895E58(V4, 'WeightsTexCoordIndex');
        Item.F78 := V4;
        V5 := 5;
        N.dep_00895E58(V5, 'MatIndicesTexCoordIndex');
        Item.F7C := V5;
        S := '';
        N.dep_00895F6C(S, 'TangentSpaceFileName');
        Item.F80 := S;
        S := '';
        N.dep_00895F6C(S, 'MeshObjects.LoadFromFile');
        if dep_004C3618(S) then Item.dep_0056119C(S);
      end;
    end;
    F18 := False;
    Result := True;
  end;
end;
end.
