unit GB006953B8;
//SYM sub_006953B8
interface
type
TVec3 = record X, Y, Z: Single; end;
TY = class(TObject)
  Pad0: array[0..$F4-5] of Byte;
  FF4: Single;
  FF8: TVec3;
end;
TM = class(TObject) function dep_007060D8(A: Integer): TY; end;
function dep_00705944: TM;
function dep_00510464(S: Single): TVec3;
procedure sub_006953B8(A: Integer; B: Single); stdcall;
implementation
function TM.dep_007060D8(A: Integer): TY; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function dep_00510464(S: Single): TVec3; begin end;
procedure sub_006953B8(A: Integer; B: Single); stdcall;
var X: TY;
begin
  X := dep_00705944.dep_007060D8(A);
  if X <> nil then begin
    X.FF4 := B;
    X.FF8 := dep_00510464(X.FF4 - 90);
  end;
end;
end.
