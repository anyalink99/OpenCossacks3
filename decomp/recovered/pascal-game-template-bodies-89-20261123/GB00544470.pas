//@TS.sub_00544470
unit GB00544470;
interface
type
TP = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: Integer;
end;
TS = class(TObject)
  function dep_0054449C(K: Integer): Integer;
  function dep_0089DD90(P: Pointer): Integer;
  function sub_00544470(P: TP): Integer;
end;
implementation
function TS.dep_0054449C(K: Integer): Integer; begin Result := 0; end;
function TS.dep_0089DD90(P: Pointer): Integer; begin Result := 0; end;
function TS.sub_00544470(P: TP): Integer;
begin
  if (P <> nil) and (dep_0054449C(P.F18) < 0) then
    Result := dep_0089DD90(P)
  else
    Result := -1;
end;
end.
