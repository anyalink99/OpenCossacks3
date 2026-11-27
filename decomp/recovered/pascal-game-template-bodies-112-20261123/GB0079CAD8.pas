unit GB0079CAD8;
interface
{$G+}
uses GC0079CAD8;
type
PVec3 = ^TVec3;
TSz = class(TObject) F4: Integer; F8: Integer; end;
TF10C = class(TObject) F4: TSz; function dep_0084A958(X, Y: Integer): Boolean; end;
TItem = class(TObject) Pad0: array[0..$1C-$4-1] of Byte; F1C: Integer; Pad1: array[0..$E8-$20-1] of Byte; FE8: TVec3; Pad2: array[0..$10C-$F4-1] of Byte; F10C: TF10C;
  function dep_00791F04(B: Integer): Single; function dep_00791F28: Single; end;
TList34 = class(TObject) F4: Integer; F8: Boolean; function dep_0079AF38(I: Integer): TItem; end;
TS = class(TObject) F4: Single; F8: Single; F0C: Integer; F10: TVec3; Pad0: array[0..$28-$1C-1] of Byte; F28: TVec3; F34: TList34;
  function dep_0079B5B0(It: TItem; const V: TVec3; const Q: TVec3; S: Single; var R: TVec3): Boolean;
  function dep_0079BE44(const A: TVec3; var B: TVec3; K: Integer): TVec3;
  function dep_0079B3A4(F: TF10C; const A: TVec3; const B: TVec3; const C: TVec3; var R: TVec3): Boolean;
  procedure sub_0079CAD8(const P1: TVec3; P2: PVec3; From, ToI: Integer; Lim: Single);
end;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
procedure dep_004A23F8(var A: TVec3; const B: TVec3);
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A6AA0(S: Single): Integer;
function dep_0050FBB4(X, Lo, Hi: Single): Boolean;
function dep_0050E688(const A, B: TVec3; var C: TVec3): TVec3;
function dep_004A59E8(const A, B: TVec3; var C: TVec3): Single;
function dep_004A3910(const A, B: TVec3): Single;
procedure U(const X);
implementation
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure dep_004A23F8(var A: TVec3; const B: TVec3); begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
function dep_0050FBB4(X, Lo, Hi: Single): Boolean; begin Result := False; end;
function dep_0050E688(const A, B: TVec3; var C: TVec3): TVec3; begin end;
function dep_004A59E8(const A, B: TVec3; var C: TVec3): Single; begin Result := 0; end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
procedure U(const X); begin end;
function TF10C.dep_0084A958(X, Y: Integer): Boolean; begin Result := False; end;
function TItem.dep_00791F04(B: Integer): Single; begin Result := 0; end;
function TItem.dep_00791F28: Single; begin Result := 0; end;
function TList34.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
function TS.dep_0079B5B0(It: TItem; const V: TVec3; const Q: TVec3; S: Single; var R: TVec3): Boolean; begin Result := False; end;
function TS.dep_0079BE44(const A: TVec3; var B: TVec3; K: Integer): TVec3; begin end;
function TS.dep_0079B3A4(F: TF10C; const A: TVec3; const B: TVec3; const C: TVec3; var R: TVec3): Boolean; begin Result := False; end;
procedure TS.sub_0079CAD8(const P1: TVec3; P2: PVec3; From, ToI: Integer; Lim: Single);
var
  Start: TVec3; MaxH: Single; Cur: TVec3; Flag21: Boolean; G30: TVec3; Item: TItem; Done: Boolean;
  W: Single; V4C: TVec3; First: Boolean;
  H: Single; Mode: Integer; B5D: packed record Ok: Boolean; X: Integer; end; I, Wd, Ht: Integer;
  V70, V7C, V88, V94: TVec3;
  procedure dep_0079C934;
  begin
    U(Start); U(Self); U(MaxH); U(Cur); U(Flag21); U(G30); U(Item); U(Done); U(P2); U(W); U(V4C); U(First);
  end;
begin
  if ToI < From then Exit;
  Cur := P1;
  Start := P1;
  MaxH := 0;
  Flag21 := False;
  Mode := F34.dep_0079AF38(From).F1C;
  G30 := dep_008F4A98;
  for I := From to ToI do
  begin
    Item := F34.dep_0079AF38(I);
    Wd := Item.F10C.F4.F4;
    Ht := Item.F10C.F4.F8;
    W := Item.dep_00791F04(0);
    H := Item.dep_00791F28;
    V4C := dep_004A2338(Cur, dep_004A368C(P2^, W / 2 + F4 / 2));
    Done := False;
    First := True;
    while not Done do
    begin
      Done := False;
      if (Lim > 0) and (dep_005103E0(Start, Cur) + W > Lim) and (I > From) then dep_0079C934;
      if Item.F10C.dep_0084A958(dep_004A6AA0(2 * V4C.X) + Wd div 2, dep_004A6AA0(2 * V4C.Z) + Ht div 2) then
      begin
        Item.FE8 := V4C;
        Flag21 := False;
        dep_004A23F8(Cur, dep_004A368C(P2^, W + F4));
        if H > MaxH then MaxH := H;
        Done := True;
        First := False;
      end
      else
      begin
        B5D.Ok := dep_0079B5B0(Item, V4C, P2^, F8, V70);
        if not dep_0050FBB4(V70.X, -Wd div 4, Wd div 4) or not dep_0050FBB4(V70.Z, -Ht div 4, Ht div 4) then
        begin
          if I > From then
          begin
            V7C := dep_0050E688(V70, Start, P2^);
            V7C := dep_004A2338(V7C, dep_004A368C(F10, -MaxH - F4));
          end
          else
          begin
            V7C := dep_0050E688(V70, F28, P2^);
            case Mode of
              2: begin V88 := dep_0079BE44(F28, P2^, 0); V94 := dep_0079BE44(F28, P2^, 1); end;
              0: begin V88 := dep_0079BE44(F28, P2^, 2); V94 := dep_0079BE44(F28, P2^, 1); end;
              1: begin V88 := dep_0079BE44(F28, P2^, 0); V94 := dep_0079BE44(F28, P2^, 2); end;
            end;
            if dep_004A59E8(V88, F28, P2^) < dep_004A59E8(V94, F28, P2^) then V88 := V94;
            if dep_004A59E8(V88, F28, P2^) < 1E-6 then V88 := dep_0079BE44(F28, P2^, Mode);
            if (dep_004A59E8(V88, F28, P2^) < 1E-6) or not dep_0050FBB4(V88.X, -Wd div 4, Wd div 4) or not dep_0050FBB4(V88.Z, -Ht div 4, Ht div 4) then
            begin
              F34.F8 := False;
              Exit;
            end;
            V7C := dep_004A2338(V7C, dep_004A368C(F10, -dep_004A59E8(V88, F28, P2^)));
          end;
          dep_0079C934;
        end
        else
        begin
          if not B5D.Ok and ((First and (dep_004A3910(Start, V70) < F8 - F4)) or (not First and (dep_004A3910(F34.dep_0079AF38(I - 1).FE8, V70) < F8 - F4))) then
          begin
            if dep_0079B3A4(Item.F10C, V70, dep_004A2338(V70, dep_004A368C(P2^, W / 2)), P2^, V88) then V70 := V88;
            Item.FE8 := V70;
            Flag21 := False;
            Cur := dep_004A2338(V70, dep_004A368C(P2^, W / 2 + F4));
            if H > MaxH then MaxH := H;
            Done := True;
            First := False;
          end
          else dep_0079C934;
        end;
      end;
    end;
  end;
end;
end.
