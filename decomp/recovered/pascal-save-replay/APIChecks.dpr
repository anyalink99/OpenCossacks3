program APIChecks;
{$APPTYPE CONSOLE}
uses SysUtils, Classes, C3ReplayPackages, C3ReplayNative, C3ReplayAPI;
type
  TFixturePackage = class(TXScriptPackageView)
    procedure SetTag(Value: Cardinal);
  end;
var Checks: Integer;
procedure TFixturePackage.SetTag(Value: Cardinal);
begin FUnknown04 := Value; end;
procedure Check(Value: Boolean);
begin
  Inc(Checks);
  if not Value then raise Exception.CreateFmt('API check %d failed', [Checks]);
end;
procedure NullPackages;
var I: Integer; S: AnsiString;
begin
  for I := 0 to 127 do begin
    Check(not RecordCustomWriteBeginBitFields);
    Check(not RecordCustomWriteBit(True));
    Check(not RecordCustomWriteEndBitFields);
    Check(not RecordCustomWriteString('abc'));
    Check(not RecordCustomWriteShortString('abc'));
    Check(not RecordCustomWriteInteger(I));
    Check(not RecordCustomWriteInt24(I));
    Check(not RecordCustomWriteSmallInt(-3));
    Check(not RecordCustomWriteWord(65535));
    Check(not RecordCustomWriteByte(255));
    Check(not RecordCustomWriteBoolean(True));
    Check(not RecordCustomWriteFloat(1.25));
    Check(not RecordCustomWritePackedFloat(0.5, 0, 1));
    Check(not RecordCustomWriteBuffer(I, 4));
    Check(not RecordCustomBeginReadBitFields);
    Check(not RecordCustomReadBit);
    Check(not RecordCustomEndReadBitFields);
    S := 'Previously allocated string'; S := RecordCustomReadString; Check(S = '');
    S := 'Previously allocated string'; S := RecordCustomReadShortString; Check(S = '');
    Check(RecordCustomReadInteger = 0);
    Check(RecordCustomReadInt24 = 0);
    Check(RecordCustomReadSmallInt = 0);
    Check(RecordCustomReadWord = 0);
    Check(RecordCustomReadByte = 0);
    Check(not RecordCustomReadBoolean);
    Check(RecordCustomReadFloat = 0);
    Check(RecordCustomReadPackedFloat(-1, 1) = 0);
    Check(not RecordCustomReadBuffer(I, 4));
    Check(RecordCustomGetReadPackageSize = 0);
    Check(RecordCustomGetWritePackageSize = 0);
  end;
end;
procedure Paths;
var P: TXProfileView;
begin
  P := TXProfileView.Create;
  try
    FixtureProfileRoot := 'C:\Owned\Profiles\';
    P.ProfileName := 'Player'; CustomDirectory := '\custom\';
    Check(P.ResolveMap('battle') = 'C:\Owned\Profiles\Player\saves\battle.map');
    Check(P.ResolveMap('battle.MAP') = 'C:\Owned\Profiles\Player\saves\battle.MAP');
    Check(P.ResolveReplay('battle') = 'C:\Owned\Profiles\Player\replays\battle.rep');
    Check(P.ResolveReplay('battle.REP') = 'C:\Owned\Profiles\Player\replays\battle.REP');
    Check(P.ResolveReplay('battle.rep ') = 'C:\Owned\Profiles\Player\replays\battle.rep.rep');
    Check(P.ResolveReplay('..\battle') = 'C:\Owned\Profiles\Player\replays\..\battle.rep');
    Check(P.ResolveCustom('custom') = 'C:\Owned\Profiles\Player\custom\custom.map');
    FixtureRoot.SubManager.Profile := P;
    UserProfileLoadMap('battle');
    Check(FixtureRoot.SubManager.LoadNeeded);
    Check(FixtureRoot.SubManager.LoadFileName = P.ResolveMap('battle'));
    FixtureRoot.SubManager.LoadNeeded := False;
    UserProfileLoadReplay('battle');
    Check(FixtureRoot.SubManager.LoadNeeded);
    Check(FixtureRoot.SubManager.LoadFileName = P.ResolveReplay('battle'));
    UserProfileLoadCustom('custom');
    Check(FixtureRoot.SubManager.LoadFileName = P.ResolveCustom('custom'));
  finally FixtureRoot.SubManager.Profile := nil; P.Free; end;
