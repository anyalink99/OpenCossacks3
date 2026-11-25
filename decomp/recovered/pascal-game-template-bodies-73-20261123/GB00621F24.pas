unit GB00621F24;
{$G+}
interface
uses GC00621F24;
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
TX = class(TObject)
  function dep_00828528(N: Integer): TObject;
end;
TV = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TObject;
  F18: Integer;
  procedure dep_004CC5B4(R: TR);
  procedure dep_00622230;
  function dep_004CC5C8: TObject;
  procedure dep_00622194(O: TObject);
  procedure sub_00621F24(R: TR);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TR.dep_0042A020: Integer; begin Result := 0; end;
function TR.dep_0042955C: Boolean; begin Result := False; end;
function TR.dep_0042AD70: AnsiString; begin end;
function TC007C3160.dep_007CCD38(const S: AnsiString; B: Boolean): TObject; begin Result := nil; end;
function TC007C3160.dep_007C7D48: AnsiString; begin end;
function TX.dep_00828528(N: Integer): TObject; begin Result := nil; end;
procedure TV.dep_004CC5B4(R: TR); begin end;
procedure TV.dep_00622230; begin end;
function TV.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TV.dep_00622194(O: TObject); begin end;
procedure TV.sub_00621F24(R: TR);
var B: Boolean; N: Integer; S1, S2: AnsiString; I: Integer; Obj: TObject;
begin
  dep_004CC5B4(R);
  R.dep_0042A020;
  dep_00622230;
  for I := 0 to R.dep_0042A020 - 1 do begin
    Obj := nil;
    B := R.dep_0042955C;
    N := R.dep_0042A020;
    S1 := R.dep_0042AD70;
    S2 := R.dep_0042AD70;
    if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then begin
      if (S1 <> '') and B then Obj := TC007C3160(dep_004CC5C8).dep_007CCD38(S1, True)
      else if dep_0040BE30(S1, TC007C3160(dep_004CC5C8).dep_007C7D48) then Obj := dep_004CC5C8
      else if N > 0 then Obj := TX(dep_008FA508.dep_00710238).dep_00828528(N)
      else if S1 <> '' then Obj := dep_008FA508.F60.dep_0078F998(S2, S1);
    end;
    if Obj <> nil then dep_00622194(Obj);
  end;
  B := R.dep_0042955C;
  N := R.dep_0042A020;
  S1 := R.dep_0042AD70;
  S2 := R.dep_0042AD70;
  if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then begin
    Obj := nil;
    if (S1 <> '') and B then Obj := TC007C3160(dep_004CC5C8).dep_007CCD38(S1, True)
    else if dep_0040BE30(S1, TC007C3160(dep_004CC5C8).dep_007C7D48) then Obj := dep_004CC5C8
    else if N > 0 then Obj := TX(dep_008FA508.dep_00710238).dep_00828528(N)
    else if S1 <> '' then Obj := dep_008FA508.F60.dep_0078F998(S2, S1);
    if Obj <> nil then F14 := Obj else F14 := dep_004CC5C8;
  end else
    F14 := dep_004CC5C8;
  F18 := -1;
end;
end.
