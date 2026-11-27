unit GB0085C8D4;
interface
type
TV3 = record X, Y, Z: Single; end;
TQ4 = array[0..3] of TV3;
TF4 = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TC007AF5E8 = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: Single;
  F8C: Single;
  Pad1: array[0..$DC-$90-1] of Byte;
  FDC: Single;
  Pad2: array[0..$E4-$E0-1] of Byte;
  FE4: Integer;
  FE8: TV3;
  Pad3: array[0..$F8-$F4-1] of Byte;
  FF8: TV3;
  Pad4: array[0..$168-$104-1] of Byte;
  F168: Single;
  function dep_007B4F2C: Integer;
  function dep_007B4F3C: TV3;
end;
TC0079135C = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TC007AF5E8;
end;
TX = class(TObject)
  F4: TF4;
  function sub_0085C8D4(A: TObject; B: TObject; X, Y, N: Integer): Boolean;
end;
procedure dep_004A2188(X, Y, Z: Single; var R: TV3);
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A2338(const A, B: TV3): TV3;
function dep_004A2504(const A, B: TV3): TV3;
procedure dep_004A27D0(var A: TV3; const B, C: TV3; S, T: Single);
function dep_004A3308(const A: TV3): TV3;
function dep_0050E688(const A, B, C: TV3): TV3;
function dep_004A29D0(const A, B: TV3): Single;
implementation
function TC007AF5E8.dep_007B4F2C: Integer; begin Result := 0; end;
function TC007AF5E8.dep_007B4F3C: TV3; begin Result.X := 0; end;
function TC0079135C.dep_0079AF6C: Integer; begin Result := 0; end;
function TC0079135C.dep_0079AF38(I: Integer): TC007AF5E8; begin Result := nil; end;
procedure dep_004A2188(X, Y, Z: Single; var R: TV3); begin R.X := 0; end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin Result.X := 0; end;
function dep_004A2338(const A, B: TV3): TV3; begin Result.X := 0; end;
function dep_004A2504(const A, B: TV3): TV3; begin Result.X := 0; end;
procedure dep_004A27D0(var A: TV3; const B, C: TV3; S, T: Single); begin end;
function dep_004A3308(const A: TV3): TV3; begin Result.X := 0; end;
function dep_0050E688(const A, B, C: TV3): TV3; begin Result.X := 0; end;
function dep_004A29D0(const A, B: TV3): Single; begin Result := 0; end;

function TX.sub_0085C8D4(A: TObject; B: TObject; X, Y, N: Integer): Boolean;
var
  LC, L10: Single;
  K: Integer;
  L18, L1C, L20, L24, L28, L2C, L30, L34: Single;
  I: Integer;
  Q, Q2: TQ4;
  LA4, LB0: TV3;
  K1: Integer;
begin
  Result := False;
  if (A is TC0079135C) and (B is TC007AF5E8) then begin
    dep_004A2188((Y - F4.F4 div 2) * 0.5 + 0.25, 0, (X - F4.F8 div 2) * 0.5 + 0.25, LA4);
    with TC007AF5E8(B) do begin
      L10 := FE4 * F88;
      LC := dep_007B4F2C * F8C;
      Q[0] := dep_004A2338(LA4, dep_004A368C(FF8, L10 * 0.5));
      Q[1] := dep_004A2338(LA4, dep_004A368C(FF8, -L10 * 0.5));
      Q[2] := dep_004A2338(Q[1], dep_004A368C(dep_007B4F3C, LC));
      Q[3] := dep_004A2338(Q[2], dep_004A368C(FF8, L10));
    end;
    dep_004A27D0(Q[0], Q[2], LA4, 0.5, 0.5);
    for K1 := 0 to 3 do
      Q[K1] := dep_004A2338(LA4, dep_004A368C(dep_004A2504(Q[K1], LA4), TC007AF5E8(B).F168));
    for I := 0 to TC0079135C(A).dep_0079AF6C - 1 do begin
      if (I < N) or (TC0079135C(A).dep_0079AF38(I).FDC = 0) then begin
        with TC0079135C(A) do begin
          LA4 := dep_0079AF38(I).FE8;
          L10 := dep_0079AF38(I).FE4 * dep_0079AF38(I).F88;
          LC := dep_0079AF38(I).dep_007B4F2C * dep_0079AF38(I).F8C;
        end;
        with TC007AF5E8(B) do begin
          Q2[0] := dep_004A2338(LA4, dep_004A368C(FF8, L10 / 2));
          Q2[1] := dep_004A2338(LA4, dep_004A368C(FF8, -L10 / 2));
          Q2[2] := dep_004A2338(Q2[1], dep_004A368C(dep_007B4F3C, LC));
          Q2[3] := dep_004A2338(Q2[2], dep_004A368C(FF8, L10));
        end;
        dep_004A27D0(Q2[0], Q2[2], LA4, 0.5, 0.5);
        for K := 0 to 3 do
          Q2[K] := dep_004A2338(LA4, dep_004A368C(dep_004A2504(Q2[K], LA4), TC0079135C(A).dep_0079AF38(I).F168));
        LB0 := dep_004A3308(dep_004A2504(Q2[0], Q2[1]));
        dep_004A2188(0, 0, 0, LA4);
        L18 := dep_004A29D0(LB0, dep_0050E688(Q2[0], LA4, LB0));
        L1C := dep_004A29D0(LB0, dep_0050E688(Q2[1], LA4, LB0));
        L20 := dep_004A29D0(LB0, dep_0050E688(Q[0], LA4, LB0));
        L24 := dep_004A29D0(LB0, dep_0050E688(Q[1], LA4, LB0));
        LB0 := dep_004A3308(dep_004A2504(Q2[1], Q2[2]));
        dep_004A2188(0, 0, 0, LA4);
        L28 := dep_004A29D0(LB0, dep_0050E688(Q2[1], LA4, LB0));
        L2C := dep_004A29D0(LB0, dep_0050E688(Q2[2], LA4, LB0));
        L30 := dep_004A29D0(LB0, dep_0050E688(Q[1], LA4, LB0));
        L34 := dep_004A29D0(LB0, dep_0050E688(Q[2], LA4, LB0));
        if ((L20 - L18) * (L20 - L1C) > 0) and ((L24 - L18) * (L24 - L1C) > 0) and
           ((L18 - L20) * (L18 - L24) > 0) and ((L1C - L20) * (L1C - L24) > 0) then Continue;
        if ((L30 - L28) * (L30 - L2C) > 0) and ((L34 - L28) * (L34 - L2C) > 0) and
           ((L28 - L30) * (L28 - L34) > 0) and ((L2C - L30) * (L2C - L34) > 0) then Continue;
        Result := True;
        Exit;
      end;
    end;
  end;
end;
end.
