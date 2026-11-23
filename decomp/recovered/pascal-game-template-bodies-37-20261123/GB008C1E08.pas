unit GB008C1E08;
interface
type
TW008C1E08_0 = class;
TV008C1E08 = class;
TW008C1E08_0 = class(TObject)
  Pad0: array[0..363] of Byte;
  F170: Boolean;
end;
TV008C1E08 = class(TObject)
  Pad0: array[0..791] of Byte;
  F31C: TW008C1E08_0;
  procedure dep_004768D4(P0: Byte);
  procedure sub_008C1E08;
end;
procedure dep_004768D4(P0: Integer);
implementation
procedure TV008C1E08.dep_004768D4(P0: Byte);
begin end;
procedure dep_004768D4(P0: Integer);
begin end;
procedure TV008C1E08.sub_008C1E08;
begin
  if F31C.F170 then begin
dep_004768D4(3);
Exit;
end;
  dep_004768D4(0);
end;
end.
