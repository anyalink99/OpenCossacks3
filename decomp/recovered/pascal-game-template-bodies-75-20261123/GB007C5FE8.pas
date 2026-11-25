unit GB007C5FE8;
{$G+}
interface
uses GC007C5FE8;
type
TN = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
end;
TOb = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26(N: TN); virtual;
  procedure V27; virtual;
  procedure V28; virtual;
end;
TC004C66AC = class(TObject)
end;
TF = class(TObject)
  function dep_004C4A80(C: TClass): TOb;
end;
TL = class(TObject)
  constructor dep_00404544;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(I: Integer): AnsiString; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
  procedure dep_004270C4(const S: AnsiString);
end;
TLC = class of TL;
TV = class;
TA = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
  Pad1: array[0..$18-$14-1] of Byte;
  F18: AnsiString;
  F1C: TN;
  F20: AnsiString;
  F24: TN;
  Pad2: array[0..$2C-$28-1] of Byte;
  F2C: TN;
  F30: TN;
  Pad3: array[0..$38-$34-1] of Byte;
  F38: AnsiString;
  procedure dep_00841568(V: TV);
end;
TV = class(TObject)
  function dep_004CC3E4: TF;
  function dep_004CC430: TF;
  procedure sub_007C5FE8(A: TA);
end;
var dep_004229D8: TLC;
function dep_0040C138(const S: AnsiString): AnsiString;
function dep_004C4254(const S: AnsiString): TClass;
implementation
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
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
procedure TOb.V14; begin end;
procedure TOb.V15; begin end;
procedure TOb.V16; begin end;
procedure TOb.V17; begin end;
procedure TOb.V18; begin end;
procedure TOb.V19; begin end;
procedure TOb.V20; begin end;
procedure TOb.V21; begin end;
procedure TOb.V22; begin end;
procedure TOb.V23; begin end;
procedure TOb.V24; begin end;
procedure TOb.V25; begin end;
procedure TOb.V26(N: TN); begin end;
procedure TOb.V27; begin end;
procedure TOb.V28; begin end;
function TF.dep_004C4A80(C: TClass): TOb; begin Result := nil; end;
constructor TL.dep_00404544; begin end;
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
function TL.V3(I: Integer): AnsiString; begin end;
procedure TL.V4; begin end;
function TL.V5: Integer; begin Result := 0; end;
procedure TL.dep_004270C4(const S: AnsiString); begin end;
procedure TA.dep_00841568(V: TV); begin end;
function TV.dep_004CC3E4: TF; begin Result := nil; end;
function TV.dep_004CC430: TF; begin Result := nil; end;
function dep_0040C138(const S: AnsiString): AnsiString; begin end;
function dep_004C4254(const S: AnsiString): TClass; begin Result := nil; end;
procedure TV.sub_007C5FE8(A: TA);
var I: Integer; L: TL; C: TClass; O: TOb;
begin
  if Length(dep_0040C138(A.F10)) > 0 then begin
    L := dep_004229D8.dep_00404544;
    L.dep_004270C4(A.F10);
    for I := 0 to L.V5 - 1 do
      if Length(L.V3(I)) > 0 then
        dep_008FA508.F50.F90.dep_00761BF8(Self, L.V3(I), L.V3(I));
    L.Free;
  end;
  if Length(dep_0040C138(A.F18)) > 0 then begin
    C := dep_004C4254(A.F18);
    if (C <> nil) and C.InheritsFrom(TC004C66AC) then begin
      O := dep_004CC3E4.dep_004C4A80(C);
      if O <> nil then begin
        O.V28;
        if A.F1C.dep_008959B0 > 0 then O.V26(A.F1C);
      end;
    end;
  end;
  if Length(dep_0040C138(A.F20)) > 0 then begin
    C := dep_004C4254(A.F20);
    if (C <> nil) and C.InheritsFrom(TC004C66AC) then begin
      O := dep_004CC430.dep_004C4A80(C);
      if O <> nil then begin
        O.V28;
        if A.F24.dep_008959B0 > 0 then O.V26(A.F24);
      end;
    end;
  end;
  if (A.F2C <> nil) and (A.F2C.dep_008959B0 > 0) then
    for I := 0 to A.F2C.dep_008959B0 - 1 do begin
      C := dep_004C4254(A.F2C.dep_00895D5C(I).dep_00896BAC('ClassName', ''));
      if (C <> nil) and C.InheritsFrom(TC004C66AC) then begin
        O := dep_004CC430.dep_004C4A80(C);
        if O <> nil then begin
          O.V28;
          if A.F2C.dep_00895D5C(I).dep_008959B0 > 0 then O.V26(A.F2C.dep_00895D5C(I));
        end;
      end;
    end;
  if (A.F30 <> nil) and (A.F30.dep_008959B0 > 0) then
    for I := 0 to A.F30.dep_008959B0 - 1 do begin
      C := dep_004C4254(A.F30.dep_00895D5C(I).dep_00896BAC('ClassName', ''));
      if (C <> nil) and C.InheritsFrom(TC004C66AC) then begin
        O := dep_004CC3E4.dep_004C4A80(C);
        if O <> nil then begin
          O.V28;
          if A.F30.dep_00895D5C(I).dep_008959B0 > 0 then O.V26(A.F30.dep_00895D5C(I));
        end;
      end;
    end;
  if Length(dep_0040C138(A.F38)) > 0 then A.dep_00841568(Self);
end;
end.
