unit GB00841568;
interface
type
TV00841568 = class;
TV00841568 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Integer;
  procedure sub_00841568(A: Integer);
end;
function dep_00705944: Integer;
function dep_0070AC48(P0: Integer; P1: Integer): Integer;
procedure dep_0070AC58(P0: Integer; P1: Integer; P2: Integer);
implementation
function dep_00705944: Integer;
begin Result := 0; end;
function dep_0070AC48(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
procedure dep_0070AC58(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure TV00841568.sub_00841568(A: Integer);
begin
  if F38 = 0 then Exit;
  if F34 = 0 then begin
F34 := dep_0070AC48(dep_00705944, F38);
end;
  if F34 = 0 then Exit;
  dep_0070AC58(dep_00705944, F34, A);
end;
end.
