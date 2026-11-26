unit GB007CD1FC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TV007CD1FC = class(TObject)
  Pad0: array[0..$64-$4-1] of Byte;
  F64: Boolean;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TV007CD1FC;
  function dep_007CD1E0(const A, B: TVec4; var P1, P2: TVec4): Boolean;
  function sub_007CD1FC(const A, B: TVec4; var P1, P2: TVec4): Boolean;
end;
function dep_004A3930(const A, B: TVec4): Single;
procedure dep_004A3418(var V: TVec4);
implementation
function dep_004A3930(const A, B: TVec4): Single; begin Result := 0; end;
procedure dep_004A3418(var V: TVec4); begin end;
function TV007CD1FC.dep_004C9D90: Integer; begin Result := 0; end;
function TV007CD1FC.dep_004C9D70(I: Integer): TV007CD1FC; begin Result := nil; end;
function TV007CD1FC.dep_007CD1E0(const A, B: TVec4; var P1, P2: TVec4): Boolean; begin Result := False; end;
function TV007CD1FC.sub_007CD1FC(const A, B: TVec4; var P1, P2: TVec4): Boolean;
var
  I: Integer;
  D: Single;
  D2: Single;
  V1: TVec4;
  V2: TVec4;
begin I := I; Self := Self;
  Result := dep_007CD1E0(A, B, P1, P2);
  if Result then
    D := dep_004A3930(A, P1);
  for I := 1 to dep_004C9D90 - 1 do
    if dep_004C9D70(I).F64 then
      if dep_004C9D70(I).dep_007CD1E0(A, B, V1, V2) then
      begin
        D2 := dep_004A3930(A, V1);
        if not Result or (D2 < D) then
        begin
          Result := True;
          D := D2;
          P1 := V1;
          P2 := V2;
        end;
      end;
  if Result then
    dep_004A3418(P2);
end;
end.
