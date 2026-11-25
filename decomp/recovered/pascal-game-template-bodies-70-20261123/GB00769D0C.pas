unit GB00769D0C;
interface
type
TP00769D0C = record A, B: Integer; end;
TA00769D0C = array of TP00769D0C;
TW00769D0C_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(F: Single); virtual;
end;
TW00769D0C_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TW00769D0C_2;
end;
TV00769D0C = class(TObject)
  Pad0: array[0..635] of Byte;
  F280: TW00769D0C_1;
  F284: Integer;
  Pad1: array[0..4] of Byte;
  F28D: Boolean;
  Pad2: array[0..1] of Byte;
  F290: TA00769D0C;
  function sub_00769D0C(Idx, Value: Integer): Boolean;
end;
function dep_004A6A5C(F: Single): Integer;
implementation
function dep_004A6A5C(F: Single): Integer;
begin Result := 0; end;
procedure TW00769D0C_2.V0;
begin end;
procedure TW00769D0C_2.V1;
begin end;
procedure TW00769D0C_2.V2;
begin end;
procedure TW00769D0C_2.V3;
begin end;
procedure TW00769D0C_2.V4(F: Single);
begin end;
function TW00769D0C_1.dep_0089DF30(I: Integer): TW00769D0C_2;
begin Result := nil; end;
function TV00769D0C.sub_00769D0C(Idx, Value: Integer): Boolean;
var Sum, I: Integer; F: Single;
begin
  Result := False;
  if F28D and (Idx <= High(F290)) then begin
    F290[Idx].B := Value;
    Sum := 0;
    for I := High(F290) downto 0 do
      Inc(Sum, F290[I].A);
    Value := 0;
    for I := High(F290) downto 0 do
      Inc(Value, dep_004A6A5C(F290[I].B * F290[I].A / Sum));
    if Value > 100 then Value := 100;
    if Value <> F284 then begin
      F284 := Value;
      F := F284 / 100;
      for I := F280.FC - 1 downto 0 do
        F280.dep_0089DF30(I).V4(F);
      Result := True;
    end;
  end;
end;
end.
