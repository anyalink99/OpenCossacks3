unit GB0088CCA0;
interface
type
{$A1}
TIt = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: Single;
  F18: Single;
  F1C: Single;
  Pad1: array[0..$25-$20-1] of Byte;
  F25: Boolean;
  Pad2: array[0..$28-$26-1] of Byte;
  F28: Single;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0088C214(I: Integer): TIt;
end;
TX = class(TObject)
  Pad0: array[0..$88-$4-1] of Byte;
  F88: TL;
  function sub_0088CCA0(var A: Single; var R: Single): Boolean;
end;
{$A8}
function dep_004A2B6C(A, B, T: Single): Single;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_0088C214(I: Integer): TIt; begin Result := nil; end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := 0; end;
function TX.sub_0088CCA0(var A: Single; var R: Single): Boolean;
var
  I: Integer;
  T: Single;
  N, Idx: Integer;
  It, It2: TIt;
  L: TL;
begin
  L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L; L := L;
  N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N; N := N;
  Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self;
  Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx; Idx := Idx;
  L := F88;
  begin
    N := L.dep_00425DDC - 1;
    if N < 0 then
    begin
      Result := False;
      Exit;
    end;
    if N > 0 then
    begin
      Idx := -1;
      for I := 0 to N do
        if L.dep_0088C214(I).F14 < A then
          Idx := I;
      if Idx < N then
        Inc(Idx);
    end
    else
      Idx := 0;
  end;
  case Idx of
    0:
      begin
        It := F88.dep_0088C214(Idx);
        Result := It.F25;
        if Result then
        begin
          T := A * It.F18;
          R := dep_004A2B6C(1, It.F28, T);
        end;
      end;
  else
    It := F88.dep_0088C214(Idx);
    It2 := F88.dep_0088C214(Idx - 1);
    Result := It.F25 or It2.F25;
    if Result then
    begin
      T := (A - It2.F14) * It2.F1C;
      R := dep_004A2B6C(It2.F28, It.F28, T);
    end;
  end;
end;
end.
