unit OSWXOpenGL;

// Multitexture redirectors adapted from GLScene XOpenGL, SVN r3483.
// Copyright 2001 Eric Grange; Mozilla Public License.

{$IFDEF LINUX}
// OpenGL uses the C calling convention on i386 Linux.
{$MACRO ON}
{$DEFINE stdcall:=cdecl}
{$ENDIF}

interface

uses OSWOpenGLTokens;

type
  TMapTexCoordMode = (mtcmUndefined, mtcmNull, mtcmMain, mtcmDual, mtcmSecond, mtcmArbitrary); // @size $01

const
  cTMapTexCoordMode: array[TMapTexCoordMode] of AnsiString = ('mtcmUndefined', 'mtcmNull', 'mtcmMain', 'mtcmDual', 'mtcmSecond', 'mtcmArbitrary'); // @addr $8F4CE8 @indirect $8FC114

type
  TEmitTextureCoord3 = procedure(S, T, R: Single); stdcall;
  TEmitTextureCoord4 = procedure(S, T, R, Q: Single); stdcall;
  TTextureGenFloat = procedure(Coord, Name: Cardinal; Value: Single); stdcall;
  TTextureGenFloatPointer = procedure(Coord, Name: Cardinal; Values: PSingle); stdcall;
  TTextureGenIntPointer = procedure(Coord, Name: Cardinal; Values: PGLint); stdcall;
  TTextureGenInteger = procedure(Coord, Name: Cardinal; Value: Integer); stdcall;

  TClientArraySwitch = procedure(State: Cardinal); stdcall;
  TTexCoordArrayPointer = procedure(Size: Integer; DataType: Cardinal; Stride: Integer; Data: Pointer); stdcall;
  TEmitTextureCoord = procedure(S, T: Single); stdcall;
  TTexCoordPointer = procedure(Coords: PSingle); stdcall;
var
  xglMapTexCoordMode: TMapTexCoordMode; // @addr $902E04
  vSecondTextureUnitForbidden: Boolean; // @addr $902E05 @indirect $8FBBC4
  xglTexCoord2f: TEmitTextureCoord; // @addr $902E08 @indirect $8FBB5C
  xglTexCoord2fv: TTexCoordPointer; // @addr $902E0C @indirect $8FC144
  xglTexCoord3f: TEmitTextureCoord3; // @addr $902E10
  xglTexCoord3fv: TTexCoordPointer; // @addr $902E14
  xglTexCoord4f: TEmitTextureCoord4; // @addr $902E18
  xglTexCoord4fv: TTexCoordPointer; // @addr $902E1C
  xglTexGenf: TTextureGenFloat; // @addr $902E20
  xglTexGenfv: TTextureGenFloatPointer; // @addr $902E24
  xglTexGeni: TTextureGenInteger; // @addr $902E28
  xglTexGeniv: TTextureGenIntPointer; // @addr $902E2C
  xglTexCoordPointer: TTexCoordArrayPointer; // @addr $902E30 @indirect $8FBC68
  xglEnableClientState: TClientArraySwitch; // @addr $902E34 @indirect $8FC7F8
  xglDisableClientState: TClientArraySwitch; // @addr $902E38 @indirect $8FC864
  xglEnable: TClientArraySwitch; // @addr $902E3C
  xglDisable: TClientArraySwitch; // @addr $902E40


