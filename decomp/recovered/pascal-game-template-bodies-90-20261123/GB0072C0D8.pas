unit GB0072C0D8;
interface
type
TI = class(TObject)
  Pad: array[0..$F-4] of Byte;
  F10: Single;
end;
TL = class(TObject)
  Pad: array[0..$7] of Byte;
  FC: Integer;
  function dep_007298E0(I: Integer): TI;
end;
TX = class(TObject)
  function dep_0072D314(N: Integer): Integer;
  function dep_0072D2B8: Single;
  function sub_0072C0D8(P: TL): TI;
end;
implementation
function TL.dep_007298E0(I: Integer): TI; begin Result := nil; end;
function TX.dep_0072D314(N: Integer): Integer; begin Result := 0; end;
function TX.dep_0072D2B8: Single; begin Result := 0; end;
function TX.sub_0072C0D8(P: TL): TI;
var I: Integer; T, S: Single;
begin
  S := 0;
  for I := 0 to P.FC - 1 do
    S := P.dep_007298E0(I).F10 + S;
  if S = 0 then
    Result := P.dep_007298E0(dep_0072D314(P.FC))
  else
  begin
    T := dep_0072D2B8 * S;
    S := 0;
    for I := 0 to P.FC - 1 do
    begin
      S := P.dep_007298E0(I).F10 + S;
      if S >= T then Break;
    end;
    Result := P.dep_007298E0(I);
  end;
end;
end.
