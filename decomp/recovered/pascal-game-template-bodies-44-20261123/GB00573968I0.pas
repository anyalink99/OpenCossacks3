unit GB00573968I0;
interface
type
TV00573968 = class;
TV00573968 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_00573BD8: Integer;
  function dep_00573A30: AnsiString;
  function sub_00573968(A: Integer; B: Integer): Integer;
end;
function dep_00567E5C(P0: Integer; const P1: AnsiString): Integer;
implementation
function TV00573968.dep_00573BD8: Integer;
begin Result := 0; end;
function TV00573968.dep_00573A30: AnsiString;
begin Result := ''; end;
function dep_00567E5C(P0: Integer; const P1: AnsiString): Integer;
begin Result := 0; end;
function TV00573968.sub_00573968(A: Integer; B: Integer): Integer;
begin
  if (FC = 0) and (dep_00573BD8 <> 0) then begin
FC := dep_00567E5C(dep_00573BD8, dep_00573A30);
end;
  Result := (FC);
end;
end.