procedure xglPushState; // @addr $4BE924
procedure xglPopState; // @addr $4BE960
procedure xglSetMapTexCoordMode(Mode: TMapTexCoordMode); // @addr $4BE9F8
procedure xglMapTexCoordToNull; // @addr $4BEA50
procedure xglMapTexCoordToMain; // @addr $4BEB0C
procedure xglMapTexCoordToDual; // @addr $4BEC98
procedure xglMapTexCoordToSecond; // @addr $4BEBC8
function xglGetBitwiseMapping: Cardinal; // @addr $4BEF60
procedure xglBeginUpdate; // @addr $4BE880
procedure xglEndUpdate; // @addr $4BE8A8
procedure glTexCoord2f_Arbitrary(s, t: Single); stdcall; // @addr $4BDE84
procedure glTexCoord2fv_Arbitrary(v: PSingle); stdcall; // @addr $4BDEB8
procedure glTexCoord3f_Arbitrary(s, t, r: Single); stdcall; // @addr $4BDEEC
procedure glTexCoord3fv_Arbitrary(v: PSingle); stdcall; // @addr $4BDF24
procedure glTexCoord4f_Arbitrary(s, t, r, q: Single); stdcall; // @addr $4BDF58
procedure glTexCoord4fv_Arbitrary(v: PSingle); stdcall; // @addr $4BDF94
procedure glTexGenf_Arbitrary(coord, pname: Cardinal; param: Single); stdcall; // @addr $4BDFC8
procedure glTexGenfv_Arbitrary(coord, pname: Cardinal; params: PSingle); stdcall; // @addr $4BE018
procedure glTexGeni_Arbitrary(coord, pname: Cardinal; param: Integer); stdcall; // @addr $4BE068
procedure glTexGeniv_Arbitrary(coord, pname: Cardinal; params: PGLint); stdcall; // @addr $4BE0B8
procedure glEnable_Arbitrary(cap: Cardinal); stdcall; // @addr $4BE108
procedure glDisable_Arbitrary(cap: Cardinal); stdcall; // @addr $4BE150
procedure xglTexCoordPointer_Arbitrary(size: Integer; atype: Cardinal; stride: Integer; data: pointer); stdcall; // @addr $4BE198
procedure xglEnableClientState_Arbitrary(aArray: Cardinal); stdcall; // @addr $4BE1EC
procedure xglDisableClientState_Arbitrary(aArray: Cardinal); stdcall; // @addr $4BE234
procedure glTexCoord2f_Second(s, t: Single); stdcall; // @addr $4BE27C
procedure glTexCoord2fv_Second(v: PSingle); stdcall; // @addr $4BE298
procedure glTexCoord3f_Second(s, t, r: Single); stdcall; // @addr $4BE2B4
procedure glTexCoord3fv_Second(v: PSingle); stdcall; // @addr $4BE2D4
procedure glTexCoord4f_Second(s, t, r, q: Single); stdcall; // @addr $4BE2F0
procedure glTexCoord4fv_Second(v: PSingle); stdcall; // @addr $4BE314
procedure glTexGenf_Second(coord, pname: Cardinal; param: Single); stdcall; // @addr $4BE330
procedure glTexGenfv_Second(coord, pname: Cardinal; params: PSingle); stdcall; // @addr $4BE364
procedure glTexGeni_Second(coord, pname: Cardinal; param: Integer); stdcall; // @addr $4BE398
procedure glTexGeniv_Second(coord, pname: Cardinal; params: PGLint); stdcall; // @addr $4BE3CC
procedure glEnable_Second(cap: Cardinal); stdcall; // @addr $4BE400
procedure glDisable_Second(cap: Cardinal); stdcall; // @addr $4BE42C
procedure xglTexCoordPointer_Second(size: Integer; atype: Cardinal; stride: Integer; data: pointer); stdcall; // @addr $4BE458
procedure xglEnableClientState_Second(aArray: Cardinal); stdcall; // @addr $4BE490
procedure xglDisableClientState_Second(aArray: Cardinal); stdcall; // @addr $4BE4BC
procedure glTexCoord2f_Dual(s, t: Single); stdcall; // @addr $4BE4E8
procedure glTexCoord2fv_Dual(v: PSingle); stdcall; // @addr $4BE510
procedure glTexCoord3f_Dual(s, t, r: Single); stdcall; // @addr $4BE534
procedure glTexCoord3fv_Dual(v: PSingle); stdcall; // @addr $4BE560
procedure glTexCoord4f_Dual(s, t, r, q: Single); stdcall; // @addr $4BE584
procedure glTexCoord4fv_Dual(v: PSingle); stdcall; // @addr $4BE5B8
procedure glTexGenf_Dual(coord, pname: Cardinal; param: Single); stdcall; // @addr $4BE5DC
procedure glTexGenfv_Dual(coord, pname: Cardinal; params: PSingle); stdcall; // @addr $4BE620
procedure glTexGeni_Dual(coord, pname: Cardinal; param: Integer); stdcall; // @addr $4BE664
procedure glTexGeniv_Dual(coord, pname: Cardinal; params: PGLint); stdcall; // @addr $4BE6A8
procedure glEnable_Dual(cap: Cardinal); stdcall; // @addr $4BE6EC
procedure glDisable_Dual(cap: Cardinal); stdcall; // @addr $4BE720
procedure xglTexCoordPointer_Dual(size: Integer; atype: Cardinal; stride: Integer; data: pointer); stdcall; // @addr $4BE754
procedure xglEnableClientState_Dual(aArray: Cardinal); stdcall; // @addr $4BE7A0
procedure xglDisableClientState_Dual(aArray: Cardinal); stdcall; // @addr $4BE7D4
procedure glTexCoord2f_Null(s, t: Single); stdcall; // @addr $4BE808
procedure glTexCoord2fv_Null(v: PSingle); stdcall; // @addr $4BE810
procedure glTexCoord3f_Null(s, t, r: Single); stdcall; // @addr $4BE818
procedure glTexCoord3fv_Null(v: PSingle); stdcall; // @addr $4BE820
procedure glTexCoord4f_Null(s, t, r, q: Single); stdcall; // @addr $4BE828
procedure glTexCoord4fv_Null(v: PSingle); stdcall; // @addr $4BE830
procedure glTexGenf_Null(coord, pname: Cardinal; param: Single); stdcall; // @addr $4BE838
procedure glTexGenfv_Null(coord, pname: Cardinal; params: PSingle); stdcall; // @addr $4BE840
procedure glTexGeni_Null(coord, pname: Cardinal; param: Integer); stdcall; // @addr $4BE848
procedure glTexGeniv_Null(coord, pname: Cardinal; params: PGLint); stdcall; // @addr $4BE850
procedure glEnable_Null(cap: Cardinal); stdcall; // @addr $4BE858
procedure glDisable_Null(cap: Cardinal); stdcall; // @addr $4BE860
procedure xglTexCoordPointer_Null(size: Integer; atype: Cardinal; stride: Integer; data: pointer); stdcall; // @addr $4BE868
procedure xglEnableClientState_Null(aArray: Cardinal); stdcall; // @addr $4BE870
procedure xglDisableClientState_Null(aArray: Cardinal); stdcall; // @addr $4BE878
procedure xglForbidSecondTextureUnit; // @addr $4BE9E8
procedure xglAllowSecondTextureUnit; // @addr $4BE9F0
procedure xglMapTexCoordToArbitrary(const units : array of Cardinal); overload; // @addr $4BED68
procedure xglMapTexCoordToArbitrary(const bitWiseUnits : Cardinal); overload; // @addr $4BEEA8 @identity xglMapTexCoordToMask
procedure xglMapTexCoordToArbitraryAdd(const bitWiseUnits : Cardinal); // @addr $4BEF4C

