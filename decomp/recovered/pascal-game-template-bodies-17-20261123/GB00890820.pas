unit GB00890820;
interface
type
TV00890820 = class;
TV00890820 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(P0: TObject); virtual;
  procedure sub_00890820;
end;
implementation
procedure TV00890820.V0;
begin end;
procedure TV00890820.V1;
begin end;
procedure TV00890820.V2;
begin end;
procedure TV00890820.V3;
begin end;
procedure TV00890820.V4(P0: TObject);
begin end;
procedure TV00890820.sub_00890820;
begin
  F8 := (F8 - 1);
  if F8 > 0 then Exit;
  V4(Self);
end;
end.
