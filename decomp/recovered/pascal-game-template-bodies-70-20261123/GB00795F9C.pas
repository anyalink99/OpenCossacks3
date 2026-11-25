unit GB00795F9C;
interface
type
TVec = record X, Y, Z: Single; end;
TW00795F9C_2 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  Pad1: array[0..39] of Byte;
  F48: TVec;
  Pad2: array[0..135] of Byte;
  FDC: Single;
end;
TW00795F9C_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Boolean;
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TW00795F9C_2;
  procedure dep_0079AF04(I, J: Integer);
end;
TV00795F9C = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW00795F9C_1;
  F24: TVec;
  Pad1: array[0..15] of Byte;
  F40: TVec;
  procedure sub_00795F9C(Flag: Boolean);
end;
function dep_0050E688(const A, B, C: TVec): TVec;
function dep_004A2504(const A, B: TVec): TVec;
function dep_004A29D0(const A: TVec; B: TVec): Single;
implementation
function dep_0050E688(const A, B, C: TVec): TVec;
begin end;
function dep_004A2504(const A, B: TVec): TVec;
begin end;
function dep_004A29D0(const A: TVec; B: TVec): Single;
begin Result := 0; end;
function TW00795F9C_1.dep_0079AF6C: Integer;
begin Result := 0; end;
function TW00795F9C_1.dep_0079AF38(I: Integer): TW00795F9C_2;
begin Result := nil; end;
procedure TW00795F9C_1.dep_0079AF04(I, J: Integer);
begin end;
procedure TV00795F9C.sub_00795F9C(Flag: Boolean);
var I, J: Integer; P: TW00795F9C_2; L: TW00795F9C_1; V1, V2: TVec;
begin
  L := F20;
  L.F8 := False;
  for I := 0 to L.dep_0079AF6C - 1 do begin
    P := F20.dep_0079AF38(I);
    V1 := dep_0050E688(P.F48, F24, F40);
    V2 := dep_004A2504(V1, F24);
    P.FDC := dep_004A29D0(V2, F40);
  end;
  for I := 0 to F20.dep_0079AF6C - 2 do
    for J := I + 1 to F20.dep_0079AF6C - 1 do
      if (not Flag or (F20.dep_0079AF38(I).F1C = F20.dep_0079AF38(J).F1C)) and
         (F20.dep_0079AF38(I).FDC > F20.dep_0079AF38(J).FDC) then
        F20.dep_0079AF04(I, J);
end;
end.
