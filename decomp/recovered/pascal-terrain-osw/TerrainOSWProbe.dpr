library TerrainOSWProbe;
uses C3OSWProfiles,C3OSWErrors,C3TerrainNodes,C3TerrainBatches,C3TerrainMesh,C3TerrainDeps,C3OSWSerialization;
procedure Force;var V:TVector4;I:TInt4;M:TMask;S:AnsiString;W:WideString;begin
 MaskWeight(M);I.CornerBits;FlipCorner(M);I:=ColorBytes(1,2,3,4);Compatible(M,M);CombineA(M,M);CombineB(M,M);WithinBounds(1,2,3);V:=MakeVector4(1,2,3,4);MakeHeights(1,2,3,4,V);TGrid(nil).Changed(1,2,0);TProxy(nil).SetDefinition(nil);TDetailSetting(nil).SetDistance(1);TDetail(nil).Item(1);TDetail(nil).Refresh;MatchCorners(I,I,M,S);SpecialIndex(S);S:=StripHex(S);W:=DecodeUTF8(S);TDefinitionStore(nil).Initialize;TPlayerProfile(nil).Save(nil);TGUIControl(nil).Save(nil);TCycleCollection(nil).Read(nil);RaiseReadTypeError(nil);RaiseFilerError(nil,7);TBaseNode.Create(nil);TProxyNode.Create(nil);C3TerrainBatches.TCliffBatches(nil).Add(nil,nil,nil,nil,1);
end;
exports Force;
begin end.
