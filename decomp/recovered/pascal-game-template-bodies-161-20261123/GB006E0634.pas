unit GB006E0634;
interface
type
TVec3 = record X, Y, Z: Single; end;
TOF = class(TObject) Pad: array[0..$A0-5] of Byte; FA0: Integer; FA4: TVec3; FB0: Boolean; FB4: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14(B: Boolean); virtual;
end;
TOE = class(TObject) Pad: array[0..$EC-5] of Byte; FEC: TOF; end;
TO7 = class(TObject)
  function dep_007101F0: TOE;
end;
TO5 = class(TObject) Pad: array[0..$4C-5] of Byte; F4C: TO7; end;
function dep_00705944: TO5;
function dep_004A2144(X, Y, Z: Single): TVec3;
procedure sub_006E0634(A: Integer; X, Y, Z: Single; B: Integer; C, D: Boolean); stdcall;
implementation
procedure TOF.V0; begin end;
procedure TOF.V1; begin end;
procedure TOF.V2; begin end;
procedure TOF.V3; begin end;
procedure TOF.V4; begin end;
procedure TOF.V5; begin end;
procedure TOF.V6; begin end;
procedure TOF.V7; begin end;
procedure TOF.V8; begin end;
procedure TOF.V9; begin end;
procedure TOF.V10; begin end;
procedure TOF.V11; begin end;
procedure TOF.V12; begin end;
procedure TOF.V13; begin end;
procedure TOF.V14(B: Boolean); begin end;
function TO7.dep_007101F0: TOE; begin Result := nil; end;
function dep_00705944: TO5; begin Result := nil; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure sub_006E0634(A: Integer; X, Y, Z: Single; B: Integer; C, D: Boolean); stdcall;
begin
  dep_00705944.F4C.dep_007101F0.FEC.FA0 := A;
  dep_00705944.F4C.dep_007101F0.FEC.FA4 := dep_004A2144(X, Y, Z);
  dep_00705944.F4C.dep_007101F0.FEC.FB4 := B;
  dep_00705944.F4C.dep_007101F0.FEC.FB0 := C;
  dep_00705944.F4C.dep_007101F0.FEC.V14(D);
end;
end.
