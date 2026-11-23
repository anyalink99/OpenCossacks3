unit GB00863AF4;
interface
type
TV00863AF4 = class;
TW00863AF4_1 = class;
TV00863AF4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  Pad1: array[0..3] of Byte;
  F14: TW00863AF4_1;
  function dep_00863B54: Integer;
  procedure sub_00863AF4(A: Integer);
end;
TW00863AF4_1 = class(TObject)
  function dep_0089DF30(P0: Integer): Integer;
end;
implementation
function TV00863AF4.dep_00863B54: Integer;
begin Result := 0; end;
function TW00863AF4_1.dep_0089DF30(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00863AF4.sub_00863AF4(A: Integer);
begin
  if A >= 0 then begin
if A < dep_00863B54 then begin
F8 := F14.dep_0089DF30(A);
FC := A;
Exit;
end;
end;
  F8 := 0;
  FC := -1;
end;
end.
