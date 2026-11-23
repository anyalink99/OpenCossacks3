unit GB00506204;
{$G+}
interface
uses GC00506204;
type
TW00506204_0 = class;
TW00506204_1 = class;
TW00506204_2 = class;
TW00506204_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
end;
TW00506204_1 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW00506204_2;
end;
TW00506204_2 = class(TObject)
  procedure dep_0088F8A8(P0: Integer; P1: Integer; P2: Integer);
end;
TV00506204 = class(TObject) procedure sub_00506204(A: TW00506204_0; B: TW00506204_1); end;
procedure dep_004AFE44(P0: Integer; P1: Integer; P2: Integer); stdcall;
implementation
procedure TW00506204_0.V0;
begin end;
procedure TW00506204_0.V1;
begin end;
procedure TW00506204_0.V2;
begin end;
procedure TW00506204_0.V3;
begin end;
procedure TW00506204_0.V4;
begin end;
function TW00506204_0.V5: Integer;
begin Result := 0; end;
procedure TW00506204_2.dep_0088F8A8(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure dep_004AFE44(P0: Integer; P1: Integer; P2: Integer); stdcall;
begin end;
procedure TV00506204.sub_00506204(A: TW00506204_0; B: TW00506204_1);
begin
  if dep_00901B35 = 0 then Exit;
  dep_00902170(33985);
  B.F64.dep_0088F8A8(1, 3553, A.V5);
  dep_004AFE44(8960, 8704, 8448);
  dep_00902170(33984);
end;
end.
