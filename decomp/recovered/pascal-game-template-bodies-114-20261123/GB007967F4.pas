unit GB007967F4;
interface
type
TVec = record X, Y, Z: Single; end;
TItem = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: Single;
  Pad1: array[0..$E4-$8C-1] of Byte;
  FE4: Integer;
  FE8: TVec;
  function dep_00791F04(A: Integer): Single;
  function dep_00791EA4: Boolean;
end;
TItems = class(TObject)
  function dep_0079AF38(I: Integer): TItem;
end;
TL007967F4 = class(TObject)
  F4: Single;
  Pad0: array[0..$20-9] of Byte;
  F20: TItems;
  F24: TVec;
  F30: TVec;
  Pad1: array[0..3] of Byte;
  F40: TVec;
  function dep_00796FE4(Item: TItem; const A, B, C: TVec; var D: TVec): Boolean;
  procedure sub_007967F4(A, B: Integer);
end;
function dep_004A29D0(const A, B: TVec): Single;
function dep_004A2504(const A, B: TVec): TVec;
function dep_004A2338(const A, B: TVec): TVec;
function dep_004A31FC(const A: TVec): Single;
function dep_004A368C(const A: TVec; S: Single): TVec;
function dep_0050E688(const A, B, C: TVec): TVec;
implementation
function dep_004A29D0(const A, B: TVec): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec): TVec; begin Result.X := 0; end;
function dep_004A2338(const A, B: TVec): TVec; begin Result.X := 0; end;
function dep_004A31FC(const A: TVec): Single; begin Result := 0; end;
function dep_004A368C(const A: TVec; S: Single): TVec; begin Result.X := 0; end;
function dep_0050E688(const A, B, C: TVec): TVec; begin Result.X := 0; end;
function TItem.dep_00791F04(A: Integer): Single; begin Result := 0; end;
function TItem.dep_00791EA4: Boolean; begin Result := False; end;
function TItems.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
function TL007967F4.dep_00796FE4(Item: TItem; const A, B, C: TVec; var D: TVec): Boolean; begin Result := False; end;
procedure TL007967F4.sub_007967F4(A, B: Integer);
var
  Item: TItem;
  I, J: Integer;
  Sum, Len, Rest: Single;
  Flag: Boolean;
  W: Single;
  P, D: TVec;
  Other: TItem;
  K, N: Integer;
begin
  Self := Self; Self := Self; Self := Self;
  for I := A to B do begin
    Item := F20.dep_0079AF38(I);
    if dep_004A29D0(dep_004A2504(F30, F24), dep_004A2504(F30, Item.FE8)) < 0 then Continue;
    Flag := True;
    for J := I + 1 to B do begin
      Other := F20.dep_0079AF38(J);
      if dep_00796FE4(Item, Item.FE8, Other.FE8, F40, D) then begin
        Flag := False;
        Break;
      end;
    end;
    if Flag then begin
      D := dep_0050E688(Item.FE8, F24, F40);
      D := dep_004A2504(Item.FE8, D);
      dep_00796FE4(Item, Item.FE8, dep_004A2338(F30, D), F40, D);
      J := B;
    end else
      Dec(J);
    Sum := 0;
    for K := I to J do begin
      Other := F20.dep_0079AF38(K);
      Sum := Sum + Other.dep_00791F04(0);
    end;
    Sum := Sum + (J - I) * F4;
    Len := dep_004A31FC(dep_004A2504(D, Item.FE8));
    Rest := Len - Sum;
    if Rest <= 0 then Continue;
    Flag := True;
    while Flag do begin
      Flag := False;
      for K := I to J do begin
        Other := F20.dep_0079AF38(K);
        if (Rest + 1E-6 >= Other.F88) and Other.dep_00791EA4 then begin
          Inc(Other.FE4);
          Flag := True;
          Rest := Rest - Other.F88;
        end;
      end;
    end;
    if J > I then begin
      Rest := Rest / (J - I) + F4;
      W := Item.dep_00791F04(0) / 2 + F20.dep_0079AF38(I + 1).dep_00791F04(0) / 2;
      N := I + 1;
      P := dep_004A2338(Item.FE8, dep_004A368C(F40, W + Rest));
      for K := N to J do begin
        Other := F20.dep_0079AF38(K);
        Other.FE8 := P;
        if K < B then
          W := Other.dep_00791F04(0) / 2 + F20.dep_0079AF38(K + 1).dep_00791F04(0) / 2;
        P := dep_004A2338(P, dep_004A368C(F40, W + Rest));
      end;
    end;
  end;
end;
end.
