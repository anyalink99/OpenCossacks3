//@TS.sub_00558A94
unit GB00558A94;
interface
type
TS = class(TObject)
  function v0: Int64; virtual;
  function dep_00427C64: Int64;
  function sub_00558A94: Boolean;
end;
implementation
function TS.v0: Int64; begin Result := 0; end;
function TS.dep_00427C64: Int64; begin Result := 0; end;
function TS.sub_00558A94: Boolean;
begin
  Result := dep_00427C64 >= v0;
end;
end.
