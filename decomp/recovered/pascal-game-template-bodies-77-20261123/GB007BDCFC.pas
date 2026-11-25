unit GB007BDCFC;
interface
type
TVec = record X, Y, Z: Single; end;
TZ = class(TObject)
  Pad0: array[0..123] of Byte;
  F80: TVec;
  procedure dep_007D2788(B: Byte);
end;
TItem = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: TZ;
  function dep_007CC45C: TVec;
  procedure dep_007CCA74(A: Single);
end;
TArr = array[0..1000] of TItem;
PArr = ^TArr;
TL = class(TObject) F4: Integer; F8: PArr; end;
TV007BDCFC = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TL;
  Pad1: array[0..76] of Byte;
  F61: Boolean;
  Pad2: array[0..25] of Byte;
  F7C: TVec;
  function dep_007B1F4C: Integer;
  procedure sub_007BDCFC(const V: TVec);
end;
function dep_004A3528(const A, B: TVec): Single;
function dep_004A67B8(A: Single): Single;
function dep_004A6520(A: Single): Single;
function dep_004A2A60(const A, B: TVec): TVec;
procedure dep_004A21B4(var A: TVec; const B: TVec);
implementation
procedure TZ.dep_007D2788(B: Byte); begin end;
function TItem.dep_007CC45C: TVec; begin Result.X := 0; end;
procedure TItem.dep_007CCA74(A: Single); begin end;
function TV007BDCFC.dep_007B1F4C: Integer; begin Result := 0; end;
function dep_004A3528(const A, B: TVec): Single; begin Result := 0; end;
function dep_004A67B8(A: Single): Single; begin Result := 0; end;
function dep_004A6520(A: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec): TVec; begin Result.X := 0; end;
procedure dep_004A21B4(var A: TVec; const B: TVec); begin end;
procedure TV007BDCFC.sub_007BDCFC(const V: TVec);
var
  S: Single;
  W, D, X, Y: TVec;
  I: Integer;
begin
  if F61 then
  begin
    for I := 0 to dep_007B1F4C - 1 do
    begin
      W := V;
      W.Y := 0;
      D := F10.F8^[I].dep_007CC45C;
      S := dep_004A3528(W, D);
      S := dep_004A6520(dep_004A67B8(S));
      Y := dep_004A2A60(V, D);
      dep_004A21B4(X, Y);
      if X.Y > 0 then
        F10.F8^[I].dep_007CCA74(S)
      else
        F10.F8^[I].dep_007CCA74(-S);
    end;
  end
  else
    for I := 0 to dep_007B1F4C - 1 do
    begin
      F10.F8^[I].FCC.dep_007D2788(3);
      F10.F8^[I].FCC.F80 := V;
    end;
  F7C := V;
end;
end.
