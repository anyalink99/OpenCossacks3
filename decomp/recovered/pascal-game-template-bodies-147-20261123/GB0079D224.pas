unit GB0079D224;
interface
type
TVec = record X, Y, Z: Single; end;
TE = class(TObject) Pad0: array[4..$13] of Byte; F14: Byte; end;
TD = class(TObject) Pad0: array[4..$5B] of Byte; F5C: TE; end;
TC = class(TObject) Pad0: array[4..$33] of Byte; F34: TD; end;
TB = class(TObject) F4: TC; end;
TA = class(TObject) Pad0: array[4..$F] of Byte; F10: TB; end;
TSz = class(TObject) F4, F8: Integer; end;
TMap = class(TObject)
  procedure dep_0085D154(X, Y, R: Integer; var OX, OY: Integer);
end;
TM = class(TObject) F4: TSz; Pad0: array[8..$B] of Byte; FC: TMap; end;
TXStretchBrush = class(TObject)
  Pad0: array[4..$33] of Byte;
  F34: TA;
  F38: TM;
  function sub_0079D224(var V: TVec): Boolean;
end;
function dep_004A6A5C(S: Single): Integer;
function dep_004A6AA0(S: Single): Integer;
implementation
procedure TMap.dep_0085D154(X, Y, R: Integer; var OX, OY: Integer); begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
function TXStretchBrush.sub_0079D224(var V: TVec): Boolean;
var X8, Yc, OX, OY: Integer; Map: TMap; W, H, Scale: Integer;
begin
  Result := True;
  with F38 do
  begin
    Map := FC;
    W := F4.F4;
    H := F4.F8;
  end;
  Scale := F34.F10.F4.F34.F5C.F14;
  Scale := dep_004A6A5C(Sqrt(Scale));
  if (-W div Scale) / 2 > V.X then
    V.X := 1 / Scale / 2 + (-W div Scale) / 2;
  if (W div Scale) / 2 < V.X then
    V.X := (W div Scale) / 2 - 1 / Scale / 2;
  if (-H div Scale) / 2 > V.Z then
    V.Z := 1 / Scale / 2 + (-H div Scale) / 2;
  if (H div Scale) / 2 < V.Z then
    V.Z := (H div Scale) / 2 - 1 / Scale / 2;
  X8 := dep_004A6AA0(Scale * V.Z) + H div 2;
  Yc := dep_004A6AA0(Scale * V.X) + W div 2;
  Map.dep_0085D154(X8, Yc, Scale * 7, OX, OY);
  if (OX <> X8) or (OY <> Yc) then
  begin
    V.X := OY / Scale - (W div 2) / Scale + 1 / Scale / 2;
    V.Z := OX / Scale - (H div 2) / Scale + 1 / Scale / 2;
    Result := True;
  end;
  if (OX = -1) and (OY = -1) then
    Result := False;
end;

end.
