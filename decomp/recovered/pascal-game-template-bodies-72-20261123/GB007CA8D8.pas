unit GB007CA8D8;
{$G+}
interface
uses GC007CA8D8;
type
TSL = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function Get(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function Count: Integer; virtual;
  procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual;
  procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual;
  procedure V14; virtual; procedure V15; virtual; procedure V16; virtual; procedure V17; virtual;
  procedure V18; virtual; procedure V19; virtual; procedure V20; virtual;
  function IndexOf(const S: AnsiString): Integer; virtual;
end;
TD = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  F1C: TSL;
  F20: TSL;
  F24: TSL;
  F28: TSL;
end;
TW24 = class(TObject)
  function dep_0083F060(I: Integer): TD;
end;
TWC8 = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TW24;
  function dep_00846754(P: TW24): Boolean;
end;
TV007CA8D8 = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TWC8;
  function dep_007C7CD4: Integer;
  function dep_007C749C: Integer;
  function dep_007C7CA4: AnsiString;
  procedure dep_007C7CBC(const S: AnsiString);
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TV007CA8D8;
  procedure sub_007CA8D8;
end;
implementation
procedure TSL.V0; begin end; procedure TSL.V1; begin end; procedure TSL.V2; begin end;
function TSL.Get(I: Integer): AnsiString; begin Result := ''; end;
procedure TSL.V4; begin end;
function TSL.Count: Integer; begin Result := 0; end;
procedure TSL.V6; begin end; procedure TSL.V7; begin end; procedure TSL.V8; begin end; procedure TSL.V9; begin end;
procedure TSL.V10; begin end; procedure TSL.V11; begin end; procedure TSL.V12; begin end; procedure TSL.V13; begin end;
procedure TSL.V14; begin end; procedure TSL.V15; begin end; procedure TSL.V16; begin end; procedure TSL.V17; begin end;
procedure TSL.V18; begin end; procedure TSL.V19; begin end; procedure TSL.V20; begin end;
function TSL.IndexOf(const S: AnsiString): Integer; begin Result := 0; end;
function TW24.dep_0083F060(I: Integer): TD; begin Result := nil; end;
function TWC8.dep_00846754(P: TW24): Boolean; begin Result := False; end;
function TV007CA8D8.dep_007C7CD4: Integer; begin Result := 0; end;
function TV007CA8D8.dep_007C749C: Integer; begin Result := 0; end;
function TV007CA8D8.dep_007C7CA4: AnsiString; begin Result := ''; end;
procedure TV007CA8D8.dep_007C7CBC(const S: AnsiString); begin end;
function TV007CA8D8.dep_004C9D90: Integer; begin Result := 0; end;
function TV007CA8D8.dep_004C9D70(I: Integer): TV007CA8D8; begin Result := nil; end;
procedure TV007CA8D8.sub_007CA8D8;
var L: TSL; D: TD; Idx: Integer;
begin
  if FC8.dep_00846754(FC8.F24) then
    if dep_007C7CD4 >= 0 then
    begin
      D := FC8.F24.dep_0083F060(dep_007C749C);
      if (D <> nil) and D.F18 then
      begin
        Idx := D.F1C.IndexOf(dep_007C7CA4);
        if Idx = -1 then Idx := D.F20.IndexOf(dep_007C7CA4);
        if Idx = -1 then Idx := D.F24.IndexOf(dep_007C7CA4);
        if Idx = -1 then Idx := D.F28.IndexOf(dep_007C7CA4);
        if Idx >= 0 then
        begin
          if dep_008FA508.F5C.F18.F18 = 0 then L := D.F1C
          else if dep_008FA508.F5C.F18.F18 = 1 then L := D.F20
          else if dep_008FA508.F5C.F18.F18 = 2 then L := D.F24
          else if dep_008FA508.F5C.F18.F18 = 3 then L := D.F28;
          if (L <> nil) and (Idx < L.Count) then
            dep_007C7CBC(L.Get(Idx));
        end;
      end;
      for Idx := 1 to dep_004C9D90 - 1 do
        dep_004C9D70(Idx).sub_007CA8D8;
    end;
end;
end.
