unit GB008CEFF4;
//sym sub_008CEFF4
interface
type
TSL = class(TObject)
  procedure dep_00427230(const N, V: AnsiString);
end;
procedure sub_008CEFF4(S: AnsiString);
function dep_00414A6C(const Sub, S: AnsiString; Off: Integer): Integer;
var dep_00905C34: TSL;
implementation
procedure TSL.dep_00427230(const N, V: AnsiString); begin end;
function dep_00414A6C(const Sub, S: AnsiString; Off: Integer): Integer; begin Result := 0; end;
procedure sub_008CEFF4(S: AnsiString);
var
  I, P, L: Integer;
begin
  I := 1;
  L := Length(S);
  repeat
    P := dep_00414A6C(';', S, I);
    if P = 0 then P := L + 1;
    dep_00905C34.dep_00427230(Copy(S, I, P - I), '1');
    I := P + 1;
  until I >= L;
end;
end.
