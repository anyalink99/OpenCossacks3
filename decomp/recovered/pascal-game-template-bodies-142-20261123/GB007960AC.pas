unit GB007960AC;
interface
type
TVec = record X, Y, Z: Single; end;
TItem = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: TVec;
  function dep_00791F04(A: Integer): Single;
  function dep_00791F28: Single;
end;
TItems = class(TObject)
  function dep_0079AF38(I: Integer): TItem;
end;
TL007960AC = class(TObject)
  F4: Single;
  Pad0: array[0..$20-9] of Byte;
  F20: TItems;
  F24: TVec;
  F30: TVec;
  F3C: Single;
  F40: TVec;
  F4C: TVec;
  function dep_007970D8(Item: TItem; const A, B: TVec; Eps: Single; var C: TVec): Byte;
  function sub_007960AC(N: Integer; var Moved: Boolean): Boolean;
end;
function dep_004A29D0(const A, B: TVec): Single;
function dep_004A2504(const A, B: TVec): TVec;
function dep_004A2338(const A, B: TVec): TVec;
function dep_004A368C(const A: TVec; S: Single): TVec;
function dep_0050E688(const A, B, C: TVec): TVec;
function dep_005103E0(const A, B: TVec): Single;
implementation
function dep_004A29D0(const A, B: TVec): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec): TVec; begin Result.X := 0; end;
function dep_004A2338(const A, B: TVec): TVec; begin Result.X := 0; end;
function dep_004A368C(const A: TVec; S: Single): TVec; begin Result.X := 0; end;
function dep_0050E688(const A, B, C: TVec): TVec; begin Result.X := 0; end;
function dep_005103E0(const A, B: TVec): Single; begin Result := 0; end;
function TItem.dep_00791F04(A: Integer): Single; begin Result := 0; end;
function TItem.dep_00791F28: Single; begin Result := 0; end;
function TItems.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
function TL007960AC.dep_007970D8(Item: TItem; const A, B: TVec; Eps: Single; var C: TVec): Byte; begin Result := 0; end;
function TL007960AC.sub_007960AC(N: Integer; var Moved: Boolean): Boolean;
var
  L8, LC: Single;
  I: Integer;
  D14: Single;
  P, Q, Best: TVec;
  Item, Other: TItem;
  R: Byte;
begin
  Result := False;
  Moved := False;
  if N > 0 then
  begin
    Item := F20.dep_0079AF38(N - 1);
    L8 := Item.dep_00791F04(0) / 2 + F4;
    P := dep_004A2338(Item.FE8, dep_004A368C(F40, L8));
  end
  else
    P := F24;
  Item := F20.dep_0079AF38(N);
  L8 := Item.dep_00791F04(0);
  P := dep_004A2338(P, dep_004A368C(F40, L8 / 2));
  Q := P;
  R := dep_007970D8(Item, P, F40, 0.001, P);
  D14 := dep_005103E0(P, Q);
  if (R = 1) and (dep_004A29D0(F40, dep_004A2504(P, F24)) < 1E-6) then
    Exit;
  if (R = 1) or (D14 > F3C) then
  if N > 0 then
  begin
    Moved := True;
    Best := F24;
    if N > 0 then
      for I := 0 to N - 1 do
      begin
        Other := F20.dep_0079AF38(I);
        if False then Self := nil;
        LC := Other.dep_00791F28 + F4;
        P := dep_004A2338(Other.FE8, dep_004A368C(F4C, LC));
        if dep_004A29D0(F4C, dep_004A2504(P, Best)) > 0 then
          Best := P;
      end;
    P := dep_0050E688(Best, F24, F4C);
    P := dep_004A2338(P, dep_004A368C(F40, L8 / 2));
    Q := P;
    R := dep_007970D8(Item, P, F40, 0.001, P);
    D14 := dep_005103E0(P, Q);
    if (R = 1) or (D14 > F3C) then
      Exit;
  end;
  Item.FE8 := P;
  Result := True;
end;
end.