implementation

uses OSWOpenGL;

var
  TextureUpdateDepth: Integer; // @addr $902E48
  PendingTextureMappingMode: TMapTexCoordMode; // @addr $902E4C
  TextureStateStack: array of TMapTexCoordMode; // @addr $902E50
  TextureUnitMap: array of Cardinal; // @addr $902E54
  LastTextureUnit: Integer; // @addr $902E58

{ @routine $4BDE84 glTexCoord2f_Arbitrary }
procedure glTexCoord2f_Arbitrary(s, t: Single); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do
      glMultiTexCoord2fARB(TextureUnitMap[i], s, t);
end;
{ @end $4BDE84 }

{ @routine $4BDEB8 glTexCoord2fv_Arbitrary }
procedure glTexCoord2fv_Arbitrary(v: PSingle); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do
      glMultiTexCoord2fvARB(TextureUnitMap[i], PGLfloat(v));
end;
{ @end $4BDEB8 }

{ @routine $4BDEEC glTexCoord3f_Arbitrary }
procedure glTexCoord3f_Arbitrary(s, t, r: Single); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do
      glMultiTexCoord3fARB(TextureUnitMap[i], s, t, r);
end;
{ @end $4BDEEC }

{ @routine $4BDF24 glTexCoord3fv_Arbitrary }
procedure glTexCoord3fv_Arbitrary(v: PSingle); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do
      glMultiTexCoord3fvARB(TextureUnitMap[i], PGLfloat(v));
end;
{ @end $4BDF24 }

{ @routine $4BDF58 glTexCoord4f_Arbitrary }
procedure glTexCoord4f_Arbitrary(s, t, r, q: Single); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do
      glMultiTexCoord4fARB(TextureUnitMap[i], s, t, r, q);
end;
{ @end $4BDF58 }

{ @routine $4BDF94 glTexCoord4fv_Arbitrary }
procedure glTexCoord4fv_Arbitrary(v: PSingle); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do
      glMultiTexCoord4fvARB(TextureUnitMap[i], PGLfloat(v));
end;
{ @end $4BDF94 }

{ @routine $4BDFC8 glTexGenf_Arbitrary }
procedure glTexGenf_Arbitrary(coord, pname: Cardinal; param: Single); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do begin
      glActiveTextureARB(TextureUnitMap[i]);
      glTexGenf(coord, pname, param);
   end;
   glActiveTextureARB($84C0);
end;
{ @end $4BDFC8 }

{ @routine $4BE018 glTexGenfv_Arbitrary }
procedure glTexGenfv_Arbitrary(coord, pname: Cardinal; params: PSingle); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do begin
      glActiveTextureARB(TextureUnitMap[i]);
      glTexGenfv(coord, pname, params);
   end;
   glActiveTextureARB($84C0);
end;
{ @end $4BE018 }

{ @routine $4BE068 glTexGeni_Arbitrary }
procedure glTexGeni_Arbitrary(coord, pname: Cardinal; param: Integer); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do begin
      glActiveTextureARB(TextureUnitMap[i]);
      glTexGeni(coord, pname, param);
   end;
   glActiveTextureARB($84C0);
end;
{ @end $4BE068 }

{ @routine $4BE0B8 glTexGeniv_Arbitrary }
procedure glTexGeniv_Arbitrary(coord, pname: Cardinal; params: PGLint); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do begin
      glActiveTextureARB(TextureUnitMap[i]);
      glTexGeniv(coord, pname, params);
   end;
   glActiveTextureARB($84C0);
end;
{ @end $4BE0B8 }

{ @routine $4BE108 glEnable_Arbitrary }
procedure glEnable_Arbitrary(cap: Cardinal); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do begin
      glActiveTextureARB(TextureUnitMap[i]);
      glEnable(cap);
   end;
   glActiveTextureARB($84C0);
end;
{ @end $4BE108 }

{ @routine $4BE150 glDisable_Arbitrary }
procedure glDisable_Arbitrary(cap: Cardinal); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do begin
      glActiveTextureARB(TextureUnitMap[i]);
      glDisable(cap);
   end;
   glActiveTextureARB($84C0);
