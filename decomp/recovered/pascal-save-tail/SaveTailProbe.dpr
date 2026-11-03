library SaveTailProbe;
uses C3SaveTail,C3TailDescriptors,C3TailTerrain,Types;
procedure Retain(T:TTrackListsTail;D:TDecalsTail;R:TReplayTail;C:TCompositeTail;V:TCameraViewTail;K:TCameraTail;A:TTerrainTail;L:TLibraryTail;E:TEnvironmentTail;Pool:TPoolTail;S:TScenarioTail);
var TD:TDataTail;DC:TConstantTail;DV:TVariableTail;VP:TPoint;VV:Variant;SA:TStreamArg;BA:TBinaryArg;
begin TD:=nil;SA.Value:=nil;TD.SaveTail(SA);DC:=TConstantTail(TConstantTail.NewInstance);VP.X:=0;VP.Y:=0;VV:=0;DC.SetValueTail(VV);DV:=TVariableTail.CreateTail('',[],nil,nil,0,VP);SA.Value:=nil;BA.Value:=False;
 PackWordsTail(0,0);PackFlagsTail(0,0);T.LoadTail(SA);D.LoadTail(SA);R.PackageTail(0);
 C.SetA0Tail(0);C.SetACTail(0);C.SetB4Tail(0);C.SetC0Tail(0);C.SetModeTail(0);
 V.SetA4Tail(0);V.SetACTail(0);V.SetB0Tail(False);V.SetF0Tail(0);
 K.TargetXTail;K.TargetYTail;K.TargetZTail;A.TileTail(0,0);L.SaveTail(nil,BA);E.ItemTail(0);Pool.ItemTail(0);S.ItemTail(0);
end;
begin Retain(nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil);end.
