unit GB00796BD8;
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
TL00796BD8 = class(TObject)
  F4: Single;
  Pad0: array[0..$20-9] of Byte;
  F20: TItems;
  F24: TVec;
  F30: TVec;
  Pad1: array[0..3] of Byte;
  F40: TVec;
  function dep_007970D8(Item: TItem; const P, Dir: TVec; Eps: Single; var Q: TVec): Boolean;
  function sub_00796BD8(A, B, I: Integer): Byte;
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
function TL00796BD8.dep_007970D8(Item: TItem; const P, Dir: TVec; Eps: Single; var Q: TVec): Boolean; begin Result := False; end;
function TL00796BD8.sub_00796BD8(A, B, I: Integer): Byte;
var
  W: Single;
  Flag: Boolean;
  Old, P, Q: TVec;
  Item: TItem;
begin
  Result := 3;
  if I > B then Exit;
  if I > A then begin
    Item := F20.dep_0079AF38(I - 1);
    W := Item.dep_00791F04(0) / 2 + F4;
    P := dep_004A2338(Item.FE8, dep_004A368C(F40, W));
    W := F20.dep_0079AF38(I).dep_00791F04(0) / 2;
    P := dep_004A2338(P, dep_004A368C(F40, W));
  end else
    P := F20.dep_0079AF38(I).FE8;
  Item := F20.dep_0079AF38(I);
  W := Item.dep_00791F04(0);
  dep_007970D8(Item, P, F40, 0.001, P);
  if dep_004A29D0(F40, dep_004A2504(dep_004A2338(P, dep_004A368C(F40, W / 2)), F30)) > 0 then begin
    Result := 1;
    Exit;
  end;
  Old := Item.FE8;
  Flag := Item.dep_00791EA4;
  if Flag then begin
    W := Item.dep_00791F04(1);
    P := dep_004A2338(P, dep_004A368C(F40, Item.F88 / 2));
    if dep_007970D8(Item, P, F40, 0.001, Q) then begin
      if I > A then P := Q else Flag := False;
    end else
      Flag := True;
    if dep_004A29D0(F40, dep_004A2504(dep_004A2338(Q, dep_004A368C(F40, W / 2)), F30)) > 0 then begin
      Result := 1;
      Exit;
    end;
    if Flag then Inc(Item.FE4);
  end;
  Item.FE8 := P;
  Result := sub_00796BD8(A, B, I + 1);
  if Result = 0 then Exit;
  if Result = 3 then begin
    if Item.dep_00791EA4 then
      if I = A then begin
        if Flag then Result := 0;
      end else
        Result := 0;
  end else if Result = 1 then begin
    if Flag then Dec(Item.FE4);
    Item.FE8 := Old;
  end else
    Item.FE8 := P;
end;
end.
