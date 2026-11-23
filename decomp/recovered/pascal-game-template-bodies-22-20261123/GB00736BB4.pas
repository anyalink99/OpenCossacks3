unit GB00736BB4;
interface
type
TW00736BB4_0 = class;
TV00736BB4 = class;
TW00736BB4_2 = class;
TW00736BB4_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
end;
TV00736BB4 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW00736BB4_2;
  Pad1: array[0..191] of Byte;
  FE8: Byte;
  function dep_00736B08: TW00736BB4_0;
  procedure dep_005BA784(P0: Integer);
  procedure sub_00736BB4(A: Integer);
end;
TW00736BB4_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
end;
implementation
procedure TW00736BB4_0.V0;
begin end;
procedure TW00736BB4_0.V1;
begin end;
procedure TW00736BB4_0.V2;
begin end;
function TV00736BB4.dep_00736B08: TW00736BB4_0;
begin Result := nil; end;
procedure TV00736BB4.dep_005BA784(P0: Integer);
begin end;
procedure TW00736BB4_2.V0;
begin end;
procedure TW00736BB4_2.V1;
begin end;
procedure TW00736BB4_2.V2;
begin end;
procedure TW00736BB4_2.V3;
begin end;
procedure TV00736BB4.sub_00736BB4(A: Integer);
begin
  dep_00736B08.V2;
  F24.V3;
  FE8 := 0;
  dep_005BA784(A);
end;
end.
