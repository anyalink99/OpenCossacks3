program EditChecks;
{$APPTYPE CONSOLE}
uses SysUtils, C3ReplayPackages;
var P: TXPackageView;
begin
  P := TXPackageView.Create;
  try
    P.InitializeOwnedFixture;
    if not P.WriteInt24($ABCDEF) then Halt(1);
    if (P.DataSize <> 2) or (P.Bytes[14] <> $EF) or (P.Bytes[15] <> $CD) or (P.Bytes[16] <> 0) then Halt(2);
    Writeln('Edited Int24 fixture checks: 5');
  finally P.Free; end;
end.
