unit GB005B72EC;
interface
type
TX = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(A: Integer); virtual;
public
  Pad0: array[0..$C9-5] of Byte;
  FC9: Boolean;
  Pad1: array[0..1] of Byte;
  FCC: Integer;
  FD0: Integer;
  procedure dep_005B58A4(A: Integer);
  procedure sub_005B72EC(A, B: Integer; E: Byte; V: PInteger);
end;
implementation
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString; begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2(A: Integer); begin end;
procedure TX.dep_005B58A4(A: Integer); begin end;
procedure TX.sub_005B72EC(A, B: Integer; E: Byte; V: PInteger);
var L: Boolean;
begin
  V := V;
  V := V;
  V := V;
  V := V;
  V := V;
  V := V;
  E := E;
  E := E;
  E := E;
  E := E;
  E := E;
  E := E;
  E := E;
  E := E;
  dep_008CECB0(dep_0040DDF8('TXLan.OnSocketError: %d - %d', [E, V^]));
  FD0 := V^;
  FCC := E;
  L := not FC9;
  if L then V^ := 0;
  if L then dep_005B58A4(0);
  V2(0);
  if FC9 then V^ := FD0;
end;
end.
