unit GB0067528C;
interface
type
TRect = record Left, Top, Right, Bottom: Integer; end;
TO2 = class(TObject)
  procedure dep_00869804(var R: TRect);
end;
TO1 = class(TObject)
  function dep_007061C8(Id: Integer): TO2;
end;
function dep_00705944: TO1;
function dep_004236A8(A, B, C, D: Integer): TRect;
procedure sub_0067528C(Id: Integer; var X, Y, W, H: Integer); stdcall;
implementation
procedure TO2.dep_00869804(var R: TRect); begin end;
function TO1.dep_007061C8(Id: Integer): TO2; begin Result := nil; end;
function dep_00705944: TO1; begin Result := nil; end;
function dep_004236A8(A, B, C, D: Integer): TRect; begin end;
procedure sub_0067528C(Id: Integer; var X, Y, W, H: Integer); stdcall;
var R: TRect; O: TO2;
begin
  O := dep_00705944.dep_007061C8(Id);
  if O <> nil then
    O.dep_00869804(R)
  else
    R := dep_004236A8(0, 0, 0, 0);
  X := R.Left;
  Y := R.Top;
  W := R.Right - R.Left;
  H := R.Bottom - R.Top;
end;
end.