end;
{ @end $4BE150 }

{ @routine $4BE198 xglTexCoordPointer_Arbitrary }
procedure xglTexCoordPointer_Arbitrary(size: Integer; atype: Cardinal; stride: Integer; data: pointer); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do begin
      glClientActiveTextureARB(TextureUnitMap[i]);
      glTexCoordPointer(size, atype, stride, data);
   end;
   glActiveTextureARB($84C0);
end;
{ @end $4BE198 }

{ @routine $4BE1EC xglEnableClientState_Arbitrary }
procedure xglEnableClientState_Arbitrary(aArray: Cardinal); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do begin
      glClientActiveTextureARB(TextureUnitMap[i]);
      glEnableClientState(aArray);
   end;
   glActiveTextureARB($84C0);
end;
{ @end $4BE1EC }

{ @routine $4BE234 xglDisableClientState_Arbitrary }
procedure xglDisableClientState_Arbitrary(aArray: Cardinal); stdcall;
var
   i : Integer;
begin
   for i:=0 to LastTextureUnit do begin
      glClientActiveTextureARB(TextureUnitMap[i]);
      glDisableClientState(aArray);
   end;
   glActiveTextureARB($84C0);
end;
{ @end $4BE234 }

{ @routine $4BE27C glTexCoord2f_Second }
procedure glTexCoord2f_Second(s, t: Single); stdcall;
begin
   glMultiTexCoord2fARB($84C1, s, t);
end;
{ @end $4BE27C }

{ @routine $4BE298 glTexCoord2fv_Second }
procedure glTexCoord2fv_Second(v: PSingle); stdcall;
begin
   glMultiTexCoord2fvARB($84C1, PGLfloat(v));
end;
{ @end $4BE298 }

{ @routine $4BE2B4 glTexCoord3f_Second }
procedure glTexCoord3f_Second(s, t, r: Single); stdcall;
begin
   glMultiTexCoord3fARB($84C1, s, t, r);
end;
{ @end $4BE2B4 }

{ @routine $4BE2D4 glTexCoord3fv_Second }
procedure glTexCoord3fv_Second(v: PSingle); stdcall;
begin
   glMultiTexCoord3fvARB($84C1, PGLfloat(v));
end;
{ @end $4BE2D4 }

{ @routine $4BE2F0 glTexCoord4f_Second }
procedure glTexCoord4f_Second(s, t, r, q: Single); stdcall;
begin
   glMultiTexCoord4fARB($84C1, s, t, r, q);
end;
{ @end $4BE2F0 }

{ @routine $4BE314 glTexCoord4fv_Second }
procedure glTexCoord4fv_Second(v: PSingle); stdcall;
begin
   glMultiTexCoord4fvARB($84C1, PGLfloat(v));
end;
{ @end $4BE314 }

{ @routine $4BE330 glTexGenf_Second }
procedure glTexGenf_Second(coord, pname: Cardinal; param: Single); stdcall;
begin
   glActiveTextureARB($84C1);
   glTexGenf(coord, pname, param);
   glActiveTextureARB($84C0);
end;
{ @end $4BE330 }

{ @routine $4BE364 glTexGenfv_Second }
procedure glTexGenfv_Second(coord, pname: Cardinal; params: PSingle); stdcall;
begin
   glActiveTextureARB($84C1);
   glTexGenfv(coord, pname, params);
   glActiveTextureARB($84C0);
end;
{ @end $4BE364 }

{ @routine $4BE398 glTexGeni_Second }
procedure glTexGeni_Second(coord, pname: Cardinal; param: Integer); stdcall;
begin
   glActiveTextureARB($84C1);
   glTexGeni(coord, pname, param);
   glActiveTextureARB($84C0);
end;
{ @end $4BE398 }

{ @routine $4BE3CC glTexGeniv_Second }
procedure glTexGeniv_Second(coord, pname: Cardinal; params: PGLint); stdcall;
begin
   glActiveTextureARB($84C1);
   glTexGeniv(coord, pname, params);
   glActiveTextureARB($84C0);
end;
{ @end $4BE3CC }

{ @routine $4BE400 glEnable_Second }
procedure glEnable_Second(cap: Cardinal); stdcall;
begin
   glActiveTextureARB($84C1);
   glEnable(cap);
   glActiveTextureARB($84C0);
end;
{ @end $4BE400 }

{ @routine $4BE42C glDisable_Second }
procedure glDisable_Second(cap: Cardinal); stdcall;
begin
   glActiveTextureARB($84C1);
   glDisable(cap);
   glActiveTextureARB($84C0);
end;
{ @end $4BE42C }

{ @routine $4BE458 xglTexCoordPointer_Second }
procedure xglTexCoordPointer_Second(size: Integer; atype: Cardinal; stride: Integer; data: pointer); stdcall;
begin
   glClientActiveTextureARB($84C1);
   glTexCoordPointer(size, atype, stride, data);
   glClientActiveTextureARB($84C0);
end;
{ @end $4BE458 }

