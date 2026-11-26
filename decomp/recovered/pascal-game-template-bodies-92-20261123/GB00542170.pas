//542170 92 @Outer
unit GB00542170;
interface
type
TGLProc = procedure(A: Pointer); stdcall;
PGLProc = ^Integer;
TRec = packed record
  Pad: array[0..$F] of Byte;
  F10: Single;
  F14: array[0..1] of Integer;
  F1C: array[0..3] of Integer;
end;
TL = class
  Pad: array[0..$C8-4-1] of Byte;
  FC8: Byte;
  Pad2: array[0..6] of Byte;
  FD0: Byte;
end;
var dep_008FC144: PGLProc;
procedure Outer;
implementation
procedure dep_004AFD94(var X); stdcall; begin end;
procedure dep_004AFCA4(var X: TRec); stdcall; begin end;
procedure dep_004AFEA4(A, B, C, D: Single); stdcall; begin end;
procedure Outer;
var L: TL;
  procedure sub_00542170(var A, B: Single; var C: TRec);
  begin
    dep_004AFD94(C.F1C);
    if L.FD0 <> 0 then dep_004AFCA4(C);
    if (L.FC8 and 1) <> 0 then TGLProc(dep_008FC144^ + 0)(@C.F14);
    dep_004AFEA4(A, B, C.F10, 1);
  end;
var A: Single; R: TRec;
begin
  L := nil;
  sub_00542170(A, A, R);
end;
end.
