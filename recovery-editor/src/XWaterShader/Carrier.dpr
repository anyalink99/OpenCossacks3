library Carrier;

uses
  XWaterShader;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXWaterUniforms;
    1: Result := TXWaterShader;
    2: Result := @TXWaterUniforms.SaveToStruct;
    3: Result := @TXWaterShader.SetfpCode;
    4: Result := @TXWaterShader.SetvpCode;
  end;
end;

exports
  Keep;

begin
end.
