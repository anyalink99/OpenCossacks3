unit WaterMaterialCaches84;
{$C-}{$R-}{$Q-}{$B-}
interface
uses WaterRuntimeTypes84;
type TEditableWaterRuntimeView=TWaterRuntimeView;
procedure KeepWaterMaterialCaches84;
implementation
var Runtime:TEditableWaterRuntimeView;
procedure KeepWaterMaterialCaches84;begin Runtime.SetMaterialLibrary(nil);Runtime.SetNormalMapName('');Runtime.SetDiffuseMapName('');Runtime.SetCustomMaterialName('');end;end.
