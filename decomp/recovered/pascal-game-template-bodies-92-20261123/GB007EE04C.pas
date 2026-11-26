unit GB007EE04C;
interface
type
TKey = record
  A, B, C, D: Single;
end;
TL = class(TObject)
  F4: Pointer;
  F8: Integer;
  function dep_004AA220(I: Integer): TKey;
end;
TP = class(TObject)
  Pad0: array[0..$1CC-5] of Byte;
  F1CC: TL;
  procedure Outer;
end;
function dep_004A2B6C(A, B, C: Single): Single;
implementation
function dep_004A2B6C(A, B, C: Single): Single; begin Result := 0; end;
function TL.dep_004AA220(I: Integer): TKey; begin end;
procedure TP.Outer;
  function sub_007EE04C(T: Single): Single;
  var F: Single; I: Integer; K: TKey;
  begin
    if F1CC <> nil then
    begin
      Result := T;
      for I := 0 to F1CC.F8 - 1 do
      begin
        K := F1CC.dep_004AA220(I);
        if (Result >= K.A) and (Result < K.B) then
        begin
          if K.B <> K.A then
            F := (Result - K.A) / (K.B - K.A)
          else
            F := 1;
          Result := dep_004A2B6C(K.C, K.D, F);
          Exit;
        end;
      end;
    end
    else
      Result := T;
  end;
begin
  sub_007EE04C(0);
end;
end.
