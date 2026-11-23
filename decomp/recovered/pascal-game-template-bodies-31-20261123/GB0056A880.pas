unit GB0056A880;
interface
type
TV0056A880 = class;
TV0056A880 = class(TObject)
  function dep_0056A93C: Integer;
  function dep_0056A8A0(P0: Integer): Integer;
  function sub_0056A880: Integer;
end;
implementation
function TV0056A880.dep_0056A93C: Integer;
begin Result := 0; end;
function TV0056A880.dep_0056A8A0(P0: Integer): Integer;
begin Result := 0; end;
function TV0056A880.sub_0056A880: Integer;
var T0: Integer;
begin
  T0 := dep_0056A93C;
  if T0 >= 0 then begin
Result := dep_0056A8A0(T0);
Exit;
end;
  Result := 0;
end;
end.
