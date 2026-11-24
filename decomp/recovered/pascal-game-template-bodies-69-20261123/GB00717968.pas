unit GB00717968;
interface
type
TW00717968_0 = class;
TV00717968 = class;
TW00717968_2 = class;
TW00717968_0 = class(TObject)
  Pad0: array[0..328] of Byte;
  F14D: Boolean;
end;
TV00717968 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: TW00717968_2;
  function dep_007101F0: TW00717968_0;
  procedure sub_00717968(A: Byte);
end;
TW00717968_2 = class(TObject)
  procedure dep_0057D330(P0: Byte);
  procedure dep_0057D368(P0: Byte);
end;
implementation
function TV00717968.dep_007101F0: TW00717968_0;
begin Result := nil; end;
procedure TW00717968_2.dep_0057D330(P0: Byte);
begin end;
procedure TW00717968_2.dep_0057D368(P0: Byte);
begin end;
procedure TV00717968.sub_00717968(A: Byte);
begin
  if not dep_007101F0.F14D then begin
F54.dep_0057D330(A);
Exit;
end;
  F54.dep_0057D368(A);
end;
end.
