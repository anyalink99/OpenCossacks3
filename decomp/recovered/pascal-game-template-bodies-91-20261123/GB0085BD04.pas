unit GB0085BD04;
interface
type
TRc = record X, Y: Integer; end;
TPr = ^TRc;
TPArr = array[0..0] of TPr;
PPArr = ^TPArr;
TV0085BD04 = class(TObject)
  F4: Integer;
  F8: PPArr;
  FC: Integer;
  function dep_0085BC44(const A, B: TRc; W1, W2: Integer): Boolean;
  procedure dep_0089DF80(I: Integer; A: TPr);
  procedure sub_0085BD04(A: TPr; W1: Word; W2: Word);
end;
implementation
function TV0085BD04.dep_0085BC44(const A, B: TRc; W1, W2: Integer): Boolean; begin Result := False; end;
procedure TV0085BD04.dep_0089DF80(I: Integer; A: TPr); begin end;
procedure TV0085BD04.sub_0085BD04(A: TPr; W1: Word; W2: Word);
var Step, I, K: Integer;
begin
  Step := FC div 2;
  I := FC div 2 + FC mod 2;
  while Step > 0 do
  begin
    if dep_0085BC44(A^, F8[I]^, W1, W2) then
      Dec(I, Step)
    else
      Inc(I, Step);
    if I < 0 then I := 0;
    if I > FC - 1 then I := FC - 1;
    if Step > 1 then
      Step := Step div 2 + Step mod 2
    else
      Step := 0;
  end;
  if I < 0 then I := 0;
  if I > FC - 1 then I := FC - 1;
  if I < FC then
  begin
    K := W1;
    if not dep_0085BC44(A^, F8[I]^, K, W2) then
      Inc(I)
    else if (I > 0) and dep_0085BC44(A^, F8[I - 1]^, K, W2) then
      Dec(I);
  end;
  if I < 0 then I := 0;
  if I > FC then I := FC;
  dep_0089DF80(I, A);
end;
end.
