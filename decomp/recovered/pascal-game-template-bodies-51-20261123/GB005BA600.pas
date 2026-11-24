unit GB005BA600;
interface
type TMP005BA600_30 = procedure(P0: TObject; P1: Integer) of object;
type
TV005BA600 = class;
TV005BA600 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TMP005BA600_30;
  procedure sub_005BA600(A: Integer; B: Integer);
end;
function dep_008CEBEC(const P0: AnsiString): AnsiString;
implementation
function dep_008CEBEC(const P0: AnsiString): AnsiString;
begin Result := ''; end;
procedure TV005BA600.sub_005BA600(A: Integer; B: Integer);
var L4: AnsiString;
begin
  L4 := dep_008CEBEC('Connecting');
  if not Assigned(F30) then Exit;
  F30(Self, A);
end;
end.
