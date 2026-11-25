unit GB005970C4;
{$G+}
interface
uses GC005970C4;
type
TVecArr = array[0..1000] of TVec3;
PVecArr = ^TVecArr;
TKeys = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$24-$C-1] of Byte;
  F24: PVecArr;
end;
function sub_005970C4(K: TKeys; var A, B: TVec3; T: Single): Boolean;
implementation
function sub_005970C4(K: TKeys; var A, B: TVec3; T: Single): Boolean;
var I, N: Integer; P: PVecArr;
begin
  Result := False;
  A := dep_008F4A98;
  B := dep_008F4A98;
  if K <> nil then
  begin
  N := K.F8;
  if N > 0 then
  begin
    P := K.F24;
    if T < P^[0].X then
    begin
      Result := False;
      A := P^[0];
      B := P^[0];
    end
    else if T > P^[N - 1].X then
    begin
      Result := False;
      A := P^[K.F8 - 1];
      B := P^[K.F8 - 1];
    end
    else if T = P^[K.F8 - 1].X then
    begin
      Result := False;
      A := P^[K.F8 - 1];
      B := P^[K.F8 - 1];
    end
    else if T = P^[0].X then
    begin
      Result := False;
      A := P^[0];
      B := P^[0];
    end
    else if N > 1 then
    begin
      I := 1;
      while (I < K.F8 - 1) and (T >= P^[I].X) do Inc(I);
      if I = K.F8 - 1 then
      begin
        Result := True;
        A := P^[K.F8 - 2];
        B := P^[K.F8 - 1];
      end
      else if I = 0 then
      begin
        Result := True;
        A := P^[0];
        B := P^[1];
      end
      else
      begin
        Result := True;
        A := P^[I - 1];
        B := P^[I];
      end;
    end;
  end;
  end;
end;
end.
