unit GB00877F38;
{ OSWObjectsLines revision companion: round 236's borrowed views of other units that TOSWLines.BuildList reads
  (game-template-bodies-236, GB00877F38_P11), at their native offsets, unchanged except for the comments.
  * TRenderContextInfo: the render context (OSWTexture's TRenderContextInfo): the state cache at +64 and the
    blending-request flag at +103. The accepted record declarations of the render context (XDecal revision OSWTexture;
    views of rounds 315, 332, 356) are shifted by one field at +48..+50 (ANON15's finding, OSWVFOBuildList revision),
    so the record stays a view here, as in that revision.
  * TOSWGLStateCache: the state cache (OSWState's TOSWStateCache) as round 236 reads it: the state set at +8C, the
    blend source/destination bytes at +131/+133 and the byte at +16C, with the boundaries of its methods (dep_<VA>):
    0x88EF80 GLScene's PushAttrib, 0x88EF88 PopAttrib, 0x88EF90 SetGLState, 0x88EFE8 UnSetGLState, 0x88F0E0 a state
    set to a Boolean, 0x88FB78 SetBlendFunc, 0x88FD14 the setter of the byte at +16C. }
interface
type
  TOSWGLStateCache = class(TObject)
  public
    F4: array[$4..$8B] of Byte;
    FStates: set of 0..63;
    F94: array[$94..$130] of Byte;
    FBlendFuncSource: Byte;
    F132: Byte;
    FBlendFuncDest: Byte;
    F134: array[$134..$16B] of Byte;
    FDepthFunc: Byte;
    procedure dep_0088EF80(Mask: Cardinal);
    procedure dep_0088EF88;
    procedure dep_0088EF90(State: Byte);
    procedure dep_0088EFE8(State: Byte);
    procedure dep_0088F0E0(State: Byte; Value: Boolean);
    procedure dep_0088FB78(Source, Dest: Byte);
    procedure dep_0088FD14(Value: Byte);
  end;
  TRenderContextInfo = record
    F0: array[$0..$63] of Byte;
    GLStates: TOSWGLStateCache;
    F68: array[$68..$102] of Byte;
    IgnoreBlendingRequests: Boolean;
  end;
implementation
procedure TOSWGLStateCache.dep_0088EF80(Mask: Cardinal); begin end;
procedure TOSWGLStateCache.dep_0088EF88; begin end;
procedure TOSWGLStateCache.dep_0088EF90(State: Byte); begin end;
procedure TOSWGLStateCache.dep_0088EFE8(State: Byte); begin end;
procedure TOSWGLStateCache.dep_0088F0E0(State: Byte; Value: Boolean); begin end;
procedure TOSWGLStateCache.dep_0088FB78(Source, Dest: Byte); begin end;
procedure TOSWGLStateCache.dep_0088FD14(Value: Byte); begin end;
end.
