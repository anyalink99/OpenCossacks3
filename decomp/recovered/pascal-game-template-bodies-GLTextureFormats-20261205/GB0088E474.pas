unit GB0088E474;
{$G+}
interface
uses GC0088E474;
type
TD004C2214 = class(TObject)
  F4: Pointer;
  F8: Integer;
  FC: Integer;
  constructor dep_004C2214;
  procedure dep_004C26F8(V: Integer);
  procedure dep_004C272C(V: Integer);
  procedure dep_004C29A4(P: Integer; B: Byte; X: Integer; var A, C: Integer);
end;
TD004C2214C = class of TD004C2214;
TIR = record V: Integer; end;
TT = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Byte;
  function dep_004ED28C: Integer;
end;
TC004E6F08 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TT;
end;
TX = class(TObject)
  F4: TObject;
  F8: Integer;
  Pad0: array[0..$90-$C-1] of Byte;
  F90: Integer;
  F94: Integer;
  F98: Integer;
  function dep_0088ECA4: Integer;
  procedure dep_0088E770;
  procedure sub_0088E474(P: Integer);
end;
const
  { GLScene's texture format table (GLTexture.pas TGLTexture.OpenGLTextureFormat, cTextureFormatToOpenGL indexed
    by TGLTextureFormat tfRGB..high(TGLTextureFormat), Ord 1..14 in the game's GLScene: tfDefault is 0); the game's
    copy of that routine reads it here. GLScene declares it local to OpenGLTextureFormat; declared at unit level
    here so that the compile publishes it (COORDINATOR Q-DATA11-1); values, type and placement proved by the compile.
    The parallel compressed table stays the dep_008FB09C stand-in. }
  cTextureFormatToOpenGL: array[1..14] of Integer =
    ($8051 {GL_RGB8}, $8058 {GL_RGBA8}, $8050 {GL_RGB5}, $8056 {GL_RGBA4}, $803C {GL_ALPHA8},
     $8040 {GL_LUMINANCE8}, $8045 {GL_LUMINANCE8_ALPHA8}, $804B {GL_INTENSITY8}, $1902 {GL_DEPTH_COMPONENT},
     $81A5 {GL_DEPTH_COMPONENT16}, $81A6 {GL_DEPTH_COMPONENT24}, $8051 {GL_RGB8}, $881A {GL_RGBA16F},
     $8814 {GL_RGBA32F});
var dep_004C1FAC: TD004C2214C;
  dep_008FB09C: array[Byte] of Integer;
procedure dep_0088DA14(A: Integer; B: Pointer; C, D: Integer);
procedure dep_0088DCC8(A: Integer; B: Pointer; C, D: Integer);
procedure dep_0088DF98(A: Integer; B: Pointer; C, D: Integer);
procedure dep_004C21F4(A, B: Pointer; N: Integer);
procedure dep_004AFBDC(T, M: Cardinal); stdcall;
implementation
constructor TD004C2214.dep_004C2214; begin end;
procedure TD004C2214.dep_004C26F8(V: Integer); begin end;
procedure TD004C2214.dep_004C272C(V: Integer); begin end;
procedure TD004C2214.dep_004C29A4(P: Integer; B: Byte; X: Integer; var A, C: Integer); begin end;
function TT.dep_004ED28C: Integer; begin Result := 0; end;
function TX.dep_0088ECA4: Integer; begin Result := 0; end;
procedure TX.dep_0088E770; begin end;
procedure dep_0088DA14(A: Integer; B: Pointer; C, D: Integer); begin end;
procedure dep_0088DCC8(A: Integer; B: Pointer; C, D: Integer); begin end;
procedure dep_0088DF98(A: Integer; B: Pointer; C, D: Integer); begin end;
procedure dep_004C21F4(A, B: Pointer; N: Integer); begin end;
procedure dep_004AFBDC(T, M: Cardinal); stdcall; begin end;
procedure TX.sub_0088E474(P: Integer);
var L4: Integer; B8, B9: Byte; BS, Off, Lvl: Integer; Bm: TD004C2214; T: TT; X, Sz, H, W, Lv: Integer; C: Byte;
begin
  L4 := dep_0088ECA4;
  while False and (@L4 = nil) do ;
  if L4 <> 0 then begin
    if not dep_00901B34 or not dep_00901BA7 then begin
      Bm := dep_004C1FAC.dep_004C2214;
      Bm.dep_004C26F8(F94);
      Bm.dep_004C272C(F90);
      case F8 of
        $83F1: dep_0088DA14(L4, Bm.F4, F94, F90);
        $83F2: dep_0088DCC8(L4, Bm.F4, F94, F90);
        $83F3: dep_0088DF98(L4, Bm.F4, F94, F90);
      end;
      dep_004C21F4(Bm.F4, Bm.F4, Bm.F8 * Bm.FC);
      if F4 is TC004E6F08 then T := TC004E6F08(F4).F18 else T := nil;
      if T <> nil then begin
        B8 := T.F20;
        X := T.dep_004ED28C;
      end else begin
        if F98 = 0 then B8 := 1 else B8 := 5;
        if dep_008F5AA4 = 0 then B9 := 2 else B9 := dep_008F5AA4;
        if dep_00901B4F then begin
          if dep_008F5AA8 = 0 then C := 1 else C := dep_008F5AA8;
        end else C := 1;
        if C <> 1 then begin
          case C of
            2: dep_004AFBDC($84EF, $1100);
            3: dep_004AFBDC($84EF, $1102);
            4: dep_004AFBDC($84EF, $1101);
          end;
          X := dep_008FB09C[B9];
        end else X := cTextureFormatToOpenGL[B9];
      end;
      Bm.dep_004C29A4(P, B8, X, F94, F90);
      Bm.Free;
      dep_0088E770;
    end else begin
      X := F8;
      if X = $83F1 then BS := 8 else BS := 16;
      Off := 0;
      W := F90;
      H := F94;
      Lv := F98;
      if Lv = 0 then begin
        Sz := ((H + 3) div 4) * ((W + 3) div 4) * BS;
        dep_00902210(P, 0, X, H, W, 0, Sz, L4);
      end else
        for Lvl := 0 to Lv - 1 do begin
          if H = 0 then H := 1;
          if W = 0 then W := 1;
          Sz := ((H + 3) div 4) * ((W + 3) div 4) * BS;
          dep_00902210(P, Lvl, F8, H, W, 0, Sz, L4 + Off);
          Inc(Off, Sz);
          H := H div 2;
          W := W div 2;
        end;
      dep_0088E770;
    end;
  end;
end;
end.
