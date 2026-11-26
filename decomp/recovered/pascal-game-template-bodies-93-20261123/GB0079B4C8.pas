unit GB0079B4C8;
interface
type
TVec = record
  X, Y, Z: Single;
end;
TB = class(TObject)
  Pad0: array[0..$15-5] of Byte;
  F15: Boolean;
  Pad1: array[0..1] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
end;
TP = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TB;
  procedure Outer(A, B: Integer; var V: TVec);
end;
implementation
procedure TP.Outer(A, B: Integer; var V: TVec);
var Changed: Boolean;
  procedure sub_0079B4C8;
  begin
    if F34.F15 then
    begin
      if V.X < F34.F18 then
      begin
        V.X := F34.F18;
        Changed := True;
      end;
      if V.Z < F34.F20 then
      begin
        V.Z := F34.F20;
        Changed := True;
      end;
      if V.X > F34.F24 then
      begin
        V.X := F34.F24;
        Changed := True;
      end;
      if V.Z > F34.F2C then
      begin
        V.Z := F34.F2C;
        Changed := True;
      end;
    end;
  end;
begin
  Changed := False;
  sub_0079B4C8;
end;
end.
