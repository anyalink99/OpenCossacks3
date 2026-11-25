unit GB007319C0;
interface
type
TW2 = class(TObject)
  F4: Single;
  F8: Single;
  FC: Single;
  F10: Single;
end;
TW1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0073199C(I: Integer): TW2;
end;
TV007319C0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW1;
  function sub_007319C0(X, Y, Z: Single): Integer;
end;
implementation
function TW1.dep_0073199C(I: Integer): TW2;
begin Result := nil; end;
function TV007319C0.sub_007319C0(X, Y, Z: Single): Integer;
var Cnt, Target, I: Integer;
begin
  Cnt := 0;
  for I := 0 to F10.FC - 1 do
    if (F10.dep_0073199C(I).F4 <= X) and (F10.dep_0073199C(I).F8 >= Y) and
       (F10.dep_0073199C(I).FC <= Z) and (F10.dep_0073199C(I).F10 >= Z) then Inc(Cnt);
  if Cnt = 0 then begin
    Result := 0;
    Exit;
  end;
  Target := Random(Cnt);
  if Target = 0 then begin
    Result := 0;
    Exit;
  end;
  Cnt := 0;
  for I := 0 to F10.FC - 1 do
    if (F10.dep_0073199C(I).F4 < X) and (F10.dep_0073199C(I).F8 > Y) and
       (F10.dep_0073199C(I).FC < Z) and (F10.dep_0073199C(I).F10 > Z) then begin
      Inc(Cnt);
      if Cnt = Target then begin
        Result := I;
        Exit;
      end;
    end;
  Result := 0;
end;
end.
