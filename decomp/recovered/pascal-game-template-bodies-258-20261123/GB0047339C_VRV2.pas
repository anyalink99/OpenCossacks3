{$P+,S-,W-,R-,T-,H+,X+}
unit GB0047339C_VRV2;
interface
type
  TFocusState = type Pointer;
var
  dep_008F3C20: Integer = 0;
function SaveFocusState: TFocusState;
implementation
function SaveFocusState: TFocusState;
begin
  Result := TFocusState(dep_008F3C20);
end;
end.
