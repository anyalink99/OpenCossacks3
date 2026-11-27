unit GB00675230x;
interface
type
TRect4 = record Left, Top, Right, Bottom: Integer; end;
TH = class(TObject)
  procedure dep_0086973C(var R: TRect4);
end;
TG = class(TObject)
  function dep_007061C8(A: Integer): TH;
end;
function dep_00705944: TG;
function dep_004236A8(A, B, C, D: Integer): TRect4;
procedure sub_00675230(A1: Integer; var X, Y, W, H: Integer); stdcall;
implementation
procedure TH.dep_0086973C(var R: TRect4); begin end;
function TG.dep_007061C8(A: Integer): TH; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004236A8(A, B, C, D: Integer): TRect4; begin end;
procedure sub_00675230(A1: Integer; var X, Y, W, H: Integer); stdcall;
var R: TRect4; T: Pointer;
begin
  T := dep_00705944.dep_007061C8(A1);
  if T <> nil then TH(T).dep_0086973C(R) else R := dep_004236A8(0, 0, 0, 0);
  X := R.Left;
  Y := R.Top;
  W := R.Right - R.Left;
  H := R.Top - R.Bottom;
end;
end.
