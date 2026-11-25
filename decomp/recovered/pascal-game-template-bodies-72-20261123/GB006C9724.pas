unit GB006C9724;
{$G+}
interface
uses GC006C9724;
type
TWA4 = class(TObject)
  function dep_0056A604: Single;
end;
TOb = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TWA4;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; 
  procedure V14(B: Boolean); virtual;
  procedure dep_007CA310(P: TObject);
end;
TV006C9724 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Pointer;
  F14: Pointer;
  F18: Pointer;
  F1C: Pointer;
  F20: Boolean;
  F21: Boolean;
  F22: Boolean;
  F23: Boolean;
  F24: Boolean;
  F25: Boolean;
  F26: Boolean;
  F27: Boolean;
  F28: Boolean;
  F29: Boolean;
  Pad1: array[0..$2C-$2A-1] of Byte;
  F2C: Single;
  F30: Single;
  Pad2: array[0..$3C-$34-1] of Byte;
  F3C: Single;
  F40: Single;
  function dep_006C9644: Boolean;
  function dep_004CC5C8: TOb;
  procedure sub_006C9724;
end;
implementation
function TWA4.dep_0056A604: Single; begin Result := 0; end;
procedure TOb.V0; begin end;
procedure TOb.V1; begin end;
procedure TOb.V2; begin end;
procedure TOb.V3; begin end;
procedure TOb.V4; begin end;
procedure TOb.V5; begin end;
procedure TOb.V6; begin end;
procedure TOb.V7; begin end;
procedure TOb.V8; begin end;
procedure TOb.V9; begin end;
procedure TOb.V10; begin end;
procedure TOb.V11; begin end;
procedure TOb.V12; begin end;
procedure TOb.V13; begin end;
procedure TOb.V14(B: Boolean); begin end;
procedure TOb.dep_007CA310(P: TObject); begin end;
function TV006C9724.dep_006C9644: Boolean; begin Result := False; end;
function TV006C9724.dep_004CC5C8: TOb; begin Result := nil; end;
procedure TV006C9724.sub_006C9724;
var T: Single; O: TOb;
begin
  if dep_006C9644 then
  begin
    O := dep_004CC5C8;
    T := O.FA4.dep_0056A604;
    if F28 and (F30 > F2C) then
    begin
      if (F10 <> nil) and (T = F2C) then O.dep_007CA310(TObject(F10));
      if (F14 <> nil) and (T = F30) then O.dep_007CA310(TObject(F14));
      if T = F30 then
      begin
        if F20 then F28 := False;
        if F26 then dep_004CC5C8.V14(False);
        if dep_008FA508 <> nil then
        begin
          if F21 then dep_008FA508.dep_00710238.dep_00828728(Self);
          if F22 then dep_008FA508.dep_00710238.dep_00828728(dep_004CC5C8);
        end;
      end;
    end
    else if F29 and (F40 > F3C) then
    begin
      if (F18 <> nil) and (T = F3C) then O.dep_007CA310(TObject(F18));
      if (F1C <> nil) and (T = F40) then O.dep_007CA310(TObject(F1C));
      if T = F40 then
      begin
        if F23 then F29 := False;
        if F27 then dep_004CC5C8.V14(False);
        if dep_008FA508 <> nil then
        begin
          if F24 then dep_008FA508.dep_00710238.dep_00828728(Self);
          if F25 then dep_008FA508.dep_00710238.dep_00828728(dep_004CC5C8);
        end;
      end;
    end;
  end;
end;
end.