{ @routine $4BE490 xglEnableClientState_Second }
procedure xglEnableClientState_Second(aArray: Cardinal); stdcall;
begin
   glClientActiveTextureARB($84C1);
   glEnableClientState(aArray);
   glClientActiveTextureARB($84C0);
end;
{ @end $4BE490 }

{ @routine $4BE4BC xglDisableClientState_Second }
procedure xglDisableClientState_Second(aArray: Cardinal); stdcall;
begin
   glClientActiveTextureARB($84C1);
   glDisableClientState(aArray);
   glClientActiveTextureARB($84C0);
end;
{ @end $4BE4BC }

{ @routine $4BE4E8 glTexCoord2f_Dual }
procedure glTexCoord2f_Dual(s, t: Single); stdcall;
begin
   glTexCoord2f(s, t);
   glMultiTexCoord2fARB($84C1, s, t);
end;
{ @end $4BE4E8 }

{ @routine $4BE510 glTexCoord2fv_Dual }
procedure glTexCoord2fv_Dual(v: PSingle); stdcall;
begin
   glTexCoord2fv(v);
   glMultiTexCoord2fvARB($84C1, PGLfloat(v));
end;
{ @end $4BE510 }

{ @routine $4BE534 glTexCoord3f_Dual }
procedure glTexCoord3f_Dual(s, t, r: Single); stdcall;
begin
   glTexCoord3f(s, t, r);
   glMultiTexCoord3fARB($84C1, s, t, r);
end;
{ @end $4BE534 }

{ @routine $4BE560 glTexCoord3fv_Dual }
procedure glTexCoord3fv_Dual(v: PSingle); stdcall;
begin
   glTexCoord3fv(v);
   glMultiTexCoord3fvARB($84C1, PGLfloat(v));
end;
{ @end $4BE560 }

{ @routine $4BE584 glTexCoord4f_Dual }
procedure glTexCoord4f_Dual(s, t, r, q: Single); stdcall;
begin
   glTexCoord4f(s, t, r, q);
   glMultiTexCoord4fARB($84C1, s, t, r, q);
end;
{ @end $4BE584 }

{ @routine $4BE5B8 glTexCoord4fv_Dual }
procedure glTexCoord4fv_Dual(v: PSingle); stdcall;
begin
   glTexCoord4fv(v);
   glMultiTexCoord4fvARB($84C1, PGLfloat(v));
end;
{ @end $4BE5B8 }

{ @routine $4BE5DC glTexGenf_Dual }
procedure glTexGenf_Dual(coord, pname: Cardinal; param: Single); stdcall;
begin
   glTexGenf(coord, pname, param);
   glActiveTextureARB($84C1);
   glTexGenf(coord, pname, param);
   glActiveTextureARB($84C0);
end;
{ @end $4BE5DC }

{ @routine $4BE620 glTexGenfv_Dual }
procedure glTexGenfv_Dual(coord, pname: Cardinal; params: PSingle); stdcall;
begin
   glTexGenfv(coord, pname, params);
   glActiveTextureARB($84C1);
   glTexGenfv(coord, pname, params);
   glActiveTextureARB($84C0);
end;
{ @end $4BE620 }

{ @routine $4BE664 glTexGeni_Dual }
procedure glTexGeni_Dual(coord, pname: Cardinal; param: Integer); stdcall;
begin
   glTexGeni(coord, pname, param);
   glActiveTextureARB($84C1);
   glTexGeni(coord, pname, param);
   glActiveTextureARB($84C0);
end;
{ @end $4BE664 }

{ @routine $4BE6A8 glTexGeniv_Dual }
procedure glTexGeniv_Dual(coord, pname: Cardinal; params: PGLint); stdcall;
begin
   glTexGeniv(coord, pname, params);
   glActiveTextureARB($84C1);
   glTexGeniv(coord, pname, params);
   glActiveTextureARB($84C0);
end;
{ @end $4BE6A8 }

{ @routine $4BE6EC glEnable_Dual }
procedure glEnable_Dual(cap: Cardinal); stdcall;
begin
   glEnable(cap);
   glActiveTextureARB($84C1);
   glEnable(cap);
   glActiveTextureARB($84C0);
end;
{ @end $4BE6EC }

{ @routine $4BE720 glDisable_Dual }
procedure glDisable_Dual(cap: Cardinal); stdcall;
begin
   glDisable(cap);
   glActiveTextureARB($84C1);
   glDisable(cap);
   glActiveTextureARB($84C0);
end;
{ @end $4BE720 }

{ @routine $4BE754 xglTexCoordPointer_Dual }
procedure xglTexCoordPointer_Dual(size: Integer; atype: Cardinal; stride: Integer; data: pointer); stdcall;
begin
   glTexCoordPointer(size, atype, stride, data);
   glClientActiveTextureARB($84C1);
   glTexCoordPointer(size, atype, stride, data);
   glClientActiveTextureARB($84C0);
end;
{ @end $4BE754 }

{ @routine $4BE7A0 xglEnableClientState_Dual }
procedure xglEnableClientState_Dual(aArray: Cardinal); stdcall;
begin
   glEnableClientState(aArray);
   glClientActiveTextureARB($84C1);
   glEnableClientState(aArray);
   glClientActiveTextureARB($84C0);
