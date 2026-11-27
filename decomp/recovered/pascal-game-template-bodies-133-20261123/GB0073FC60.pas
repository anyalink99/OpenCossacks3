unit GB0073FC60;
interface
type
TV3 = record X, Y, Z: Single; end;
TItem = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TV3;
  Pad1: array[0..$54-$20-1] of Byte;
  F54: Single;
  F58: Single;
  F5C: Single;
  F60: Single;
  F64: Boolean;
  Pad2: array[0..2] of Byte;
  F68: Single;
end;
TL = class(TObject)
  function dep_0079AC88(I: Integer): TItem;
end;
TP = class(TObject)
  F4: TL;
  function dep_0079AF6C: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$18C-5] of Byte;
  F18C: TObject;
  function dep_0073FA38(O: TObject; const V, D: TV3; var Dist: Single; var Hit: TV3): Boolean;
  procedure sub_0073FC60(P: TP);
end;
function dep_004A2144(X, Y, Z: Single): TV3;
implementation
function TL.dep_0079AC88(I: Integer): TItem; begin Result := nil; end;
function TP.dep_0079AF6C: Integer; begin Result := 0; end;
function TX.dep_0073FA38(O: TObject; const V, D: TV3; var Dist: Single; var Hit: TV3): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TV3; begin end;
procedure TX.sub_0073FC60(P: TP);
var Dist: Single; Hit: TV3; I: Integer;
begin
  if P <> nil then
    for I := 0 to P.dep_0079AF6C - 1 do
      if dep_0073FA38(F18C, dep_004A2144(P.F4.dep_0079AC88(I).F14.X, P.F4.dep_0079AC88(I).F14.Y + 100, P.F4.dep_0079AC88(I).F14.Z),
        P.F4.dep_0079AC88(I).F14, Dist, Hit) then
        with P.F4.dep_0079AC88(I) do
        begin
          F54 := Dist;
          F58 := Hit.X;
          F5C := Hit.Y;
          F60 := Hit.Z;
          F64 := True;
          F68 := Hit.Y;
        end
      else
        with P.F4.dep_0079AC88(I) do
        begin
          F54 := 0;
          F64 := False;
        end;
end;
end.
