library Carrier;

uses
  OSWContext;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @ctOSWAntiAliasing;
    1: Result := @ctVSyncMode;
    2: Result := TOSWContext;
    3: Result := TOSWContextHandle;
    4: Result := TOSWVirtualHandle;
    5: Result := TOSWListHandle;
    6: Result := TOSWTextureHandle;
    7: Result := TOSWOcclusionQueryHandle;
    8: Result := TOSWGLSLHandle;
    9: Result := TOSWShaderHandle;
    10: Result := TOSWVertexShaderHandle;
    11: Result := TOSWFragmentShaderHandle;
    12: Result := TOSWProgramHandle;
    13: Result := TOSWRBOHandle;
    14: Result := TOSWFBOHandle;
    15: Result := TOSWContextManager;
    16: Result := EOSWContext;
    17: Result := EOSWShader;
    18: Result := TypeInfo(TOSWContextHandle);
    19: Result := TypeInfo(TOSWTextureHandle);
    20: Result := TypeInfo(TOSWGLSLHandle);
    21: Result := TypeInfo(TOSWProgramHandle);
    22: Result := TypeInfo(TOSWAntiAliasing);
    23: Result := TypeInfo(TOSWRenderTextureFormat);
    24: Result := TypeInfo(TOSWRenderTextureTarget);
    25: Result := TypeInfo(TVSyncMode);
  end;
end;

exports
  Keep;

begin
end.
