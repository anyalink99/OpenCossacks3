unit GB004ED028;
//M TX.sub_004ED028
interface
type
TGLProc = procedure(A: Cardinal); stdcall;
PGLProc = ^Integer;
TRec = record A, B, C, D: Integer; end;
TEvt = procedure(Sender: TObject) of object;
T24 = class(TObject)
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
  class function V12: Integer; virtual;
end;
TA = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$23-$4-1] of Byte;
  F23: Boolean;
  F24: T24;
  Pad1: array[0..$88-$28-1] of Byte;
  F88: TEvt;
  F90: Boolean;
  procedure dep_004EC738(const P2: TRec; P1: Integer);
  procedure sub_004ED028(P1: Integer; const P2: TRec; A: TA);
end;
var dep_008FC87C: PGLProc;
procedure dep_004AFD74(A: Cardinal); stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFB6C(A: Cardinal); stdcall;
implementation
procedure T24.V0; begin end;
procedure T24.V1; begin end;
procedure T24.V2; begin end;
procedure T24.V3; begin end;
procedure T24.V4; begin end;
procedure T24.V5; begin end;
procedure T24.V6; begin end;
procedure T24.V7; begin end;
procedure T24.V8; begin end;
procedure T24.V9; begin end;
procedure T24.V10; begin end;
procedure T24.V11; begin end;
class function T24.V12: Integer; begin Result := 0; end;
procedure TX.dep_004EC738(const P2: TRec; P1: Integer); begin end;
procedure dep_004AFD74(A: Cardinal); stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFB6C(A: Cardinal); stdcall; begin end;
procedure TX.sub_004ED028(P1: Integer; const P2: TRec; A: TA);
begin
  if F23 then Exit;
  TGLProc(dep_008FC87C^ + 0)($84C0 + P1 - 1);
  dep_004EC738(P2, P1);
  if not ((F24.V12 = $DE1) and (F24.V12 = $84F5) and ((A = nil) or A.F24) and not Assigned(F88) and not F90) then begin
    dep_004AFD74($1702);
    dep_004AFD4C;
    dep_004AFD74($1700);
  end;
  dep_004AFB6C(F24.V12);
  TGLProc(dep_008FC87C^ + 0)($84C0);
end;
end.
