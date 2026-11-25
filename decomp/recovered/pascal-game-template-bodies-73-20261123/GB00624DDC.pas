unit GB00624DDC;
{$G+}
interface
uses GC00624DDC;
type
TR = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042955C: Boolean;
  function dep_0042AD70: AnsiString;
end;
TC007C3160 = class(TObject)
  function dep_007CCD38(const S: AnsiString; B: Boolean): TObject;
  function dep_007C7D48: AnsiString;
end;
TV = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TObject;
  F18: Integer;
  procedure dep_004CC5B4(R: TR);
  function dep_004CC5C8: TObject;
  procedure dep_006250E8;
  procedure dep_0062504C(O: TObject);
  procedure sub_00624DDC(R: TR);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TR.dep_0042A020: Integer; begin Result := 0; end;
function TR.dep_0042955C: Boolean; begin Result := False; end;
function TR.dep_0042AD70: AnsiString; begin end;
function TC007C3160.dep_007CCD38(const S: AnsiString; B: Boolean): TObject; begin Result := nil; end;
function TC007C3160.dep_007C7D48: AnsiString; begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TV.dep_004CC5B4(R: TR); begin end;
function TV.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TV.dep_006250E8; begin end;
procedure TV.dep_0062504C(O: TObject); begin end;
procedure TV.sub_00624DDC(R: TR);
var B: Boolean; N: Integer; S1, S2: AnsiString; I: Integer; O: TObject;
begin
  dep_004CC5B4(R);
  R.dep_0042A020;
  dep_006250E8;
  for I := 0 to R.dep_0042A020 - 1 do begin
    O := nil;
    B := R.dep_0042955C;
    N := R.dep_0042A020;
    S1 := R.dep_0042AD70;
    S2 := R.dep_0042AD70;
    if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then begin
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
    end;
    if O <> nil then dep_0062504C(O);
  end;
  B := R.dep_0042955C;
  N := R.dep_0042A020;
  S1 := R.dep_0042AD70;
  S2 := R.dep_0042AD70;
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
end;

end.
