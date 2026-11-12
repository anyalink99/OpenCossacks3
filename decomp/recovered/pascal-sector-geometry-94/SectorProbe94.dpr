library SectorProbe94;
uses SectorGeometry94;
const Entries:array[0..8]of Pointer=(@TSector94.Create,@TSector94.AddGroup,@TSector94.GetGroup,@TSector94.Stitch,@TSector94.ListHandle,@TFaceGroup94.Create,@TBuildContext94.AppendQuad,@TBuildContext94.AppendVertex,@TBuildContext94.Query);
function Keep(I:Integer):Pointer;begin Result:=Entries[I];end;
function ContextClass:TClass;begin Result:=TBuildContext94;end;
function SectorClass:TClass;begin Result:=TSector94;end;
exports Keep,ContextClass,SectorClass;begin end.
