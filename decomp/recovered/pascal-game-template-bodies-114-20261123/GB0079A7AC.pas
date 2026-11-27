unit GB0079A7AC;
interface
type
TV3 = record X, Y, Z: Single; end;
TC007917B8 = class(TObject) end;
TC0079182C = class(TObject) end;
TC00791A10 = class(TObject) end;
TC00791A88 = class(TObject) end;
TItem = class(TObject)
  Pad0: array[0..$103] of Byte;
  F108: Integer;
  Pad1: array[0..$93] of Byte;
  F1A0: Boolean;
  function dep_007B1F4C: Integer;
end;
TL = class;
TL = class(TObject)
  Pad0: array[0..$3] of Byte;
  F8: Boolean;
  Pad1: array[0..$A] of Byte;
  F14: Byte;
  F15: Byte;
  Pad2: array[0..$1] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8(X: TItem); virtual;
  procedure VC; virtual;
  procedure V10(I: Integer); virtual;
  procedure V14; virtual;
  procedure dep_0079AFBC(N: Integer);
  function dep_0079AFAC: Integer;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TItem;
  procedure dep_0079AF04(I, J: Integer);
end;
TXStretchLogicLinesCollection = class;
TF38 = class(TObject)
  Pad0: array[0..$1F] of Byte;
  F24: TV3;
  F30: TV3;
  Pad1: array[0..$F] of Byte;
  F4C: TV3;
  Pad2: array[0..$3] of Byte;
  F5C: Single;
  procedure V0; virtual;
  procedure V4(L: TL); virtual;
  procedure dep_00792424(X: TXStretchLogicLinesCollection);
end;
TXStretchLogicLinesCollection = class(TObject)
  Pad0: array[0..$1B] of Byte;
  F20: TV3;
  F2C: TV3;
  F38: TF38;
  F3C: TObject;
  Pad1: array[0..$7] of Byte;
  F48: Boolean;
  procedure dep_0079AB84(N: Integer);
  function dep_0079AB64(I: Integer): TL;
  procedure dep_00799C1C(L: TL);
  procedure dep_0079A2A4(L: TL);
  procedure sub_0079A7AC(P: TL);
end;
function dep_004A2504(const A, B: TV3): TV3;
function dep_004A2338(const A, B: TV3): TV3;
function dep_004A368C(const A: TV3; S: Single): TV3;
implementation
function dep_004A2504(const A, B: TV3): TV3; begin end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
function dep_004A368C(const A: TV3; S: Single): TV3; begin end;
function TItem.dep_007B1F4C: Integer; begin end;
procedure TL.V0; begin end;
procedure TL.V4; begin end;
procedure TL.V8(X: TItem); begin end;
procedure TL.VC; begin end;
procedure TL.V10(I: Integer); begin end;
procedure TL.V14; begin end;
procedure TL.dep_0079AFBC(N: Integer); begin end;
function TL.dep_0079AFAC: Integer; begin end;
function TL.dep_0079AF6C: Integer; begin end;
function TL.dep_0079AF38(I: Integer): TItem; begin end;
procedure TL.dep_0079AF04(I, J: Integer); begin end;
procedure TF38.V0; begin end;
procedure TF38.V4(L: TL); begin end;
procedure TF38.dep_00792424(X: TXStretchLogicLinesCollection); begin end;
procedure TXStretchLogicLinesCollection.dep_0079AB84(N: Integer); begin end;
function TXStretchLogicLinesCollection.dep_0079AB64(I: Integer): TL; begin end;
procedure TXStretchLogicLinesCollection.dep_00799C1C(L: TL); begin end;
procedure TXStretchLogicLinesCollection.dep_0079A2A4(L: TL); begin end;
procedure TXStretchLogicLinesCollection.sub_0079A7AC(P: TL);
var X: TItem; I, J, V: Integer; Q, D: TV3; L: TL;
begin
  F38.dep_00792424(Self);
  P.F8 := False;
  if (F3C <> nil) and not (F3C is TC007917B8) and not (F3C is TC0079182C) then
    if (F3C is TC00791A10) or (F3C is TC00791A88) then
      P.dep_0079AFBC(4)
    else
      P.dep_0079AFBC(3);
  dep_0079AB84(P.dep_0079AFAC);
  if P.dep_0079AFAC = 0 then Exit;
  for I := P.dep_0079AFAC - 1 downto 0 do
    dep_0079AB64(I).V14;
  for I := P.dep_0079AF6C - 1 downto 0 do
  begin
    X := P.dep_0079AF38(I);
    if X.dep_007B1F4C <= 0 then
      P.V10(I)
    else
    begin
      X.F1A0 := False;
      J := P.dep_0079AF6C div P.dep_0079AFAC + 1;
      V := P.dep_0079AF6C mod P.dep_0079AFAC;
      if I <= J * V then
        X.F108 := I div J
      else
        X.F108 := V + (I - J * V) div (J - 1);
    end;
  end;
  for I := 0 to P.dep_0079AF6C - 2 do
  begin
    V := P.dep_0079AF38(I).F108;
    for J := I + 1 to P.dep_0079AF6C - 1 do
      if V > P.dep_0079AF38(J).F108 then
      begin
        V := P.dep_0079AF38(J).F108;
        V := V;
        P.dep_0079AF04(I, J);
      end;
  end;
  if (F3C <> nil) and not (F3C is TC007917B8) then
    dep_00799C1C(P);
  for I := P.dep_0079AF6C - 1 downto 0 do
  begin
    X := P.dep_0079AF38(I);
    dep_0079AB64(X.F108).V8(X);
  end;
  if F48 then
    dep_0079A2A4(P)
  else if P.dep_0079AF6C > 0 then
  begin
    Q := F20;
    D := dep_004A2504(F2C, F20);
    D.Y := 0;
    for I := 0 to P.dep_0079AFAC - 1 do
    begin
      L := dep_0079AB64(I);
      L.F14 := P.F14;
      L.F15 := P.F15;
      L.F18 := P.F18;
      L.F1C := P.F1C;
      L.F20 := P.F20;
      L.F24 := P.F24;
      L.F28 := P.F28;
      L.F2C := P.F2C;
      if L.dep_0079AF6C > 0 then
      begin
        F38.F24 := Q;
        F38.F30 := dep_004A2338(Q, D);
        F38.V4(L);
        if not L.F8 then Exit;
        Q := dep_004A2338(Q, dep_004A368C(F38.F4C, F38.F5C));
      end;
    end;
    P.F8 := True;
  end;
end;

end.
