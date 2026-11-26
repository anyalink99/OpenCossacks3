unit GB005F4AB8;
interface
type
TNE = procedure(Sender: TObject) of object;
TS = class(TObject)
  procedure dep_005F629C;
end;
TX = class(TObject)
  Pad0: array[0..$280-5] of Byte;
  F280: Integer;
  Pad1: array[0..3] of Byte;
  F288: TNE;
  Pad2: array[0..$2AC-$290-1] of Byte;
  F2AC: TS;
  function dep_005F4BB8(D: Integer): Integer;
  procedure dep_00867DA4(B: Byte);
  procedure dep_00869F38(A, B: Byte; C, D: Integer);
  procedure sub_005F4AB8(A, B: Byte; C, D: Integer);
end;
implementation
procedure TS.dep_005F629C; begin end;
function TX.dep_005F4BB8(D: Integer): Integer; begin Result := 0; end;
procedure TX.dep_00867DA4(B: Byte); begin end;
procedure TX.dep_00869F38(A, B: Byte; C, D: Integer); begin end;
procedure TX.sub_005F4AB8(A, B: Byte; C, D: Integer);
begin
  F280 := dep_005F4BB8(D);
  if Assigned(F288) then F288(Self);
  if F2AC <> nil then F2AC.dep_005F629C;
  dep_00867DA4(10);
  dep_00869F38(A, B, C, D);
end;
end.
