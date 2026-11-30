unit MEa;
interface
uses GC0088F040;
type
TGLStates = set of e00..e31;
TOSWStateCache = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  FStates: TGLStates;
  Pad1: array[0..$E4-$90-1] of Byte;
  FShaderLevel: Integer;
  FShaders: array[1..16] of TOSWShader;
  procedure ForceSetGLState(const aState: TGLState);
end;
var
  dep_008FB0DC: array[TGLState] of Cardinal;
procedure dep_004AFB8C(cap: Cardinal); stdcall;
implementation
procedure dep_004AFB8C(cap: Cardinal); stdcall; begin end;
procedure TOSWStateCache.ForceSetGLState(const aState: TGLState);
begin
  Include(FStates, aState);
  if FShaderLevel > 0 then
    FShaders[FShaderLevel].dep_004EB7C0(aState)
  else
    dep_004AFB8C(dep_008FB0DC[aState]);
end;
end.
