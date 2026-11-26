unit GB006CD054;
interface
type
TRd = class(TObject)
  function dep_0042A020: Integer;
  function dep_00429E48: Extended;
  function dep_0042955C: Boolean;
  procedure dep_004294D4(var Buf; Count: Integer);
  function dep_0042AD70: AnsiString;
end;
TOb = class(TObject)
  function dep_007CCD38(const S: AnsiString; B: Boolean): TOb;
end;
TLb = class(TObject)
  function dep_00828528(I: Integer): TOb;
end;
TLs = class(TObject)
  function dep_0078F998(const A, B: AnsiString): TOb;
end;
TG = class(TObject)
  Pad: array[0..$60-5] of Byte;
  F60: TLs;
  function dep_00710238: TLb;
end;
TC007C3160 = class(TObject) end;
TX = class;
TIt = class(TObject)
  procedure dep_006CC784(R: TRd);
end;
TX = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10, F14: Single;
  F18: Integer;
  F1C: Word;
  F1E: Byte;
  Pad1F: Byte;
  F20: Integer;
  F24, F25: Byte;
  Pad26: Word;
  F28: Integer;
  F2C, F2D, F2E, F2F, F30, F31: Boolean;
  Pad32: Word;
  F34: array[0..11] of Byte;
  F40: array[0..11] of Byte;
  F4C, F50: Single;
  F54, F58: AnsiString;
  F5C, F5D, F5E, F5F: Boolean;
  F60: AnsiString;
  F64: TOb;
  Pad68: array[0..$13C-$68-1] of Byte;
  F13C: Integer;
  procedure dep_004CC978(R: TRd);
  procedure dep_006D2B50;
  function dep_006D2B14: TIt;
  function dep_004CC5C8: TObject;
  procedure dep_006CCD78(B: Boolean);
  procedure sub_006CD054(R: TRd);
end;
var dep_008FC414: ^TG;
implementation
function TRd.dep_0042A020: Integer; begin Result := 0; end;
function TRd.dep_00429E48: Extended; begin Result := 0; end;
function TRd.dep_0042955C: Boolean; begin Result := False; end;
procedure TRd.dep_004294D4(var Buf; Count: Integer); begin end;
function TRd.dep_0042AD70: AnsiString; begin end;
function TOb.dep_007CCD38(const S: AnsiString; B: Boolean): TOb; begin Result := nil; end;
function TLb.dep_00828528(I: Integer): TOb; begin Result := nil; end;
function TLs.dep_0078F998(const A, B: AnsiString): TOb; begin Result := nil; end;
function TG.dep_00710238: TLb; begin Result := nil; end;
procedure TIt.dep_006CC784(R: TRd); begin end;
procedure TX.dep_004CC978(R: TRd); begin end;
procedure TX.dep_006D2B50; begin end;
function TX.dep_006D2B14: TIt; begin Result := nil; end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TX.dep_006CCD78(B: Boolean); begin end;
procedure TX.sub_006CD054(R: TRd);
var V: Integer; B: Boolean; S1, S2: AnsiString; I2: Integer; S3, S4: AnsiString; I, I1: Integer; O: TOb;
begin
  dep_004CC978(R);
  V := R.dep_0042A020;
  F10 := R.dep_00429E48;
  F14 := R.dep_00429E48;
  dep_006D2B50;
  for I := 0 to R.dep_0042A020 - 1 do
    dep_006D2B14.dep_006CC784(R);
  R.dep_004294D4(F1C, 2);
  R.dep_004294D4(F1E, 1);
  F20 := R.dep_0042A020;
  F24 := R.dep_0042A020;
  F25 := R.dep_0042A020;
  F28 := R.dep_0042A020;
  F2C := R.dep_0042955C;
  F2D := R.dep_0042955C;
  F2E := R.dep_0042955C;
  F2F := R.dep_0042955C;
  F30 := R.dep_0042955C;
  F31 := R.dep_0042955C;
  R.dep_004294D4(F34, 12);
  R.dep_004294D4(F40, 12);
  F4C := R.dep_00429E48;
  F50 := R.dep_00429E48;
  F54 := R.dep_0042AD70;
  F58 := R.dep_0042AD70;
  F5C := R.dep_0042955C;
  F5D := R.dep_0042955C;
  F5E := R.dep_0042955C;
  F5F := R.dep_0042955C;
  F60 := R.dep_0042AD70;
  F64 := nil;
  B := R.dep_0042955C;
  I1 := R.dep_0042A020;
  I1 := I1; I1 := I1;
  S1 := R.dep_0042AD70;
  S2 := R.dep_0042AD70;
  I2 := R.dep_0042A020;
  S3 := R.dep_0042AD70;
  S4 := R.dep_0042AD70;
  if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then
  begin
    if B then
    begin
      if I1 > 0 then
        F64 := dep_008FC414^.dep_00710238.dep_00828528(I1)
      else if S2 <> '' then
        F64 := dep_008FC414^.F60.dep_0078F998(S1, S2);
    end
    else
    begin
      if I2 > 0 then
        O := dep_008FC414^.dep_00710238.dep_00828528(I2)
      else if S4 <> '' then
        O := dep_008FC414^.F60.dep_0078F998(S3, S4)
      else
        O := nil;
      if (O <> nil) and (S2 <> '') then
        F64 := O.dep_007CCD38(S2, True);
    end;
  end;
  F13C := 0;
  if V > 0 then
    dep_006CCD78(R.dep_0042955C);
end;
end.
