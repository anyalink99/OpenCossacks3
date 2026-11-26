unit GB008921B4;
interface
type
TRec = record F0, F4, F8, FC: Integer; end;
PRec = ^TRec;
function dep_00408234: Integer;
function dep_004AF410(A: Integer; P: PRec; N: Integer): Integer;
function sub_008921B4: Integer;
implementation
function dep_00408234: Integer; begin Result := 0; end;
function dep_004AF410(A: Integer; P: PRec; N: Integer): Integer; begin Result := 0; end;
function sub_008921B4: Integer;
var N: Integer; P: PRec;
begin
  N := $28;
  GetMem(P, N);
  P^.F0 := N;
  if dep_004AF410(dep_00408234, P, N) <> 0 then Result := P^.FC else Result := 0;
  FreeMem(P);
end;
end.
