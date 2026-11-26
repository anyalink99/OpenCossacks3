//SYM TV00850340.sub_00850340
unit GB00850340;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TIt = class(TObject)
  Pad0: array[0..$C8-$4-1] of Byte;
  FC8: TVec3;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): TIt;
end;
TOA = array[0..1000] of TObject; POA = ^TOA;
TLA = array[0..1000] of TL; PLA = ^TLA;
TV00850340 = class(TObject)
  F4: Integer;
  F8: array[0..$70] of POA;
  F1CC: array[0..$7F] of PLA;
  F3CC: array[0..$7F] of Byte;
  function sub_00850340(P: Integer; B: Byte; var V: TVec3): TObject;
end;
var dep_008FBD00: PVec3;
function dep_0084F088(P: Integer): ShortInt;
function dep_0084F270(A: PVec3; var B: TVec3; E: Single): Boolean;
implementation
function TL.dep_00424D50(I: Integer): TIt; begin Result := nil; end;
function dep_0084F088(P: Integer): ShortInt; begin Result := 0; end;
function dep_0084F270(A: PVec3; var B: TVec3; E: Single): Boolean; begin Result := False; end;
function TV00850340.sub_00850340(P: Integer; B: Byte; var V: TVec3): TObject;
var M, J: Integer; K: Integer; C: Byte; BA: Byte absolute B;
begin
  J := J; K := K; K := K; Self := Self;
  Result := nil;
  K := dep_0084F088(P);
  if K >= 0 then
  begin
    C := F3CC[K];
    if C > 0 then
    begin
    M := B mod C;
    if dep_0084F270(@V, dep_008FBD00^, 0.001) then
      Result := F8[K]^[M]
    else
      for J := 0 to F1CC[K]^[M].F8 - 1 do
        if dep_0084F270(@F1CC[K]^[M].dep_00424D50(J).FC8, V, 0.001) then
        begin
          Result := F1CC[K]^[M].dep_00424D50(J);
          Break;
        end;
    end;
  end;
end;
end.
