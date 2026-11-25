unit GB0072DB2C;
interface
type
TPair = record X: Integer; S: AnsiString; end;
TPairArr = array of TPair;
TItem = class(TObject)
  F4: Integer;
  F8: TPairArr;
end;
TN = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: AnsiString;
end;
TM = class(TObject)
  function dep_0082E2F4(I: Integer): TN;
end;
TK = class(TObject)
  function dep_00576E34: TM;
end;
TJ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TK;
end;
TH = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TJ;
end;
TV = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$1C-$10-1] of Byte;
  F1C: TH;
  function dep_0072D984(I: Integer): TItem;
  procedure sub_0072DB2C(A, B: Integer; var R1, R2: Integer);
end;
implementation
function TM.dep_0082E2F4(I: Integer): TN; begin Result := nil; end;
function TK.dep_00576E34: TM; begin Result := nil; end;
function TV.dep_0072D984(I: Integer): TItem; begin Result := nil; end;
procedure TV.sub_0072DB2C(A, B: Integer; var R1, R2: Integer);
var P1, P2, BA, BB, Best, BestIdx: Integer; S1, S2: AnsiString; I, J, D: Integer;
begin
  S1 := F1C.F5C.F18.dep_00576E34.dep_0082E2F4(A).F18;
  S2 := F1C.F5C.F18.dep_00576E34.dep_0082E2F4(B).F18;
  BestIdx := -1;
  Best := MaxInt;
  BA := -1;
  BB := -1;
  for I := 0 to FC - 1 do begin
    P1 := -1;
    P2 := -1;
    for J := 0 to dep_0072D984(I).F4 - 1 do begin
      if dep_0072D984(I).F8[J].S = S1 then P1 := J;
      if dep_0072D984(I).F8[J].S = S2 then P2 := J;
    end;
    if (P1 > -1) and (P2 > -1) then
    if Abs(P1 - P2) < Best then begin
      Best := Abs(P1 - P2);
      BA := P1;
      BB := P2;
      BestIdx := I;
    end;
  end;
  if BestIdx > -1 then begin
    D := BA - BB;
    if Abs(D) = 1 then begin
      R1 := -1;
      R2 := -1;
    end else if D = 2 then begin
      R1 := dep_0072D984(BestIdx).F8[(BA + BB) div 2].X;
      R2 := -1;
    end else if BB - BA = 2 then begin
      R1 := -1;
      R2 := dep_0072D984(BestIdx).F8[(BA + BB) div 2].X;
    end else if BA < BB then begin
      R1 := -1;
      R2 := dep_0072D984(BestIdx).F8[BA + 1].X;
    end else begin
      R1 := dep_0072D984(BestIdx).F8[BB + 1].X;
      R2 := -1;
    end;
  end else begin
    R1 := -1;
    R2 := -1;
  end;
end;

end.
