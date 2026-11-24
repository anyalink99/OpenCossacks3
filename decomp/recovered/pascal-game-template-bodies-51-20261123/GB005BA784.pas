unit GB005BA784;
interface
type TMP005BA784_48 = procedure(P0: TObject; P1: Integer) of object;
type
TV005BA784 = class;
TV005BA784 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TMP005BA784_48;
  procedure sub_005BA784(A: Integer; B: Integer);
end;
function dep_008CEBEC(const P0: AnsiString): AnsiString;
implementation
function dep_008CEBEC(const P0: AnsiString): AnsiString;
begin Result := ''; end;
procedure TV005BA784.sub_005BA784(A: Integer; B: Integer);
var L4: AnsiString;
begin
  L4 := dep_008CEBEC('Terminated');
  if not Assigned(F48) then Exit;
  F48(Self, A);
end;
end.
