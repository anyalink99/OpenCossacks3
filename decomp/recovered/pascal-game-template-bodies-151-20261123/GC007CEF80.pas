unit GC007CEF80;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TMatrix = array[0..3] of TVec4;
TO81 = class(TObject)
  function dep_00810498(X, Z: Single): Single;
  procedure dep_0081197C(const A: TVec3; var B, C, D: TVec3);
end;
TO71 = class(TObject)
  function dep_007101F8: TO81;
end;
var
  dep_008F4A98: TVec3;
  dep_008F4B34: TVec4;
  dep_008F4B44: TMatrix;
  dep_008FA508: TO71;
implementation
function TO81.dep_00810498(X, Z: Single): Single; begin Result := 0; end;
procedure TO81.dep_0081197C(const A: TVec3; var B, C, D: TVec3); begin end;
function TO71.dep_007101F8: TO81; begin Result := nil; end;
end.
