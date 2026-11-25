unit GB0079F564;
interface
type
TVec = record X, Y, Z: Single; end;
TE = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  Pad1: array[0..187] of Byte;
  FDC: Single;
  Pad2: array[0..7] of Byte;
  FE8: TVec;
end;
TL = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TE;
  procedure dep_0079AF04(I, J: Integer);
end;
TV0079F564 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TVec;
  F34: TL;
  procedure sub_0079F564(const X: TVec);
end;
procedure dep_0050E688(const A, B: TVec; const X: TVec; var R: TVec);
function dep_004A3910(const A, B: TVec): Single;
implementation
function TL.dep_0079AF6C: Integer; begin Result := 0; end;
function TL.dep_0079AF38(I: Integer): TE; begin Result := nil; end;
procedure TL.dep_0079AF04(I, J: Integer); begin end;
procedure dep_0050E688(const A, B: TVec; const X: TVec; var R: TVec); begin end;
function dep_004A3910(const A, B: TVec): Single; begin Result := 0; end;
procedure TV0079F564.sub_0079F564(const X: TVec);
var T: TVec; I: Integer; E: TE;
begin
  for I := 0 to F34.dep_0079AF6C - 1 do begin
    E := F34.dep_0079AF38(I);
    dep_0050E688(E.FE8, F28, X, T);
    E.FDC := dep_004A3910(T, F28);
  end;
  I := 0;
  while I < F34.dep_0079AF6C - 1 do begin
    if F34.dep_0079AF38(I).FDC > F34.dep_0079AF38(I + 1).FDC then begin
      F34.dep_0079AF04(I, I + 1);
      Dec(I, 2);
    end;
    Inc(I);
    if I < 0 then I := 0;
  end;
  I := 0;
  while I < F34.dep_0079AF6C - 1 do begin
    if (F34.dep_0079AF38(I).F1C = 1) and (F34.dep_0079AF38(I + 1).F1C <> 1) then begin
      F34.dep_0079AF04(I, I + 1);
      Dec(I, 2);
    end;
    Inc(I);
    if I < 0 then I := 0;
  end;
end;
end.
