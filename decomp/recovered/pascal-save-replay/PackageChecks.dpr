program PackageChecks;
{$APPTYPE CONSOLE}
uses SysUtils, C3ReplayPackages;
var
  Checks: Integer;
procedure Check(Value: Boolean);
begin
  Inc(Checks);
  if not Value then raise Exception.CreateFmt('Package check %d failed', [Checks]);
end;
procedure CheckBits(Count: Integer);
var
  P: TXPackageView;
  I, J, Expected, Payload: Integer;
begin
  P := TXPackageView.Create;
  try
    P.InitializeOwnedFixture;
    Check(P.DataSize = 0);
    Check(P.BeginBitFields);
    for I := 0 to Count - 1 do Check(P.WriteBit((I mod 3) = 1));
    Check(P.EndBitFields);
    Payload := (Count + 7) div 8;
    Check(P.DataSize = Payload);
    Check(PInteger(@P.Bytes[0])^ = Payload);
    for I := 0 to Payload - 1 do begin
      Expected := 0;
      for J := 0 to 7 do
        if (I * 8 + J < Count) and ((I * 8 + J) mod 3 = 1) then
          Expected := Expected or (1 shl J);
      Check(P.Bytes[14 + I] = Expected);
    end;
    Check(P.EndBitFields);
    Check(P.DataSize = Payload);
    for I := 4 to 13 do Check(P.Bytes[I] = 0);
  finally
    P.Free;
  end;
end;
procedure CheckPrimitives;
const
  Golden: array[0..15] of Byte =
    ($A5, 1, $78, $56, $34, $12, $EF, $CD, $AB, $FF, $FF, $FF,
     0, 0, $C0, $3F);
var
  P: TXPackageView;
  I: Integer;
begin
  P := TXPackageView.Create;
  try
    P.InitializeOwnedFixture;
    Check(P.WriteByte($A5));
    Check(P.WriteBoolean(True));
    Check(P.WriteInteger($12345678));
    Check(P.WriteInt24($ABCDEF));
    Check(P.WriteInt24(-1));
    Check(P.WriteFloat(1.5));
    Check(P.DataSize = SizeOf(Golden));
    for I := 0 to High(Golden) do Check(P.Bytes[14 + I] = Golden[I]);
    Check(P.WriteBytes(I, 0));
    Check(P.DataSize = SizeOf(Golden));
    for I := 0 to 8191 do Check(P.WriteInteger(I));
    Check(P.DataSize = SizeOf(Golden) + 8192 * 4);
    for I := 0 to 8191 do
      Check(PInteger(@P.Bytes[14 + SizeOf(Golden) + I * 4])^ = I);
  finally P.Free; end;
end;
begin
  try
    Checks := 0;
    Check(TXPackageView.InstanceSize = 24);
    CheckBits(0); CheckBits(1); CheckBits(7); CheckBits(8);
    CheckBits(9); CheckBits(31); CheckBits(255); CheckBits(4097);
    CheckPrimitives;
    Writeln('Owned package fixture checks: ', Checks);
  except
    on E: Exception do begin Writeln(E.Message); Halt(1); end;
  end;
end.
