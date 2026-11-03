library SaveClosureProbe;
uses C3TerrainMesh,C3ClosureNodes,C3ClosureSets,C3ClosureNames,C3ClosureTerrain,C3PlayerGraph,C3ClosurePlayerFactory,C3ClosurePlayers,C3ClosureValues,
 C3SaveTail,C3ClosurePackets,C3ClosureDescriptors,C3ClosureGraph;
{ Compile-only carrier. NEVER LOAD this DLL; no startup/facade code is installed. }
var ClassTokens:array[0..7]of TClass;
procedure Keep;
var LibraryTail:TDefinitionLibraryTail;Heights:C3TerrainMesh.TVector4;Context:C3ClosureNodes.TContextTail;NameArg:TNameHandle;SetNode:C3ClosureSets.TNodeTail;ByteValue:Byte;Data:TDataArg;SideAddress:Pointer;Player:C3ClosurePlayerFactory.TPlayer;
 Save:TPlayerSave;Graph:TPlayersGraph;Values:TValuesSave;Owner:TMachineArg;
 Node:C3ClosureNames.TNode;Terrain:TArchiveTail;Stream:TStreamArg;Packet:TPacketTail;Descriptor:TFunctionTail;Handle:TEncodedHandle;
begin
 LibraryTail:=nil;FillChar(Heights,SizeOf(Heights),0);LibraryTail.GetPatternTail('',0,Heights);Context:=nil;NameArg.Value:=0;Context.LoadNodesTail(nil,NameArg,False,False);SetNode:=nil;ByteValue:=0;SetNode.WriteSetTail('',[],ByteValue,1);
 ClassTokens[0]:=C3ClosurePlayerFactory.TPlayer;ClassTokens[1]:=TPlayerSave;ClassTokens[2]:=TPlayersGraph;ClassTokens[3]:=TPacketTail;ClassTokens[4]:=TFunctionTail;
 ClassTokens[5]:=C3ClosureNodes.TContextTail;ClassTokens[6]:=C3ClosureSets.TNodeTail;ClassTokens[7]:=TDefinitionLibraryTail;
 Node:=nil;Node.FullKeyTail;Terrain:=nil;Terrain.AttachWaterTail(nil);SideAddress:=PlayerSideAddress;Player:=C3ClosurePlayerFactory.TPlayer.Create(nil);
 Save:=nil;Graph:=nil;Values:=nil;Owner.Value:=nil;Stream.Value:=nil;
 Save.SaveTail(nil);Graph.ResolveTail;Values.SaveTail(Stream,Owner);
 Packet:=nil;Data.Value:=nil;Packet.ReadBytesTail(Data,0);Packet.LoadStreamTail(nil);Descriptor:=nil;Descriptor.FindTail('',0,False);
 FillChar(Handle,SizeOf(Handle),0);DecodeGroupTail(Handle,nil);
end;
begin Keep;end.
