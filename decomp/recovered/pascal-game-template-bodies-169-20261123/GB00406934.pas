unit GB00406934;
interface
function dep_00406874(val: Int64; width: Integer): ShortString;
function _Str0Int64(val: Int64): ShortString;
implementation
function dep_00406874(val: Int64; width: Integer): ShortString; begin Result := ''; end;
function _Str0Int64(val: Int64): ShortString;
begin
  Result := dep_00406874(val, 0);
end;
end.
