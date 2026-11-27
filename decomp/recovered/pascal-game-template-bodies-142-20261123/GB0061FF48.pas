unit GB0061FF48;
interface
{$G+}
uses GC0061FF48;
type
TVec4 = array[0..3] of Single;
TMat = array[0..3] of TVec4;
PMat = ^TMat;
TPT = record
  F0: Double;
  F8: Double;
end;
PPT = ^TPT;
TItem = class(TObject)
  F4: TAff;
end;
TCC = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
  function dep_007D1E20: Integer;
  function dep_007D5A2C(I: Integer): TItem;
end;
TCoord = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  function dep_00890D28: TAff;
  procedure dep_00890D00(const V: TAff);
end;
TObj = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: PMat;
  Pad1: array[0..$44-$3C-1] of Byte;
  F44: TCoord;
  Pad2: array[0..$CC-$48-1] of Byte;
  FCC: TCC;
  function dep_004CA428: TVec4;
  function dep_004CA3B8: TVec4;
  procedure dep_004CA37C(const V: TVec4);
end;
TL0061FF48 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Single;
  F18: Single;
  F1C: TAff;
  F28: Boolean;
  Pad1: array[0..2] of Byte;
  F2C: Single;
  F30: Single;
  function dep_004CC5C8: TObj;
  procedure sub_0061FF48(PT: PPT);
end;
function dep_004A215C(const V: TVec4): TAff;
function dep_004A2504(const A, B: TAff): TAff;
procedure dep_004A328C(var V: TAff);
function dep_0050FD4C(const A, B: TAff): Boolean;
function dep_004A2A60(const A, B: TAff): TAff;
function dep_004A6AF8(X: Single): Integer;
function dep_004A31FC(const V: TAff): Single;
function dep_004A64E4(X: Single): Single;
procedure dep_004A3A84(var V: TAff; const Axis: TAff; Angle: Single);
function dep_004A21C8(const V: TAff; W: Single): TVec4;
function dep_004A2144(X, Y, Z: Single): TAff;
implementation
function dep_004A215C(const V: TVec4): TAff; begin Result[0] := 0; end;
function dep_004A2504(const A, B: TAff): TAff; begin Result[0] := 0; end;
procedure dep_004A328C(var V: TAff); begin end;
function dep_0050FD4C(const A, B: TAff): Boolean; begin Result := False; end;
function dep_004A2A60(const A, B: TAff): TAff; begin Result[0] := 0; end;
function dep_004A6AF8(X: Single): Integer; begin Result := 0; end;
function dep_004A31FC(const V: TAff): Single; begin Result := 0; end;
function dep_004A64E4(X: Single): Single; begin Result := 0; end;
procedure dep_004A3A84(var V: TAff; const Axis: TAff; Angle: Single); begin end;
function dep_004A21C8(const V: TAff; W: Single): TVec4; begin Result[0] := 0; end;
function dep_004A2144(X, Y, Z: Single): TAff; begin Result[0] := 0; end;
function TCC.dep_007D1E20: Integer; begin Result := 0; end;
function TCC.dep_007D5A2C(I: Integer): TItem; begin Result := nil; end;
function TCoord.dep_00890D28: TAff; begin Result[0] := 0; end;
procedure TCoord.dep_00890D00(const V: TAff); begin end;
function TObj.dep_004CA428: TVec4; begin Result[0] := 0; end;
function TObj.dep_004CA3B8: TVec4; begin Result[0] := 0; end;
procedure TObj.dep_004CA37C(const V: TVec4); begin end;
function TL0061FF48.dep_004CC5C8: TObj; begin Result := nil; end;
procedure TL0061FF48.sub_0061FF48(PT: PPT);
var
  S8, SC, S10, S14: Single;
  V20, V2C, V38, V44, V50, V5C: TAff;
  M: TMat;
begin
  try
    M := dep_004CC5C8.F38^;
    with dep_004CC5C8 do
    if FCC.F44 < FCC.dep_007D1E20 then
    begin
      V44 := dep_008F4A74;
      V2C := dep_004A215C(dep_004CA428);
      V20 := FCC.dep_007D5A2C(TCC(Pointer(Integer(FCC) * 1)).F44).F4;
      V50 := dep_004A215C(dep_004CA3B8);
      V5C := dep_004A2504(V2C, V20);
      dep_004A328C(V5C);
      if not dep_0050FD4C(V50, V5C) and not dep_0050FD4C(F1C, dep_004A215C(dep_004CA3B8)) then
      begin
        V38 := dep_004A2A60(V50, V5C);
        SC := dep_004A6AF8(V38[1]) * -dep_004A31FC(V38);
        V38 := dep_004A2A60(F1C, dep_004A215C(dep_004CA3B8));
        S10 := dep_004A31FC(V38);
        S8 := dep_004A64E4(F14) * F18 * SC * S10;
        S8 := S8 / PT^.F0;
        dep_004A3A84(V44, V50, S8);
        dep_004CA37C(dep_004A21C8(V44, 0));
      end
      else
        dep_004CA37C(dep_004A21C8(dep_008F4A74, 0));
      F1C := dep_004A215C(dep_004CA3B8);
    end;
    if F28 then
    begin
      with dep_004CC5C8 do
      if Abs(F44.dep_00890D28[1] - F2C) > F30 * PT^.F0 then
      begin
        S14 := F44.dep_00890D28[1];
        if F44.dep_00890D28[1] < F2C then
          S14 := S14 + F30 * PT^.F0
        else
          S14 := S14 - F30 * PT^.F0;
        with F44 do
          dep_00890D00(dep_004A2144(F1C, S14, F24));
      end;
    end;
  finally
  end;
  while False and (@PT = nil) do ;
end;
end.
