unit GB00899F88;
interface
type
TN = class;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TN;
end;
TN = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  Pad1: array[0..3] of Byte;
  F14: AnsiString;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
  function dep_00895B5C(const S: AnsiString): TN;
  function sub_00899F88(P: AnsiString): TN;
end;
function dep_0040C138(const S: AnsiString): AnsiString;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_0089AF80(const S: AnsiString; C: Char): Boolean;
function dep_0089B208(const S: AnsiString; var N1, N2: AnsiString): Integer;
implementation
function TL.dep_0089DF30(I: Integer): TN; begin Result := nil; end;
function TN.dep_0089909C: Integer; begin Result := 0; end;
function TN.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function TN.dep_00895B5C(const S: AnsiString): TN; begin Result := nil; end;
function dep_0040C138(const S: AnsiString): AnsiString; begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_0089AF80(const S: AnsiString; C: Char): Boolean; begin Result := False; end;
function dep_0089B208(const S: AnsiString; var N1, N2: AnsiString): Integer; begin Result := 0; end;
function TN.sub_00899F88(P: AnsiString): TN;
var Dot: Integer; A, B, S: AnsiString; Idx: Integer; N1, N2: AnsiString; Len, I: Integer; R: TN;
begin
  R := nil;
  Len := Len;
  R := R;
  R := R;
  R := R;
  R := R;
  Self := Self;
  Self := Self;
  S := P;
  Len := Length(S);
  if Len > 1 then
    if (S[1] in [#9, ' ']) or (S[Len] in [#9, ' ']) then begin
      S := dep_0040C138(S);
      Len := Length(S);
    end;
  Dot := Pos('.', S);
  if Dot > 0 then begin
    A := Copy(S, 1, Dot - 1);
    B := Copy(S, Dot + 1, Len - Dot);
  end else begin
    A := S;
    B := '';
  end;
  if dep_0089AF80(A, '[') and dep_0089AF80(A, ']') then begin
    Idx := dep_0089B208(A, N1, N2);
    A := N1;
    if (A = '') and (Idx >= 0) and (dep_0089909C > Idx) then
      R := dep_008990A4(Idx);
  end else
    Idx := -1;
  if R = nil then
    for I := 0 to dep_0089909C - 1 do
      if dep_0040BE30(dep_008990A4(I).F14, A) then begin
        R := dep_008990A4(I);
        if (Idx >= 0) and (R.FC.FC > Idx) then
          R := R.FC.dep_0089DF30(Idx);
        Break;
      end;
  if R <> nil then begin
    if B <> '' then R := R.dep_00895B5C(B);
  end else
    R := nil;
  Result := R;
end;
end.