end;
{ @end $4BE7A0 }

{ @routine $4BE7D4 xglDisableClientState_Dual }
procedure xglDisableClientState_Dual(aArray: Cardinal); stdcall;
begin
   glDisableClientState(aArray);
   glClientActiveTextureARB($84C1);
   glDisableClientState(aArray);
   glClientActiveTextureARB($84C0);
end;
{ @end $4BE7D4 }

{ @routine $4BE808 glTexCoord2f_Null }
procedure glTexCoord2f_Null(s, t: Single); stdcall;
begin end;
{ @end $4BE808 }

{ @routine $4BE810 glTexCoord2fv_Null }
procedure glTexCoord2fv_Null(v: PSingle); stdcall;
begin end;
{ @end $4BE810 }

{ @routine $4BE818 glTexCoord3f_Null }
procedure glTexCoord3f_Null(s, t, r: Single); stdcall;
begin end;
{ @end $4BE818 }

{ @routine $4BE820 glTexCoord3fv_Null }
procedure glTexCoord3fv_Null(v: PSingle); stdcall;
begin end;
{ @end $4BE820 }

{ @routine $4BE828 glTexCoord4f_Null }
procedure glTexCoord4f_Null(s, t, r, q: Single); stdcall;
begin end;
{ @end $4BE828 }

{ @routine $4BE830 glTexCoord4fv_Null }
procedure glTexCoord4fv_Null(v: PSingle); stdcall;
begin end;
{ @end $4BE830 }

{ @routine $4BE838 glTexGenf_Null }
procedure glTexGenf_Null(coord, pname: Cardinal; param: Single); stdcall;
begin end;
{ @end $4BE838 }

{ @routine $4BE840 glTexGenfv_Null }
procedure glTexGenfv_Null(coord, pname: Cardinal; params: PSingle); stdcall;
begin end;
{ @end $4BE840 }

{ @routine $4BE848 glTexGeni_Null }
procedure glTexGeni_Null(coord, pname: Cardinal; param: Integer); stdcall;
begin end;
{ @end $4BE848 }

{ @routine $4BE850 glTexGeniv_Null }
procedure glTexGeniv_Null(coord, pname: Cardinal; params: PGLint); stdcall;
begin end;
{ @end $4BE850 }

{ @routine $4BE858 glEnable_Null }
procedure glEnable_Null(cap: Cardinal); stdcall;
begin end;
{ @end $4BE858 }

{ @routine $4BE860 glDisable_Null }
procedure glDisable_Null(cap: Cardinal); stdcall;
begin end;
{ @end $4BE860 }

{ @routine $4BE868 xglTexCoordPointer_Null }
procedure xglTexCoordPointer_Null(size: Integer; atype: Cardinal; stride: Integer; data: pointer); stdcall;
begin end;
{ @end $4BE868 }

{ @routine $4BE870 xglEnableClientState_Null }
procedure xglEnableClientState_Null(aArray: Cardinal); stdcall;
begin end;
{ @end $4BE870 }

{ @routine $4BE878 xglDisableClientState_Null }
procedure xglDisableClientState_Null(aArray: Cardinal); stdcall;
begin end;
{ @end $4BE878 }

{ @routine $4BE880 xglBeginUpdate }
procedure xglBeginUpdate;
begin
   if TextureUpdateDepth=0 then begin
      TextureUpdateDepth:=1;
      PendingTextureMappingMode:=xglMapTexCoordMode;
   end else Inc(TextureUpdateDepth);
end;
{ @end $4BE880 }

{ @routine $4BE8A8 xglEndUpdate }
procedure xglEndUpdate;
begin
   Dec(TextureUpdateDepth);
   if (TextureUpdateDepth=0) and (PendingTextureMappingMode<>xglMapTexCoordMode) then begin
      case PendingTextureMappingMode of
         mtcmNull      : xglMapTexCoordToNull;
         mtcmMain      : xglMapTexCoordToMain;
         mtcmDual      : xglMapTexCoordToDual;
         mtcmSecond    : xglMapTexCoordToSecond;
         mtcmArbitrary : xglMapTexCoordToArbitrary(TextureUnitMap);


      end;
   end;
end;
{ @end $4BE8A8 }

{ @routine $4BE924 xglPushState }
procedure xglPushState;
var
   i : Integer;
begin

   i:=Length(TextureStateStack);
   SetLength(TextureStateStack, i+1);
   TextureStateStack[i]:=xglMapTexCoordMode;
end;
{ @end $4BE924 }

{ @routine $4BE960 xglPopState }
procedure xglPopState;
var
   i : Integer;
begin

   i:=Length(TextureStateStack)-1;

   case TextureStateStack[i] of
      mtcmNull      : xglMapTexCoordToNull;
      mtcmMain      : xglMapTexCoordToMain;
      mtcmDual      : xglMapTexCoordToDual;
      mtcmSecond    : xglMapTexCoordToSecond;
      mtcmArbitrary : xglMapTexCoordToArbitrary(TextureUnitMap);


   end;
   SetLength(TextureStateStack, i);
