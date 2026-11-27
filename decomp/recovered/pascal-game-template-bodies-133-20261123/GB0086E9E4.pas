unit GB0086E9E4;
//SYM TX.sub_0086E9E4
interface
type
TX = class;
TR = class(TObject)
  Pad: array[4..$43] of Byte; F44: Integer;
  constructor dep_0086E4B8(AOwner: TX);
  procedure dep_0086E550(const S: AnsiString);
end;
TRC = class of TR;
TRA = array[0..10000] of TR; PRA = ^TRA;
TPA = array[0..10000] of PRA; PPA = ^TPA;
TX = class(TObject)
  F4: PPA;
  function dep_0086EB38(const S: AnsiString): TR;
  function dep_0086E910: TR;
  function dep_0086EB58(const S: AnsiString): Integer;
  function sub_0086E9E4(const A, B: AnsiString): TR;
end;
var dep_0086DBE0: TRC;
function dep_0040BE30(const A, B: AnsiString): Boolean;
procedure dep_0086E588(R: TR; const A, B: AnsiString);
implementation
constructor TR.dep_0086E4B8(AOwner: TX); begin end;
procedure TR.dep_0086E550(const S: AnsiString); begin end;
procedure dep_0086E588(R: TR; const A, B: AnsiString); begin end;
function TX.dep_0086EB38(const S: AnsiString): TR; begin Result := nil; end;
function TX.dep_0086E910: TR; begin Result := nil; end;
function TX.dep_0086EB58(const S: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0086E9E4(const A, B: AnsiString): TR;
var R: TR; I, J: Integer;
begin
  Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self;
  R := R; R := R; R := R; R := R; R := R; R := R;
  J := J; J := J; J := J; J := J;
  I := I; I := I; I := I;
  if (A = '') or dep_0040BE30(B, A) then
  begin
    R := dep_0086EB38(B);
    if R = nil then
    begin
      R := dep_0086E910;
      R.dep_0086E550(B);
    end;
  end
  else
  begin
    I := dep_0086EB58(A);
    J := dep_0086EB58(B);
    if I < 0 then
    begin
      R := dep_0086E910;
      R.dep_0086E550(A);
      I := R.F44;
    end;
    if J < 0 then
    begin
      R := dep_0086E910;
      R.dep_0086E550(B);
      J := R.F44;
    end;
    if F4^[I]^[J] = nil then
    begin
      R := dep_0086DBE0.dep_0086E4B8(Self);
      F4^[I]^[J] := R;
      R.F44 := J;
      dep_0086E588(TR(Integer(R) * 1), A, B);
    end;
    R := F4^[I]^[J];
  end;
  Result := R;
end;
end.