end;
procedure Writers;
var P: TXScriptPackageView; I: Integer; V: Single;
begin
  P := TXScriptPackageView.Create;
  try
    P.InitializeOwnedFixture;
    FixtureRoot.SubManager.RecordManager.WritePackage := P;
    Check(RecordCustomWriteBeginBitFields);
    for I := 0 to 8 do Check(RecordCustomWriteBit(True));
    Check(RecordCustomWriteEndBitFields);
    Check(P.Bytes[14] = 255); Check(P.Bytes[15] = 1);
    Check(RecordCustomGetWritePackageSize = 2);
    for I := 0 to 511 do begin
      Check(RecordCustomWriteInteger(I));
      Check(PInteger(@P.Bytes[16+4*I])^ = I);
    end;
    V := P.DataSize;
    Check(RecordCustomWritePackedFloat(-5, 0, 1));
    Check(RecordCustomWritePackedFloat(0.5, 0, 1));
    Check(RecordCustomWritePackedFloat(5, 0, 1));
    I := Trunc(V) + 14;
    Check(P.Bytes[I] = 0); Check(P.Bytes[I+1] = 0);
    Check(P.Bytes[I+2] = 0); Check(P.Bytes[I+3] = 128);
    Check(P.Bytes[I+4] = 255); Check(P.Bytes[I+5] = 255);
  finally FixtureRoot.SubManager.RecordManager.WritePackage := nil; P.Free; end;
end;
procedure Contexts;
var C: TXStateMachineView; G: TXGUIView; M: TXMapHolderView;
begin
  C := TXStateMachineView.Create; G := TXGUIView.Create; M := TXMapHolderView.Create;
  try
    FixtureContext := C; FixtureGUI := G; G.Context := C; M.Context := C;
    FixtureRoot.CurrentContext := C; FixtureRoot.SubManager.MapHolder := M;
    Check(RecordCustomBegin('abc')); Check(FixtureLastContext = C); Check(FixtureLastState = 3);
    Check(RecordCustomBeginGUI('abcd')); Check(FixtureLastContext = C); Check(FixtureLastState = 4);
    Check(RecordCustomBeginMap('abcde')); Check(FixtureLastContext = C); Check(FixtureLastState = 5);
    Check(not RecordCustomBeginStateMachine(0, 'x'));
    Check(RecordCustomBeginStateMachine(1, 'abcdef')); Check(FixtureLastContext = C); Check(FixtureLastState = 6);
    FixtureCustomEnds := 0; RecordCustomEnd; Check(FixtureCustomEnds = 1);
  finally
    FixtureRoot.CurrentContext := nil; FixtureRoot.SubManager.MapHolder := nil;
    FixtureContext := nil; FixtureGUI := nil; M.Free; G.Free; C.Free;
  end;
end;
procedure FileCallbacks;
var Sub: TXReplaySubView; Holder: TXMapHolderView; Workers: TXPathWorkersView; Raised: Boolean;
begin
  Sub := TXReplaySubView.Create; Holder := TXMapHolderView.Create; Workers := TXPathWorkersView.Create;
  try
    Sub.MapHolder := Holder; Holder.Workers := Workers;
    FixtureEvents := ''; FixtureFailWrite := False; FixtureFailOpen := False;
    Sub.SaveReplayToFile('owned-memory-only', 'owned-map');
    Check(FixtureEvents = 'USOWFRu');
    FixtureEvents := ''; FixtureFailWrite := True; Raised := False;
    try Sub.SaveReplayToFile('owned-memory-only', 'owned-map'); except Raised := True; end;
    Check(Raised); Check(FixtureEvents = 'USOWFRu');
    FixtureEvents := ''; FixtureFailWrite := False; FixtureFailOpen := True; Raised := False;
    try Sub.SaveReplayToFile('owned-memory-only', 'owned-map'); except Raised := True; end;
    Check(Raised); Check(FixtureEvents = 'USO');
  finally FixtureFailOpen := False; Workers.Free; Holder.Free; Sub.Free; end;
end;
procedure RecordContainer;
var Manager: TXReplayManagerView; List: TXPacketCollectionView; Meta: TXReplayMetadataView;
    Stream: TMemoryStream; P0, P1: TFixturePackage; I: Integer; Data: PPackageByteArray;
