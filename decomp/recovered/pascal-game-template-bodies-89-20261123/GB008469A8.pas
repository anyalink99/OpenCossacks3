unit GB008469A8;
interface
type
TS = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  function V3(var Buf; Count: Integer): Integer; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6(const Offset: Int64; Origin: Byte); virtual; abstract;
end;
procedure sub_008469A8(S: TS);
implementation
procedure sub_008469A8(S: TS);
var L: Integer;
begin
  if S <> nil then
    if S.V3(L, 4) = 4 then S.V6(L, 1);
end;
end.
