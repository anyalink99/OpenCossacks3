unit GB008564A0;
//M TX.sub_008564A0
interface
type
TGLProc = procedure(A: Cardinal); stdcall;
PGLProc = ^Integer;
TX = class(TObject)
  Pad0: array[0..$C8-$4-1] of Byte;
  FC8: Single;
  FCC: Single;
  Pad1: array[0..$128-$D0-1] of Byte;
  F128: Single;
  F12C: Single;
  procedure dep_008575D4(P: Integer);
  procedure sub_008564A0(P: Integer);
end;
var dep_008FC87C: PGLProc;
function dep_004AFBE4(A: Cardinal): ByteBool; stdcall;
procedure dep_004AFB6C(A: Cardinal); stdcall;
procedure dep_004AFB8C(A: Cardinal); stdcall;
implementation
function dep_004AFBE4(A: Cardinal): ByteBool; stdcall; begin Result := False; end;
procedure dep_004AFB6C(A: Cardinal); stdcall; begin end;
procedure dep_004AFB8C(A: Cardinal); stdcall; begin end;
procedure TX.dep_008575D4(P: Integer); begin end;
procedure TX.sub_008564A0(P: Integer);
var B: Boolean;
begin
  TGLProc(dep_008FC87C^ + 0)($84C3);
  B := dep_004AFBE4($DE1);
  if B then dep_004AFB6C($DE1);
  TGLProc(dep_008FC87C^ + 0)($84C0);
  dep_008575D4(P);
  if B then begin
    TGLProc(dep_008FC87C^ + 0)($84C3);
    dep_004AFB8C($DE1);
    TGLProc(dep_008FC87C^ + 0)($84C0);
  end;
  F128 := FC8;
  F12C := FCC;
end;
end.
