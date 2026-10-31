program SaveStateChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,Math,C3ObjectGraph,C3PakTypes,C3PakFiles,C3TerrainTypes,C3TerrainState,
 C3OSWUtilities,C3MachineIO;
const ExpectedFlagF0=False;
var Checks:Integer;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.CreateFmt('Check %d failed',[Checks]);end;
procedure PakChecks;
var P:TPak;S:TPakFileStream;M:TMemoryStream;E:TPakEntry;Data,Original:array[0..128]of Byte;
 I,J,N,Cache,Encrypted:Integer;B:array[0..140]of Byte;Names:TStringList;
begin
 C3ObjectGraph.GraphFixtureModels:=True;C3PakFiles.FixtureMode:=True;C3PakFiles.NativeStringsClass:=TStringList;NativeMemoryClass:=TPakMemory;NativeFileClass:=TPakFileStream;
 for I:=0 to High(Data)do Original[I]:=(I*37+11)and 255;
 P:=TPak.Create(nil,'assets\\demo.pak');M:=TMemoryStream.Create;Names:=TStringList.Create;
 try
  Check(P.Header.Magic='PACK');Check(P.Header.TableOffset=24);Check(P.Names.Sorted);Check(P.Names.Duplicates=dupAccept);
  Check(P.Normalize('textures\\stone.dds')='.\textures\stone.dds');
  for Encrypted:=0 to 1 do for Cache:=0 to 1 do begin
   Data:=Original;if Encrypted=1 then XorBuffer(@Data,0,Length(Data));M.Clear;M.WriteBuffer(Data,Length(Data));
   E.Name:='.\test.bin';E.Offset:=0;E.Size:=Length(Data);E.Stream:=M;E.Flags:=Encrypted;
   P.Active:=nil;S:=TPakFileStream.Create(P,E,Cache=1);
   try
    Check(S.Size=129);Check(S.Seek(Int64(-100),soBeginning)=0);
    for I:=0 to 128 do begin
     Check(S.Seek(Int64(I),soBeginning)=I);FillChar(B,SizeOf(B),$CC);N:=S.Read(B,17);Check(N=Min(17,129-I));
     for J:=0 to N-1 do Check(B[J]=Original[I+J]);Check(B[N]=$CC);
    end;
    Check(S.Seek(Int64(9999),soBeginning)=129);Check(S.Read(B,1)=0);
    Check(S.Seek(Int64(-5),soEnd)=124);Check(S.Read(B,140)=5);Check(S.Seek(Int64(-2),soCurrent)=127);
    Check(S.Read(B,0)=0);
   finally FreeFixtureCache(S);S.Free;end;
  end;
  SetLength(P.Table,3);P.Header.Count:=3;P.Table[0].Name:='.\textures\a.dds';P.Table[1].Name:='.\textures\b.dds';P.Table[2].Name:='.\textures\a.dds';
  P.LinearSearch:=True;Check(P.Find('textures\a.dds')=2);Check(P.Find('missing')=-1);
  P.LinearSearch:=False;Check(P.Find('textures\b.dds')=1);Check(P.Find('missing')=-1);
  P.ListFiles('.\textures\*.dds',Names);Check(Names.Count=2);Check(Names.IndexOf('a.dds')>=0);Check(Names.IndexOf('b.dds')>=0);
 finally P.Header.Count:=0;P.Table:=nil;P.Names.Free;P.Free;M.Free;Names.Free;end;
end;
procedure PakFileChecks;
var F:TFileStream;P:TPak;H:TPakHeader;D:TPakDiskEntry;Name,FileName:AnsiString;
 Magic,Mode,N,Handle:Integer;S:TStream;B:Byte;
begin
 FileName:=IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)))+'owned-pak-fixture.bin';
 for Magic:=0 to 1 do for Mode:=0 to 1 do begin
  FillChar(H,SizeOf(H),0);if Magic=0 then H.Magic:='PACK'else H.Magic:='PACZ';
  H.Mode:=Mode;H.TableOffset:=25;H.Count:=1;FillChar(D,SizeOf(D),0);D.Offset:=24;D.Size:=1;Name:='.\test.bin';D.NameLength:=Length(Name);D.Flags:=0;
  F:=TFileStream.Create(FileName,fmCreate);
  try F.WriteBuffer(H,24);B:=123;F.WriteBuffer(B,1);if Mode>0 then begin XorBuffer(@D,0,24);XorBuffer(@Name[1],24,Length(Name));end;
   F.WriteBuffer(D,24);F.WriteBuffer(Name[1],Length(Name));
  finally F.Free;end;
  NativeHandleClass:=THandleStream;P:=TPak.Create(nil,FileName);Handle:=-1;
  try P.Load;Handle:=P.Stream.Handle;Check(P.Header.Count=1);Check(P.Table[0].Name='.\test.bin');Check(P.Table[0].Size=1);
   S:=P.Open(0,False);try Check(S.Read(B,1)=1);Check(B=123);finally S.Free;end;
   Check(P.Open(-1,False)=nil);Check(P.Open(2,False)=nil);
  finally P.Clear;P.Names.Free;P.Free;if Handle<>-1 then FileClose(Handle);end;
 end;
 DeleteFile(FileName);
end;
var GeometryCalls:Integer;FirstX,FirstY,FirstZ:Single;
procedure Geometry(Target:TTerrainPosition;Axis:Integer;X,Y,Z:Single);
begin
 Inc(GeometryCalls);if GeometryCalls=1 then begin Check(Axis=0);FirstX:=X;end;
 if GeometryCalls=2 then begin Check(Axis=1);FirstY:=X;end;
 if GeometryCalls=3 then begin Check(Axis=2);FirstZ:=X;end;
