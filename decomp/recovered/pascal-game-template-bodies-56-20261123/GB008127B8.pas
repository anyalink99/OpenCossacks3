unit GB008127B8;
interface
type
TV008127B8 = class;
TV008127B8 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: Integer;
  procedure sub_008127B8;
end;
procedure dep_00812E34;
procedure dep_00812AE0(P0: Pointer; P1: TObject); stdcall;
implementation
procedure dep_00812E34;
begin end;
procedure dep_00812AE0(P0: Pointer; P1: TObject); stdcall;
begin end;
procedure TV008127B8.sub_008127B8;
begin
  if FAC <> 0 then Exit;
  FAC := 0;
  dep_00812AE0(@dep_00812E34, Self);
end;
end.
