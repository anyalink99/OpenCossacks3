unit GB0076A0B8;
interface
type
TG = class(TObject)
  Pad0: array[0..$C0-5] of Byte;
  FC0: Single;
end;
TXProgressBarTypeRotate = class(TObject)
  F4: TG;
  F8: Integer;
  FC: Integer;
  procedure sub_0076A0B8(A: Single);
end;
function dep_004A2B6C(X: Single; Y: Single; Z: Single): Single;
implementation
function dep_004A2B6C(X: Single; Y: Single; Z: Single): Single; begin Result := 0; end;
procedure TXProgressBarTypeRotate.sub_0076A0B8(A: Single);
begin
  F4.FC0 := dep_004A2B6C(F8, FC, A);
end;
end.