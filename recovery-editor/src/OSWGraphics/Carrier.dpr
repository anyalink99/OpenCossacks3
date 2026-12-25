library Carrier;

uses
  OSWGraphics;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWBitmap32;
    1: Result := @TOSWBitmap32.ReadDepth;
    2: Result := @TOSWBitmap32.DepthToLinearized;
    3: Result := @TOSWBitmap32.LinearizedDepthToMask;
  end;
end;

exports
  Keep;

begin
end.
