unit GB0055E674;
interface
type
TW0055E674_0 = class;
TV0055E674 = class;
TW0055E674_0 = class(TObject)

end;
TV0055E674 = class(TObject)
  function dep_00425C6C: Integer;
  function sub_0055E674(A: Integer; B: Integer; S0: Single): Integer;
end;
var dep_0055C098: TClass;
function dep_00404730(P0: Integer; P1: TClass): Integer;
procedure dep_0055E5E0(P0: TObject; P1: Single);
procedure dep_0055E5B4(P0: TObject; P1: Integer);
implementation
function TV0055E674.dep_00425C6C: Integer;
begin Result := 0; end;
function dep_00404730(P0: Integer; P1: TClass): Integer;
begin Result := 0; end;
procedure dep_0055E5E0(P0: TObject; P1: Single);
begin end;
procedure dep_0055E5B4(P0: TObject; P1: Integer);
begin end;
function TV0055E674.sub_0055E674(A: Integer; B: Integer; S0: Single): Integer;
var L0: TW0055E674_0;
begin
  L0 := TW0055E674_0(dep_00404730(dep_00425C6C, dep_0055C098));
  dep_0055E5E0(L0, S0);
  dep_0055E5B4(L0, A);
  Result := Integer(L0);
end;
end.
