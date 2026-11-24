unit GB0055E0E0I0;
interface
type
TW0055E0E0_0 = class;
TV0055E0E0 = class;
TW0055E0E0_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): Integer;
end;
TV0055E0E0 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TW0055E0E0_0;
  procedure dep_00890854(P0: Integer);
  procedure sub_0055E0E0(A: Integer);
end;
procedure dep_0055DDA4(P0: Integer);
implementation
function TW0055E0E0_0.dep_0089DF30(P0: Integer): Integer;
begin Result := 0; end;
procedure TV0055E0E0.dep_00890854(P0: Integer);
begin end;
procedure dep_0055DDA4(P0: Integer);
begin end;
procedure TV0055E0E0.sub_0055E0E0(A: Integer);
var I1: Integer;
begin
  for I1 := 0 to ((F38.FC) - 1) do begin
dep_0055DDA4(F38.dep_0089DF30(I1));
end;
  dep_00890854(A);
end;
end.
