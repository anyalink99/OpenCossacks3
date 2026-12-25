library Carrier;

uses
  XShaderLOD;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXShaderLOD;
    1: Result := TXShaderLODList;
    2: Result := @TXShaderLOD.LoadFromStruct;
    3: Result := @TXShaderLODList.LoadFromStruct;
  end;
end;

exports
  Keep;

begin
end.
