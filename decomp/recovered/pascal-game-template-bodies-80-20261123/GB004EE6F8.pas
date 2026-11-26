unit GB004EE6F8;
//M TX.sub_004EE6F8
interface
type
TC = class(TObject)
  Pad0: array[0..$34-$4-1] of Byte;
  F34: Boolean;
end;
TI = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TC;
  F10: Integer;
  Pad1: array[0..$60-$14-1] of Byte;
  F60: Boolean;
  procedure dep_004EE480(P: Integer);
end;
TX = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004EE808(I: Integer): TI;
  procedure sub_004EE6F8(P: Integer);
end;
var dep_008FC6B8: ^Boolean;
procedure dep_004BEF4C(M: Cardinal);
implementation
procedure TI.dep_004EE480(P: Integer); begin end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_004EE808(I: Integer): TI; begin Result := nil; end;
procedure dep_004BEF4C(M: Cardinal); begin end;
procedure TX.sub_004EE6F8(P: Integer);
var M: Cardinal; I: Integer;
begin
  P := P; P := P;
  if not dep_008FC6B8^ then Exit;
  M := 0;
  for I := 0 to dep_00425DDC - 1 do begin
    dep_004EE808(I).dep_004EE480(P);
    if dep_004EE808(I).F60 and (dep_004EE808(I).F10 > 0) and not dep_004EE808(I).FC.F34 then
      M := M or (1 shl dep_004EE808(I).F10);
  end;
  if M > 0 then dep_004BEF4C(M);
end;
end.
