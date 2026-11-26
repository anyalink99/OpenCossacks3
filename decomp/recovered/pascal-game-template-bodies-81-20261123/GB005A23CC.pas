unit GB005A23CC;
interface
type
TKeys = array[0..255] of Byte;
TS = class(TObject)
  function dep_005A22A4(I: Integer): Boolean;
  procedure dep_005A24B4(I: Integer);
  function sub_005A23CC: Boolean;
end;
var dep_009038EC: array[$20..$FF] of Byte;
procedure dep_005A27D0(var K: TKeys);
implementation
function TS.dep_005A22A4(I: Integer): Boolean; begin Result := False; end;
procedure TS.dep_005A24B4(I: Integer); begin end;
procedure dep_005A27D0(var K: TKeys); begin end;
function TS.sub_005A23CC: Boolean;
var K: TKeys; I: Integer;
begin
  Result := False;
  dep_005A27D0(K);
  for I := 0 to $1F do
    if dep_005A22A4(I) and (K[I] and $80 = 0) then begin
      Result := True;
      dep_005A24B4(I);
    end;
  for I := $20 to $FF do
    if (dep_009038EC[I] and $80 <> 0) and (K[I] and $80 = 0) then begin
      Result := True;
      dep_009038EC[I] := 0;
    end;
end;
end.
