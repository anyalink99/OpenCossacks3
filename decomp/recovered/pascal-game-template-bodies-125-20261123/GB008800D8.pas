unit GB008800D8;
interface
{$G+}
uses GC008800D8;
type
TC007C3160 = class(TObject)
  function dep_007CCD38(const S: AnsiString; F: Boolean): Pointer;
end;
TRd = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042AD70: AnsiString;
  function dep_0042955C: Boolean;
  function dep_00429E48: Extended;
end;
TSub = class(TObject)
  procedure dep_008909D0(R: TRd);
end;
TSub2 = class(TObject)
  procedure dep_004E9B14(R: TRd);
end;
TO2 = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: Pointer;
  function dep_0075F3C0: Byte;
end;
TM1 = class(TObject)
  function dep_00828528(N: Integer): Pointer;
end;
TM2 = class(TObject)
  function dep_0078F998(const A, B: AnsiString): Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: Pointer;
  F14: TSub;
  F18: Pointer;
  F1C: TSub;
  F20, F24, F28, F2C: Single;
  F30, F34, F38: TSub2;
  F3C, F3D, F3E, F3F: Boolean;
  Pad1: array[$40..$47] of Byte;
  F48, F49: Byte;
  Pad2: array[$4A..$4B] of Byte;
  F4C: AnsiString;
  procedure dep_004CC978(R: TRd);
  function dep_004CC5C8: TObject;
  procedure dep_0088047C(P: Pointer);
  procedure sub_008800D8(R: TRd);
end;
function dep_0076046C(G: TGa; const S: AnsiString): TO2;
implementation
function TC007C3160.dep_007CCD38(const S: AnsiString; F: Boolean): Pointer; begin end;
function TRd.dep_0042A020: Integer; begin end;
function TRd.dep_0042AD70: AnsiString; begin end;
function TRd.dep_0042955C: Boolean; begin end;
function TRd.dep_00429E48: Extended; begin end;
procedure TSub.dep_008909D0(R: TRd); begin end;
procedure TSub2.dep_004E9B14(R: TRd); begin end;
function TO2.dep_0075F3C0: Byte; begin end;
function TM1.dep_00828528(N: Integer): Pointer; begin end;
function TM2.dep_0078F998(const A, B: AnsiString): Pointer; begin end;
procedure TX.dep_004CC978(R: TRd); begin end;
function TX.dep_004CC5C8: TObject; begin end;
procedure TX.dep_0088047C(P: Pointer); begin end;
function dep_0076046C(G: TGa; const S: AnsiString): TO2; begin end;
function dep_00710238(G: TGb): TM1; begin end;
type TGbX = class(TObject) Pad0: array[0..$60-$4-1] of Byte; F60: TM2; end;
procedure TX.sub_008800D8(R: TRd);
var S1: AnsiString; B: Boolean; S2, S3: AnsiString; O: TO2; N: Integer;
begin
  dep_004CC978(R);
  R.dep_0042A020;
  S1 := R.dep_0042AD70;
  if (S1 <> '') and (dep_004CC5C8 <> nil) and (dep_008F4D4C <> nil) then
  begin
    O := dep_0076046C(dep_008F4D4C, S1);
    if (O <> nil) and (O.F10 <> nil) and (O.F10 <> F10) and (O.dep_0075F3C0 = 4) then
      dep_0088047C(O.F10);
  end;
  B := R.dep_0042955C;
  N := R.dep_0042A020;
  S2 := R.dep_0042AD70;
  S3 := R.dep_0042AD70;
  if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then
  begin
    if (S2 <> '') and (B <> False) then
      F18 := TC007C3160(dep_004CC5C8).dep_007CCD38(S2, True)
    else if N > 0 then
      F18 := dep_00710238(dep_008FA508).dep_00828528(N)
    else if S2 <> '' then
      F18 := TGbX(dep_008FA508).F60.dep_0078F998(S3, S2)
    else
      F18 := nil;
  end
  else
    F18 := nil;
  F14.dep_008909D0(R);
  F1C.dep_008909D0(R);
  F20 := R.dep_00429E48;
  F24 := R.dep_00429E48;
  F28 := R.dep_00429E48;
  F2C := R.dep_00429E48;
  F30.dep_004E9B14(R);
  F34.dep_004E9B14(R);
  F38.dep_004E9B14(R);
  F3C := R.dep_0042955C;
  F3D := R.dep_0042955C;
  F3E := R.dep_0042955C;
  F3F := R.dep_0042955C;
  F4C := R.dep_0042AD70;
  F48 := R.dep_0042A020;
  F49 := R.dep_0042A020;
end;
end.
