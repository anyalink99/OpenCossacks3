unit GB005BA670;
interface
type TMP005BA670_28 = procedure(P0: TObject; P1: Integer) of object;
type
TV005BA670 = class;
TV005BA670 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TMP005BA670_28;
  procedure sub_005BA670(A: Integer; B: Integer);
end;
function dep_008CEBEC(const P0: AnsiString): AnsiString;
implementation
function dep_008CEBEC(const P0: AnsiString): AnsiString;
begin Result := ''; end;
procedure TV005BA670.sub_005BA670(A: Integer; B: Integer);
var L4: AnsiString;
begin
  L4 := dep_008CEBEC('Disconnecting');
  if not Assigned(F28) then Exit;
  F28(Self, A);
end;
end.