end;
{ @end $4BE960 }

{ @routine $4BE9E8 xglForbidSecondTextureUnit }
procedure xglForbidSecondTextureUnit;
begin
   vSecondTextureUnitForbidden:=True;
end;
{ @end $4BE9E8 }

{ @routine $4BE9F0 xglAllowSecondTextureUnit }
procedure xglAllowSecondTextureUnit;
begin
   vSecondTextureUnitForbidden:=False;
end;
{ @end $4BE9F0 }

{ @routine $4BE9F8 xglSetMapTexCoordMode }
procedure xglSetMapTexCoordMode(Mode: TMapTexCoordMode);
begin
  case Mode of
    mtcmNull: xglMapTexCoordToNull;
    mtcmMain: xglMapTexCoordToMain;
    mtcmDual: xglMapTexCoordToDual;
    mtcmSecond: xglMapTexCoordToSecond;
    mtcmArbitrary: xglMapTexCoordToArbitrary(TextureUnitMap);
  end;
end;
{ @end $4BE9F8 }

{ @routine $4BEA50 xglMapTexCoordToNull }
procedure xglMapTexCoordToNull;
begin
   if TextureUpdateDepth<>0 then
      PendingTextureMappingMode:=mtcmNull
   else if xglMapTexCoordMode<>mtcmNull then begin
      xglMapTexCoordMode:=mtcmNull;

      xglTexCoord2f:=glTexCoord2f_Null;
      xglTexCoord2fv:=glTexCoord2fv_Null;
      xglTexCoord3f:=glTexCoord3f_Null;
      xglTexCoord3fv:=glTexCoord3fv_Null;
      xglTexCoord4f:=glTexCoord4f_Null;
      xglTexCoord4fv:=glTexCoord4fv_Null;

      xglTexGenf:=glTexGenf_Null;
      xglTexGenfv:=glTexGenfv_Null;
      xglTexGeni:=glTexGeni_Null;
      xglTexGeniv:=glTexGeniv_Null;

      xglTexCoordPointer:=xglTexCoordPointer_Null;
      xglEnableClientState:=xglEnableClientState_Null;
      xglDisableClientState:=xglDisableClientState_Null;

      xglEnable:=glEnable_Null;
      xglDisable:=glDisable_Null;
   end;
end;
{ @end $4BEA50 }

{ @routine $4BEB0C xglMapTexCoordToMain }
procedure xglMapTexCoordToMain;
begin
   if TextureUpdateDepth<>0 then
      PendingTextureMappingMode:=mtcmMain
   else if xglMapTexCoordMode<>mtcmMain then begin
      xglMapTexCoordMode:=mtcmMain;

      xglTexCoord2f:=glTexCoord2f;
      xglTexCoord2fv:=glTexCoord2fv;
      xglTexCoord3f:=glTexCoord3f;
      xglTexCoord3fv:=glTexCoord3fv;
      xglTexCoord4f:=glTexCoord4f;
      xglTexCoord4fv:=glTexCoord4fv;

      xglTexGenf:=glTexGenf;
      xglTexGenfv:=glTexGenfv;
      xglTexGeni:=glTexGeni;
      xglTexGeniv:=glTexGeniv;

      xglTexCoordPointer:=glTexCoordPointer;
      xglEnableClientState:=glEnableClientState;
      xglDisableClientState:=glDisableClientState;

      xglEnable:=glEnable;
      xglDisable:=glDisable;
   end;
end;
{ @end $4BEB0C }

{ @routine $4BEBC8 xglMapTexCoordToSecond }
procedure xglMapTexCoordToSecond;
begin
   if vSecondTextureUnitForbidden then begin
      xglMapTexCoordToNull;
      Exit;
   end;
   if TextureUpdateDepth<>0 then
      PendingTextureMappingMode:=mtcmSecond
   else if xglMapTexCoordMode<>mtcmSecond then begin
      xglMapTexCoordMode:=mtcmSecond;

      xglTexCoord2f:=glTexCoord2f_Second;
      xglTexCoord2fv:=glTexCoord2fv_Second;
      xglTexCoord3f:=glTexCoord3f_Second;
      xglTexCoord3fv:=glTexCoord3fv_Second;
      xglTexCoord4f:=glTexCoord4f_Second;
      xglTexCoord4fv:=glTexCoord4fv_Second;

      xglTexGenf:=glTexGenf_Second;
      xglTexGenfv:=glTexGenfv_Second;
      xglTexGeni:=glTexGeni_Second;
      xglTexGeniv:=glTexGeniv_Second;

      xglTexCoordPointer:=xglTexCoordPointer_Second;
      xglEnableClientState:=xglEnableClientState_Second;
      xglDisableClientState:=xglDisableClientState_Second;

      xglEnable:=glEnable_Second;
      xglDisable:=glDisable_Second;
   end;
end;
{ @end $4BEBC8 }

