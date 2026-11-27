unit GB00721234;
interface
{$G+}
uses GC00721234;
type
TXHeightMap = array of array of Single;
TX = class(TObject)
  Pad0: array[4..$1F] of Byte;
  F20, F24: Integer;
  Pad1: array[$28..$97] of Byte;
  F98: TXHeightMap;
  Pad2: array[$9C..$AB] of Byte;
  FAC: TXHeightMap;
  procedure sub_00721234;
end;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3308(const A: TVec3): TVec3;
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A31FC(const A: TVec3): Single;
function dep_004A29D0(const A, B: TVec3): Single;
function dep_0050DBF0(A, B: Single): Extended;
function dep_00439F4C(X: Extended): Single;
function dep_004A6BEC(A, B: Single): Single;
implementation
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3308(const A: TVec3): TVec3; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A31FC(const A: TVec3): Single; begin Result := 0; end;
function dep_004A29D0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_0050DBF0(A, B: Single): Extended; begin Result := 0; end;
function dep_00439F4C(X: Extended): Single; begin Result := 0; end;
function dep_004A6BEC(A, B: Single): Single; begin Result := 0; end;
procedure TX.sub_00721234;
var
  A, B, Ang1, Ang2: Single;
  V14, V20, V2C, V38, V44, V50: TVec3;
  I, J: Integer;
begin
  for I := 0 to F20 - 1 do
    for J := 0 to F24 - 1 do
    begin
      V14 := dep_004A2144(I, F98[I][J], J);
      V20 := dep_004A2144(I + 1, F98[I + 1][J + 1], J + 1);
      V2C := dep_004A2144(I, F98[I][J + 1], J + 1);
      V44 := dep_004A3308(dep_004A2504(V2C, V14));
      V50 := dep_004A3308(dep_004A2504(V2C, V20));
      V38 := dep_004A3308(dep_004A2A60(V50, V44));
      A := dep_004A31FC(dep_004A2A60(V38, dep_008F4A74));
      B := dep_004A29D0(V38, dep_008F4A74);
      Ang1 := dep_00439F4C(dep_0050DBF0(A, B));
      if Ang1 > 90 then Ang1 := 180 - Ang1;
      V14 := dep_004A2144(I, F98[I][J], J);
      V20 := dep_004A2144(I + 1, F98[I + 1][J + 1], J + 1);
      V2C := dep_004A2144(I + 1, F98[I + 1][J], J);
      V44 := dep_004A3308(dep_004A2504(V2C, V14));
      V50 := dep_004A3308(dep_004A2504(V2C, V20));
      V38 := dep_004A3308(dep_004A2A60(V50, V44));
      A := dep_004A31FC(dep_004A2A60(V38, dep_008F4A74));
      B := dep_004A29D0(V38, dep_008F4A74);
      Ang2 := dep_00439F4C(dep_0050DBF0(A, B));
      if Ang2 > 90 then Ang2 := 180 - Ang2;
      FAC[I][J] := dep_004A6BEC(Ang1, Ang2);
      if FAC[I][J] < 0 then FAC[I][J] := -FAC[I][J];
    end;
end;
end.
