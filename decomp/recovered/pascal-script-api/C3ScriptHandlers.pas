unit C3ScriptHandlers;
{ Linkage identity type only: no VM callback code is implemented here.
  Per-unit symbolic cells are never installed or credited. Their addresses
  are resolved to original native entries by complete named linking proof. }
{$C-}{$R-}
interface
type
 TNativeHandlerIdentity=packed record LinkerIdentity:Cardinal;end;
 PNativeHandlerIdentity=^TNativeHandlerIdentity;
implementation
end.
