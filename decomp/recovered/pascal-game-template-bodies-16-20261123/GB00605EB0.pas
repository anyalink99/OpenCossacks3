unit GB00605EB0;
interface
type
TV00605EB0 = class;
TW00605EB0_1 = class;
TV00605EB0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00605EB0_1;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  function dep_00605D68: Integer;
  procedure sub_00605EB0;
end;
TW00605EB0_1 = class(TObject)
  function dep_0060590C(P0: Integer): Integer;
end;
procedure dep_006056D8(P0: Integer; P1: Integer);
implementation
function TV00605EB0.dep_00605D68: Integer;
begin Result := 0; end;
function TW00605EB0_1.dep_0060590C(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_006056D8(P0: Integer; P1: Integer);
begin end;
procedure TV00605EB0.sub_00605EB0;
begin
  if F14 < 0 then Exit;
  if F14 >= dep_00605D68 then Exit;
  dep_006056D8(FC.dep_0060590C(F14), 0);
end;
end.
