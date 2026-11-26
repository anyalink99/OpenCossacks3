unit GB0086973C;
interface
type
TRect = record Left, Top, Right, Bottom: Integer; end;
TW44 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  F20: Single;
end;
TC008670D4 = class(TObject) end;
{$A-}
TV0086973C = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: TW44;
  Pad1: array[0..$A0-$48-1] of Byte;
  FA0: Integer;
  FA4: Integer;
  function dep_00868138: Integer;
  function dep_0086835C: Integer;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
  procedure sub_0086973C(var R: TRect);
end;
TQ = class(TObject)
  Pad0: array[0..$64-$4-1] of Byte;
  F64: Boolean;
end;
{$A+}
function dep_004A6A5C(V: Single): Integer;
function dep_00407EC4(out D: TRect; const A, B: TRect): Boolean;
implementation
function dep_004A6A5C(V: Single): Integer; begin Result := 0; end;
function dep_00407EC4(out D: TRect; const A, B: TRect): Boolean; begin end;
function TV0086973C.dep_00868138: Integer; begin Result := 0; end;
function TV0086973C.dep_0086835C: Integer; begin Result := 0; end;
function TV0086973C.dep_004C9D90: Integer; begin Result := 0; end;
function TV0086973C.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
procedure TV0086973C.sub_0086973C(var R: TRect);
var I: Integer; R2, R3: TRect; L: TQ;
begin
  F44.F1C := dep_00868138;
  F44.F20 := dep_0086835C;
  R.Left := dep_004A6A5C(F44.F1C);
  R.Top := dep_004A6A5C(F44.F20);
  R.Right := R.Left + FA0;
  R.Bottom := R.Top + FA4;
  for I := dep_004C9D90 - 1 downto 0 do
    if dep_004C9D70(I) is TC008670D4 then
    begin
      L := TQ(dep_004C9D70(I));
      if L.F64 then
    begin
      TV0086973C(L).sub_0086973C(R2);
      dep_00407EC4(R3, R, R2);
      R := R3;
    end;
    end;
end;
end.
