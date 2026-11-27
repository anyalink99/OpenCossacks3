unit GB007963D4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TItem = class(TObject)
  Pad0: array[0..$E8-5] of Byte; FE8: TVec3; FF4: Single; FF8: TVec3; F104: Byte; Pad1: array[0..$150-$105-1] of Byte; F150: Boolean;
  procedure dep_00791DE8;
  function dep_00791F28: Single;
  function dep_007B1F4C: Integer;
end;
TGrp = class(TObject)
  Pad0: array[0..3] of Byte; F8: Boolean; Pad1: array[0..$14-9-1] of Byte; F14: Byte;
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04(I: Integer); virtual;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TItem;
end;
TC007917B8 = class(TObject) end;
TBase = class(TObject)
  procedure V00; virtual;
  procedure V01(G: TGrp); virtual;
end;
TXStretchLogicLine = class(TBase)
  F4: Single; Pad0: array[0..$20-8-1] of Byte; F20: TGrp; F24, F30: TVec3; Pad1: array[0..3] of Byte; F40, F4C: TVec3;
  F58, F5C, F60: Single; F64: TObject;
  procedure dep_00795F9C(B: Boolean);
  function dep_007960AC(I: Integer; var F: Boolean): Boolean;
  function dep_00796BD8(A, B, C: Integer): Byte;
  procedure dep_007967F4(A, B: Integer);
  procedure V01(G: TGrp); override;
end;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A31FC(const V: TVec3): Single;
procedure dep_004A2188(var R: TVec3; X, Y, Z: Single);
procedure dep_004A35D4(var V: TVec3; F: Single);
function dep_004A3C30(const V: TVec3; A: Single): TVec3;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A29D0(const A, B: TVec3): Single;
function dep_0050E688(const A, B, C: TVec3): TVec3;
function dep_004A3264(const V: TVec3): Single;
implementation
procedure TItem.dep_00791DE8; begin end;
function TItem.dep_00791F28: Single; begin Result := 0; end;
function TItem.dep_007B1F4C: Integer; begin Result := 0; end;
procedure TGrp.V00; begin end; procedure TGrp.V01; begin end; procedure TGrp.V02; begin end; procedure TGrp.V03; begin end;
procedure TGrp.V04(I: Integer); begin end;
function TGrp.dep_0079AF6C: Integer; begin Result := 0; end;
function TGrp.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
procedure TBase.V00; begin end; procedure TBase.V01(G: TGrp); begin end;
procedure TXStretchLogicLine.dep_00795F9C(B: Boolean); begin end;
function TXStretchLogicLine.dep_007960AC(I: Integer; var F: Boolean): Boolean; begin Result := False; end;
function TXStretchLogicLine.dep_00796BD8(A, B, C: Integer): Byte; begin Result := 0; end;
procedure TXStretchLogicLine.dep_007967F4(A, B: Integer); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
procedure dep_004A2188(var R: TVec3; X, Y, Z: Single); begin end;
procedure dep_004A35D4(var V: TVec3; F: Single); begin end;
function dep_004A3C30(const V: TVec3; A: Single): TVec3; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_0050E688(const A, B, C: TVec3): TVec3; begin end;
function dep_004A3264(const V: TVec3): Single; begin Result := 0; end;
procedure TXStretchLogicLine.V01(G: TGrp);
var N, Last: Integer; St: Byte; Flag: Boolean; A, Cr, Best, Cand: TVec3; I: Integer; It: TItem; R: Byte;
begin
  for I := 0 to G.dep_0079AF6C - 1 do G.dep_0079AF38(I).F150 := True;
  F20 := G;
  F20.F8 := False;
  F5C := 0;
  for I := F20.dep_0079AF6C - 1 downto 0 do begin
    It := F20.dep_0079AF38(I);
    if It.dep_007B1F4C <= 0 then F20.V04(I);
  end;
  N := F20.dep_0079AF6C - 1;
  if N < 0 then Exit;
  F40 := dep_004A2504(F30, F24);
  F40.Y := 0;
  F58 := dep_004A31FC(F40);
  if F58 < 1E-6 then begin
    dep_004A2188(F40, 0, 0, 1);
    F58 := 1;
  end else dep_004A35D4(F40, 1 / F58);
  F4C := dep_004A3C30(F40, -Pi / 2);
  dep_004A2188(A, 0, 0, 1);
  F60 := dep_004A6520(dep_004A67B8(dep_004A3528(A, F4C)));
  Cr := dep_004A2A60(F4C, A);
  if Cr.Y >= 0 then F60 := 360 - F60;
  if (F64 = nil) or (F64 is TC007917B8) then dep_00795F9C(False) else dep_00795F9C(True);
  Last := 0;
  for I := 0 to N do begin
    It := F20.dep_0079AF38(I);
    It.dep_00791DE8;
    It.FF8 := F40;
    if not dep_007960AC(I, Flag) then Exit;
    if Flag then begin
      if I - 1 < Last then Exit;
      St := 0;
      while True do begin
        R := dep_00796BD8(Last, I - 1, Last);
        if R = 3 then Break;
        if R = 1 then begin
          if St = 2 then Exit;
          Break;
        end;
        St := R;
      end;
      dep_007967F4(Last, I - 1);
      Last := I;
    end;
  end;
  St := 0;
  while True do begin
    R := dep_00796BD8(Last, N, Last);
    if R = 3 then Break;
    if R = 1 then begin
      if St = 2 then Exit;
      Break;
    end;
    St := R;
  end;
  dep_007967F4(Last, N);
  Best := F24;
  for I := 0 to N do begin
    It := F20.dep_0079AF38(I);
    It.FF4 := F60;
    Cand := dep_004A2338(It.FE8, dep_004A368C(F4C, It.dep_00791F28 + F4));
    if dep_004A29D0(F4C, dep_004A2504(Cand, Best)) > 0 then Best := Cand;
  end;
  Cand := dep_0050E688(Best, F24, F4C);
  Cand := dep_004A2504(Cand, F24);
  F5C := dep_004A3264(Cand);
  if F5C > 1E-6 then F5C := Sqrt(F5C);
  for I := 0 to G.dep_0079AF6C - 1 do G.dep_0079AF38(I).F104 := G.F14;
  F20.F8 := True;
end;
end.