begin
  Manager := TXReplayManagerView.Create; List := TXPacketCollectionView.Create;
  Meta := TXReplayMetadataView.Create; Stream := TMemoryStream.Create;
  P0 := TFixturePackage.Create; P1 := TFixturePackage.Create;
  try
    Manager.Packages := List; Manager.Metadata := Meta;
    Manager.CurrentTimestamp := 1.25; Manager.Value13C := $10203040;
    Manager.Value140 := -1; Manager.Value144 := 7;
    P0.SetTag($12345678); P1.SetTag($23456789);
    SetLength(FixturePackets, 2); FixturePackets[0] := P0; FixturePackets[1] := P1; List.Count := 2;
    Manager.SaveRecordToStream(Stream); Check(Stream.Size = 131);
    Data := Stream.Memory;
    Check(Data^[0] = $4D);
    Check(PDouble(Integer(Data)+1)^ = 1.25);
    Check(PInteger(Integer(Data)+9)^ = $10203040);
    Check(PInteger(Integer(Data)+13)^ = -1);
    Check(PInteger(Integer(Data)+17)^ = 7);
    for I := 21 to 116 do Check(Data^[I] = 0);
    Check(PInteger(Integer(Data)+117)^ = 2);
    Check(PInteger(Integer(Data)+121)^ = $12345678); Check(Data^[125] = $AB);
    Check(PInteger(Integer(Data)+126)^ = $23456789); Check(Data^[130] = $AB);
    Stream.Clear; List.Count := 0; Manager.SaveRecordToStream(Stream); Check(Stream.Size = 121);
    Check(PInteger(Integer(Stream.Memory)+117)^ = 0);
  finally SetLength(FixturePackets, 0); P1.Free; P0.Free; Stream.Free; Meta.Free; List.Free; Manager.Free; end;
end;
procedure ProfileSaves;
var P: TXProfileView; Holder: TXMapHolderView; Workers: TXPathWorkersView; I: Integer;
begin
  P := TXProfileView.Create; Holder := TXMapHolderView.Create; Workers := TXPathWorkersView.Create;
  try
    P.ProfileName := 'Player'; FixtureProfileRoot := 'C:\Owned\Profiles\';
    FixtureRoot.SubManager.Profile := P; FixtureRoot.SubManager.MapHolder := Holder; Holder.Workers := Workers;
    for I := 0 to 63 do begin
      FixtureEvents := ''; UserProfileSaveMap('slot');
      Check(FixtureEvents = 'DHBM'); Check(FixtureHideGUI);
      Check(FixtureLastFileName = P.ResolveMap('slot'));
      Check(FixtureLastDirectory = 'C:\Owned\Profiles\Player\saves\');
      FixtureEvents := ''; UserProfileSaveMapExt('slot', False);
      Check(FixtureEvents = 'DHBM'); Check(not FixtureHideGUI);
      FixtureEvents := ''; UserProfileSaveCustom('slot');
      Check(FixtureEvents = 'DHBC'); Check(FixtureLastFileName = P.ResolveCustom('slot'));
      FixtureEvents := ''; UserProfileSaveCustomExt('slot', False);
      Check(FixtureEvents = 'DHBC'); Check(not FixtureHideGUI);
      FixtureEvents := ''; UserProfileSaveReplay('slot', 'owned-map');
      Check(FixtureEvents = 'DHUSOWFRuR');
      FixtureFailWrite := True; FixtureEvents := '';
      UserProfileSaveMap('slot'); Check(FixtureEvents = 'DHB');
      FixtureEvents := ''; UserProfileSaveReplay('slot', 'owned-map');
      Check(FixtureEvents = 'DHUSOWFRu'); FixtureFailWrite := False;
      FixtureFailDirectory := True; FixtureEvents := '';
      UserProfileSaveCustom('slot'); Check(FixtureEvents = 'D');
      FixtureFailDirectory := False;
    end;
  finally
    FixtureRoot.SubManager.Profile := nil; FixtureRoot.SubManager.MapHolder := nil;
    Workers.Free; Holder.Free; P.Free;
  end;
end;
begin
  try
    Checks := 0;
    FixtureRoot := TXReplayRootView.Create;
    FixtureRoot.SubManager := TXReplaySubView.Create;
    FixtureRoot.SubManager.RecordManager := TXReplayManagerView.Create;
    try
      Check(Integer(@FixtureRoot.SubManager) - Integer(FixtureRoot) = $4C);
      Check(Integer(@FixtureRoot.SubManager.RecordManager) - Integer(FixtureRoot.SubManager) = $6C);
      Check(Integer(@FixtureRoot.SubManager.RecordManager.WritePackage) - Integer(FixtureRoot.SubManager.RecordManager) = $118);
      Check(Integer(@FixtureRoot.SubManager.RecordManager.ReadPackage) - Integer(FixtureRoot.SubManager.RecordManager) = $128);
      NullPackages; Paths; Writers; Contexts; FileCallbacks; RecordContainer; ProfileSaves;
    finally FixtureRoot.SubManager.RecordManager.Free; FixtureRoot.SubManager.Free; FixtureRoot.Free; FixtureRoot := nil; end;
    Writeln('Owned API/callback checks: ', Checks);
  except on E: Exception do begin Writeln(E.Message); Halt(1); end; end;
end.
