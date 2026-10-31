library SaveStateProbe;
uses C3TerrainState,C3TerrainTypes,Classes,C3PlayerGraph,C3PakFiles,C3OSWUtilities,C3MachineIO,C3DecalIO;
procedure LoadPlayer(Player:TPlayerPayload;Stream:Pointer);stdcall;begin Player.Load(Stream);Player.Services.FinishLoad;end;
function PakMethods(Pak:TPak;Files:TPakCollection;S:TPakFileStream):Integer;stdcall;begin Pak.Load;Pak.Clear;Files.Clear;Result:=Files.FindFile('x').Find('x')+S.Seek(0,0);end;
procedure TouchPak(P:TPak;C:TPakCollection;S:TPakFileStream;L:Classes.TStrings);stdcall;
begin
 C:=TPakCollection.Create;P:=C.Ensure('x');P:=C.FindPak('x');C.RemoveLast;C.ListFiles('*',L);P.ListFiles('*',L);P.Open(0,False);P.Normalize('x');P.EntryName(0);C.OpenFile('x',False);C.Item(0);C.FindFile('x');
 S:=TPakFileStream.Create(P,P.Table[0],False);S.Size:=S.Size;S.Seek(Int64(0),Classes.soBeginning);XorBuffer(nil,0,0);
end;
function TouchUtilities(Stream:TStream;const S:AnsiString):Integer;stdcall;
var A,B:Integer;E:Extended;V:C3OSWUtilities.TVector3;W:C3OSWUtilities.TVector4;
begin
 ReadLine(Stream);WriteLine(Stream,S);TryReal(S,E);ReadReal(S,0);RealText(0);SqrtTable;WriteTextFile(S,S);ReadTextFile(S);CharRange(WideString(S),A,B);IsHexChar('A');StripHex(S);IsHex(S);HexByteCount(S);ColorHex(W);Color3(S,V);Color4(S,W);Result:=0;
end;
procedure TouchIO(M:C3MachineIO.TMachine;V:C3MachineIO.TValues;D:C3DecalIO.TDecal;S:TStream;P:TPlayerPayload);stdcall;
begin M.FindIndex('x');V.Load(S,M);D.Load(S);P.Commands.Load(S,0);C3MachineIO.TState.Create;ReadValueText(S);end;
procedure TouchTerrain(D:TTerrainData;S:TStream;R:TTerrainRender);stdcall;
var C:C3TerrainTypes.TCell;begin C:=D.Cell(0,0);D.SetCell(0,0,C);D.Load(S,False);R.Update;R.RebuildMesh;end;
procedure TouchPlayerLookups(P:TPlayerPayload;All:TPlayers);stdcall;
begin P.FindObject('x');All.RuntimeServices;All.FindPlayer('x');All.FindObject('x','y');All.GlobalObject(0);DecodeGroupHandle(0,All);end;
exports TouchPlayerLookups,TilesInfo,CellsInfo,HeightsInfo,BlocksInfo,ExtraAInfo,ExtraBInfo,TouchTerrain,TouchIO,BreakpointsInfo,TouchUtilities,TouchPak,LoadPlayer,PlayerSideAddress,EntryArrayInfo,CopyEntry,PakMethods;
begin end.