{ @routine $4BEC98 xglMapTexCoordToDual }
procedure xglMapTexCoordToDual;
begin
   if vSecondTextureUnitForbidden then begin
      xglMapTexCoordToMain;
      Exit;
   end;
   if TextureUpdateDepth<>0 then
      PendingTextureMappingMode:=mtcmDual
   else if xglMapTexCoordMode<>mtcmDual then begin
      xglMapTexCoordMode:=mtcmDual;

      xglTexCoord2f:=glTexCoord2f_Dual;
      xglTexCoord2fv:=glTexCoord2fv_Dual;
      xglTexCoord3f:=glTexCoord3f_Dual;
      xglTexCoord3fv:=glTexCoord3fv_Dual;
      xglTexCoord4f:=glTexCoord4f_Dual;
      xglTexCoord4fv:=glTexCoord4fv_Dual;

      xglTexGenf:=glTexGenf_Dual;
      xglTexGenfv:=glTexGenfv_Dual;
      xglTexGeni:=glTexGeni_Dual;
      xglTexGeniv:=glTexGeniv_Dual;

      xglTexCoordPointer:=xglTexCoordPointer_Dual;
      xglEnableClientState:=xglEnableClientState_Dual;
      xglDisableClientState:=xglDisableClientState_Dual;

      xglEnable:=glEnable_Dual;
      xglDisable:=glDisable_Dual;
   end;
end;
{ @end $4BEC98 }

{ @routine $4BED68 xglMapTexCoordToArbitrary }
procedure xglMapTexCoordToArbitrary(const units : array of Cardinal);
var
   i, j, n : Integer;
begin
   n:=Length(units);
   SetLength(TextureUnitMap, n);
   j:=0;
   LastTextureUnit:=n-1;
   for i:=0 to LastTextureUnit do begin
      if (not vSecondTextureUnitForbidden) or (units[i]<>$84C1) then begin
         TextureUnitMap[j]:=units[i];
         Inc(j);
      end;
   end;

   if TextureUpdateDepth<>0 then
      PendingTextureMappingMode:=mtcmArbitrary
   else if xglMapTexCoordMode<>mtcmArbitrary then begin

      xglMapTexCoordMode:=mtcmArbitrary;

      xglTexCoord2f:=glTexCoord2f_Arbitrary;
      xglTexCoord2fv:=glTexCoord2fv_Arbitrary;
      xglTexCoord3f:=glTexCoord3f_Arbitrary;
      xglTexCoord3fv:=glTexCoord3fv_Arbitrary;
      xglTexCoord4f:=glTexCoord4f_Arbitrary;
      xglTexCoord4fv:=glTexCoord4fv_Arbitrary;

      xglTexGenf:=glTexGenf_Arbitrary;
      xglTexGenfv:=glTexGenfv_Arbitrary;
      xglTexGeni:=glTexGeni_Arbitrary;
      xglTexGeniv:=glTexGeniv_Arbitrary;

      xglTexCoordPointer:=xglTexCoordPointer_Arbitrary;
      xglEnableClientState:=xglEnableClientState_Arbitrary;
      xglDisableClientState:=xglDisableClientState_Arbitrary;

      xglEnable:=glEnable_Arbitrary;
      xglDisable:=glDisable_Arbitrary;
   end;
end;
{ @end $4BED68 }

{ @routine $4BEEA8 xglMapTexCoordToMask }
procedure xglMapTexCoordToArbitrary(const bitWiseUnits : Cardinal); // @identity xglMapTexCoordToMask
var
   i, n : Integer;
   units : array of Cardinal;
begin
   n:=0;
   for i:=0 to 7 do begin
      if (bitWiseUnits and (1 shl i))<>0 then
         Inc(n);
   end;
   SetLength(units, n);
   n:=0;
   for i:=0 to 7 do begin
      if (bitWiseUnits and (1 shl i))<>0 then begin
         units[n]:=$84C0+i;
         Inc(n);
      end;
   end;
   xglMapTexCoordToArbitrary(units);
end;
{ @end $4BEEA8 }

{ @routine $4BEF4C xglMapTexCoordToArbitraryAdd }
procedure xglMapTexCoordToArbitraryAdd(const bitWiseUnits : Cardinal);
var
   n : Cardinal;
begin
   n:=xglGetBitwiseMapping;
   xglMapTexCoordToArbitrary(n or bitWiseUnits);
end;
{ @end $4BEF4C }

{ @routine $4BEF60 xglGetBitwiseMapping }
function xglGetBitwiseMapping: Cardinal;
var
  Mode: TMapTexCoordMode;
  I: Cardinal;
begin
  if TextureUpdateDepth > 0 then Mode := PendingTextureMappingMode
  else Mode := xglMapTexCoordMode;
  Result := 0;
  case Mode of
    mtcmMain: Result := 1;
    mtcmDual: Result := 3;
    mtcmSecond: Result := 2;
    mtcmArbitrary:
      for I := 0 to LastTextureUnit do
        Result := Result or (1 shl (TextureUnitMap[I] - $84C0));
  end;
end;
{ @end $4BEF60 }

// @unit-initialization $4BF03C
// @unit-finalization $4BEFD4
initialization
  xglMapTexCoordMode := mtcmUndefined;
  xglMapTexCoordToNull;
end.
