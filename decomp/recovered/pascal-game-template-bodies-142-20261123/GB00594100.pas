unit GB00594100;
interface
type
TNB = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  function V06: Integer; virtual;
  function V07: Integer; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V0A; virtual;
  procedure V0B; virtual;
  procedure V0C; virtual;
  procedure V0D; virtual;
end;
TC0059356C = class(TNB)
  Pad0: array[0..$34-5] of Byte; F34: Byte; Pad1: array[0..2] of Byte; F38: Single; Pad2: array[0..3] of Byte; F40: Boolean;
  procedure dep_00593D68(I: Integer);
  procedure dep_00593D4C(I: Integer);
  class function dep_00593CAC: string;
end;
TOSWProcTextureNoiseTIE = class(TObject)
  function V00(Obj: TObject): Boolean; virtual;
end;
function dep_0040DDF8(const F: string; const Args: array of const): string;
procedure dep_00891340(const A, B, C: string; var D: string);
function dep_0040C138(const S: string): string;
function dep_0040C9B4(const S: string; D: Integer): Integer;
function dep_0040C758(V: Integer): string;
function dep_0040EA70(V: Extended): string;
function dep_0040EAD0(const S: string; const D: Extended): Extended;
procedure dep_00891338(const S: string);
implementation
procedure TNB.V00; begin end;
procedure TNB.V01; begin end;
procedure TNB.V02; begin end;
procedure TNB.V03; begin end;
procedure TNB.V04; begin end;
procedure TNB.V05; begin end;
function TNB.V06: Integer; begin Result := 0; end;
function TNB.V07: Integer; begin Result := 0; end;
procedure TNB.V08; begin end; procedure TNB.V09; begin end; procedure TNB.V0A; begin end; procedure TNB.V0B; begin end;
procedure TNB.V0C; begin end; procedure TNB.V0D; begin end;
procedure TC0059356C.dep_00593D68(I: Integer); begin end;
procedure TC0059356C.dep_00593D4C(I: Integer); begin end;
class function TC0059356C.dep_00593CAC: string; begin Result := ''; end;
function dep_0040DDF8(const F: string; const Args: array of const): string; begin Result := ''; end;
procedure dep_00891340(const A, B, C: string; var D: string); begin end;
function dep_0040C138(const S: string): string; begin Result := ''; end;
function dep_0040C9B4(const S: string; D: Integer): Integer; begin Result := 0; end;
function dep_0040C758(V: Integer): string; begin Result := ''; end;
function dep_0040EA70(V: Extended): string; begin Result := ''; end;
function dep_0040EAD0(const S: string; const D: Extended): Extended; begin Result := 0; end;
procedure dep_00891338(const S: string); begin end;
function TOSWProcTextureNoiseTIE.V00(Obj: TObject): Boolean;
var S, T: string; N: Integer; X: TC0059356C;
begin
  X := Obj as TC0059356C;
  dep_00891340(TC0059356C.dep_00593CAC, 'Enter size', dep_0040DDF8('%d x %d', [X.V07, X.V06]), S);
  N := Pos('x', S);
  if N > 0 then begin
    X.dep_00593D68(dep_0040C9B4(dep_0040C138(Copy(S, 1, N - 1)), 256));
    X.dep_00593D4C(dep_0040C9B4(dep_0040C138(Copy(S, N + 1, MaxInt)), 256));
    dep_00891340(TC0059356C.dep_00593CAC, 'Minimum Cut', dep_0040C758(X.F34), S);
    X.F34 := dep_0040C9B4(S, 0);
    dep_00891340(TC0059356C.dep_00593CAC, 'Noise Sharpness', dep_0040EA70(X.F38), S);
    X.F38 := dep_0040EAD0(S, 0.9);
    dep_00891340(TC0059356C.dep_00593CAC, 'Generate Seamless Texture (0,1)', dep_0040C758(Ord(X.F40)), S);
    X.F40 := S <> '0';
    Result := True;
    X.V0D;
  end else begin
    dep_00891338('Invalid size');
    Result := False;
  end;
end;
end.
