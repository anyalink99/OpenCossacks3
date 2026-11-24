unit GB005BA718;
interface
type TMP005BA718_40 = procedure(P0: TObject; P1: Integer) of object;
type
TV005BA718 = class;
TV005BA718 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: TMP005BA718_40;
  procedure sub_005BA718(A: Integer; B: Integer);
end;
function dep_008CEBEC(const P0: AnsiString): AnsiString;
implementation
function dep_008CEBEC(const P0: AnsiString): AnsiString;
begin Result := ''; end;
procedure TV005BA718.sub_005BA718(A: Integer; B: Integer);
var L4: AnsiString;
begin
  L4 := dep_008CEBEC('Error');
  if not Assigned(F40) then Exit;
  F40(Self, A);
end;
end.
