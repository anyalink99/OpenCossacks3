unit GB0071108C;
interface
type
TV0071108C = class;
TW0071108C_1 = class;
TV0071108C = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW0071108C_1;
  Pad1: array[0..103] of Byte;
  FD8: Integer;
  FDC: Integer;
  FE0: Integer;
  FE4: Integer;
  procedure sub_0071108C(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer);
end;
TW0071108C_1 = class(TObject)
  procedure dep_00732040;
end;
implementation
procedure TW0071108C_1.dep_00732040;
begin end;
procedure TV0071108C.sub_0071108C(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer);
begin
  FD8 := S1;
  FDC := S0;
  FE0 := S3;
  FE4 := S2;
  F6C.dep_00732040;
end;
end.
