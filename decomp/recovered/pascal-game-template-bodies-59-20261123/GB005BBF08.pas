unit GB005BBF08;
interface
type
TV005BBF08 = class;
TP005BBF08 = class(TObject) constructor Create; end;
TV005BBF08 = class(TP005BBF08)
  Pad0: array[0..155] of Byte;
  FA0: Integer;
  FA4: Integer;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Single;
  procedure dep_004CC3C0(P0: Byte);
  constructor Create;
end;
implementation
procedure TV005BBF08.dep_004CC3C0(P0: Byte);
begin end;
constructor TP005BBF08.Create;
begin end;
constructor TV005BBF08.Create;
begin
  inherited Create;
  FA0 := 0;
  FA4 := 0;
  FA8 := 0;
  FAC := 0;
  FB0 := 1050253722;
  FB4 := 1056964608;
  FB8 := 0.05000000074505806;
  dep_004CC3C0(1);
end;
end.
