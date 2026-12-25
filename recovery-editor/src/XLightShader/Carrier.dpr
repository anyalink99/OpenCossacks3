library Carrier;

uses
  XLightShader;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXCustomShaderEnv;
    1: Result := TXDynamicUniform;
    2: Result := TXDynamicUniforms;
    3: Result := TXShaderUniform;
    4: Result := TXCustomShader;
    5: Result := TXCustomShaderLibrary;
    6: Result := TXLightShader;
    7: Result := @ShaderUniformTypeToString;
    8: Result := @TXShaderUniform.SaveToStruct;
    9: Result := @TXCustomShader.ReCompileRequest;
    10: Result := @TXCustomShader.SaveToStruct;
    11: Result := @TXCustomShaderLibrary.ReCompileRequest;
    12: Result := @TXCustomShaderLibrary.Clear;
    13: Result := @TXCustomShaderLibrary.Add;
    14: Result := @TXCustomShaderLibrary.Delete;
    15: Result := @TXCustomShaderLibrary.SaveToStruct;
    16: Result := @TXLightShader.ReCompileRequest;
    17: Result := @TXLightShader.SaveToFile;
    18: Result := @TXLightShader.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
