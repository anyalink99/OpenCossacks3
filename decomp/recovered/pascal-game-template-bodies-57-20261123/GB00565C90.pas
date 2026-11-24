unit GB00565C90;
interface
type
TV00565C90 = class;
TV00565C90 = class(TObject)
  function dep_005658F4(P0: Integer): Integer;
  procedure sub_00565C90(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer);
end;
procedure dep_00562544(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer);
implementation
function TV00565C90.dep_005658F4(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00562544(P0: Integer; P1: Integer; P2: Integer; P3: Integer; P4: Integer);
begin end;
procedure TV00565C90.sub_00565C90(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer);
begin
  dep_00562544(dep_005658F4(A), B, S0, S1, S2);
end;
end.