end;
procedure TerrainChecks;
var D:TTerrainData;A:TTerrainArchive;R:TTerrainRender;M:TMemoryStream;C:TCell;T:TTile;Old:TLegacyTile;
 V:Single;W,H,I,J,Legacy:Integer;
begin
 C3TerrainState.FixtureMode:=True;C3TerrainState.FixtureGeometry:=Geometry;
 New(DefaultCell);New(DefaultTile);FillChar(DefaultCell^,SizeOf(TCell),0);DefaultCell.A:=-7;FillChar(DefaultTile^,SizeOf(TTile),0);DefaultTile.Extra.X:=4;
 D:=TTerrainData.Create;M:=TMemoryStream.Create;
 try
  D.BlockSize:=2;
  for Legacy:=0 to 1 do begin
   M.Clear;W:=3;H:=2;M.WriteBuffer(W,4);M.WriteBuffer(H,4);
   for I:=0 to W do for J:=0 to H do begin V:=I*10+J+0.25;M.WriteBuffer(V,4);end;
   for I:=0 to W-1 do for J:=0 to H-1 do begin
    FillChar(T,SizeOf(T),0);T.Material:=I*10+J;T.Flag:=Byte(J);T.Extra.X:=99;
    if Legacy=1 then begin Old.Material:=T.Material;Old.Flag:=T.Flag;M.WriteBuffer(Old,5);end else M.WriteBuffer(T,24);
    C.A:=I;C.B:=J;C.C:=100+I*10+J;C.Dirty:=False;M.WriteBuffer(C,13);
   end;
   M.Position:=0;D.Load(M,Legacy=1);Check(M.Position=M.Size);Check(D.Width=W);Check(D.Height=H);Check(not D.Ready);Check(D.Dirty);
   for I:=0 to W do for J:=0 to H do Check(D.Heights[I,J]=I*10+J+0.25);
   for I:=0 to W-1 do for J:=0 to H-1 do begin C:=D.Cell(I,J);Check(C.A=I);Check(C.B=J);Check(C.Dirty);Check(D.Tiles[I,J].Material=I*10+J);
    if Legacy=1 then Check(D.Tiles[I,J].Extra.X=4)else Check(D.Tiles[I,J].Extra.X=99);
   end;
   Check(D.Cell(-1,0).A=-7);Check(D.Cell(W,0).A=-7);Check(D.Cell(0,H).A=-7);
   C.A:=777;D.Ready:=True;D.Dirty:=False;D.Blocks[0,1].Valid:=True;D.SetCell(0,0,C);
   Check(D.Cell(0,0).A=777);Check(not D.Ready);Check(D.Dirty);Check(not D.Blocks[0,1].Valid);
   I:=FixtureUpdates;D.SetCell(-1,0,C);Check(FixtureUpdates=I);
  end;
 finally D.Free;M.Free;Dispose(DefaultCell);Dispose(DefaultTile);DefaultCell:=nil;DefaultTile:=nil;end;
 R:=TTerrainRender.Create;A:=TTerrainArchive.Create;
 try
  R.Archive:=nil;GeometryCalls:=0;R.Update;Check(GeometryCalls=0);
  for I:=0 to 7 do begin R.Views[I]:=TTerrainView.Create;R.Views[I].ScaleA:=TTerrainPosition.Create;R.Views[I].ScaleB:=TTerrainPosition.Create;R.Views[I].Position:=TTerrainPosition.Create;end;
  R.Archive:=A;A.Width:=32;A.Height:=20;R.Size:=40;R.Dimension:=5;R.FlagF0:=True;GeometryCalls:=0;R.Update;
  Check(GeometryCalls=56);Check(FirstX=-20);Check(FirstY=20.5);Check(FirstZ=5);Check(R.FlagF0=ExpectedFlagF0);
  for I:=0 to 7 do Check(dfUpdate in R.DirtyFlags[I]);
 finally for I:=0 to 7 do if R.Views[I]<>nil then begin R.Views[I].ScaleA.Free;R.Views[I].ScaleB.Free;R.Views[I].Position.Free;R.Views[I].Free;end;R.Free;A.Free;end;
end;
procedure UtilitiesChecks;
var I,A,B:Integer;X:Extended;M:TMemoryStream;S:AnsiString;
begin
 C3OSWUtilities.FixtureMode:=True;
 for I:=0 to 255 do Check(IsHexChar(AnsiChar(I))=((I>=48)and(I<=57)or(I>=65)and(I<=70)or(I>=97)and(I<=102)));
 CharRange(WideString('Az09'),A,B);Check(A=Ord('0'));Check(B=Ord('z'));CharRange('',A,B);Check(A=0);Check(B=0);
 Check(TryReal('-12.5e2',X));Check(Abs(X+1250)<0.001);Check(not TryReal('q',X));Check(ReadReal('q',17)=17);
 M:=TMemoryStream.Create;
 try S:='first';WriteLine(M,S);S:='second';WriteLine(M,S);M.Position:=0;Check(ReadLine(M)='first');Check(ReadLine(M)='second');finally M.Free;end;
end;
begin
 try Check(SizeOf(TPakEntry)=32);Check(SizeOf(TPakDiskEntry)=24);Check(SizeOf(TPakHeader)=24);Check(TPak.InstanceSize=64);Check(TPakFileStream.InstanceSize=56);Check(TPakCollection.InstanceSize=8);Check(SizeOf(TCell)=13);Check(SizeOf(TTile)=24);Check(SizeOf(TBlock)=12);PakChecks;PakFileChecks;TerrainChecks;UtilitiesChecks;WriteLn('checks ',Checks,' models ',C3PakFiles.FixtureCalls+C3TerrainState.FixtureCalls+C3OSWUtilities.FixtureCalls);
 except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message);Halt(1);end;end;
end.
