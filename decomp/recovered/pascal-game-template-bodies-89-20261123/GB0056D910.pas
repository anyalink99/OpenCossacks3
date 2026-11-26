unit GB0056D910;
interface
type
TPB = function(A: Integer): Boolean; stdcall;
TPC = function(D: Integer; var C: Cardinal): Boolean; stdcall;
TPI = function(A, B, C: Integer): Boolean; stdcall;
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Integer;
  F2C: Integer;
  Pad30: array[0..$40-$30-1] of Byte;
  F40: Boolean;
  Pad41: array[0..$84-$41-1] of Byte;
  F84: Boolean;
  F85: Boolean;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual;
  procedure V6; virtual; procedure V7; virtual; procedure V8; virtual;
  function sub_0056D910: Boolean;
end;
var dep_008FC3B0, dep_008FBB68, dep_008FBA90, dep_008FC5CC: ^Integer;
implementation
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end; procedure TX.V3; begin end;
procedure TX.V4; begin end; procedure TX.V5; begin end; procedure TX.V6; begin end; procedure TX.V7; begin end;
procedure TX.V8; begin end;
function dep_0056AF28(P: Pointer): Boolean; begin Result := False; end;
function TX.sub_0056D910: Boolean;
var Caps: Cardinal;
begin
  Result := False;
  if dep_0056AF28(nil) and TPB(dep_008FC3B0^ + 0)(2) and TPB(dep_008FBB68^ + 0)(0) then begin
    Caps := 0;
    if TPC(dep_008FBA90^ + 0)(0, Caps) then
      F85 := Caps and $12 > 0;
    if TPI(dep_008FC5CC^ + 0)(F2C, F28, 0) then ;
    F84 := True;
    V6;
    V7;
    if F40 then V8;
    Result := True;
  end;
end;
end.