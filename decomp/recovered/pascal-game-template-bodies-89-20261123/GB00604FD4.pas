//@TS.sub_00604FD4
unit GB00604FD4;
interface
type
TQ = class(TObject)
  procedure dep_00425D38;
end;
TS = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: TQ;
  Pad: array[$18..$2F] of Byte;
  F30: TObject;
  Pad2: array[$34..$57] of Byte;
  F58: Integer;
  procedure dep_006056D8(P: Pointer);
  procedure dep_00604EF8;
  procedure sub_00604FD4;
end;
implementation
procedure TQ.dep_00425D38; begin end;
procedure TS.dep_006056D8(P: Pointer); begin end;
procedure TS.dep_00604EF8; begin end;
procedure TS.sub_00604FD4;
begin
  dep_006056D8(nil);
  F14.dep_00425D38;
  if F30 <> nil then begin
    F30.Free;
    F30 := nil;
  end;
  F58 := -1;
  dep_00604EF8;
end;
end.
