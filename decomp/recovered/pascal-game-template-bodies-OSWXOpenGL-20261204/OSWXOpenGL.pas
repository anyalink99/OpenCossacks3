unit OSWXOpenGL;

{ Source revision of GB004BEFD4 (game-template-bodies-94-20261123), GB004BE960 (game-template-bodies-139-20261123)
  and C3XOpenGL.xglMapTexCoordMask (opengl-loader-57): the real unit OSWXOpenGL, the OSW fork of GLScene's XOpenGL
  (IDR unit segment _Unit98; the unit name is the DynUnitName of its anonymous TypeInfo `.3`..`.5` and the
  EnumUnitName of TMapTexCoordMode, TypeInfo 0x4BDD4C). Code, types and variables are GLScene's XOpenGL as in the
  accepted C3XOpenGL.pas (opengl-loader-57); the assertions compile away (-$C-), as in the native unit.

  The fork adds one interface typed constant, the mode names (DATA 0x8F4CE8, 6 AnsiString cells; literals at CODE
  0x4BDDBC..0x4BDE3B right after the enum TypeInfo). XObjectEffect reads it through the imported-data cell 0x8FC114;
  nothing in this unit reads it; the unit finalization finalizes it (FinalizeArray(names, TypeInfo(String), 6)), and
  the managed typed constant stays linked without any reader (measured: the harness needs no reference to it). Its
  identifier is not in any image (typed constants have no RTTI): `cMapTexCoordModeNames` follows GLScene's c-prefix
  for constants. Delphi 7 numbers a unit's anonymous types in declaration order: the names constant's array type and
  entering the implementation section take the first two numbers, then vStateStack is `.3` (array of
  TMapTexCoordMode, 0x4BDE3C), vComplexMapping `.4` (array of Cardinal, 0x4BDE60) and xglMapTexCoordMask's local
  units `.5` (array of Cardinal, 0x4BEE84) (measured); RW/XIII (2011) builds of the unit lack the constant and have
  `.2`..`.4`. xglPopState (vStateStack and vComplexMapping) and xglMapTexCoordMask (`.5`) are revised with the
  finalization: with the finalization alone the variables are smart-linked away together with their DynArrayClear
  (OSWScreen revision's measurement).

  Variables bind to their native cells by their MAP symbols (owner decision 2026-12-01): vStateStack 0x902E50,
  vComplexMapping 0x902E54 (BSS), cMapTexCoordModeNames 0x8F4CE8 (initialized DATA). The mapping routines this unit
  keeps in other layers stay `dep_<VA>` boundaries: xglMapTexCoordToNull 0x4BEA50, xglMapTexCoordToMain 0x4BEB0C,
  xglMapTexCoordToSecond 0x4BEBC8, xglMapTexCoordToDual 0x4BEC98 (opengl-loader-57 / opengl-texcoord-modes-20261121)
  and xglMapTexCoordToArbitrary 0x4BED68 (opengl-loader-57). }

interface

uses C3GLTypes;

type
   TMapTexCoordMode = (mtcmUndefined, mtcmNull, mtcmMain, mtcmDual, mtcmSecond,
                       mtcmArbitrary);

const
   cMapTexCoordModeNames : array [TMapTexCoordMode] of String =
      ('mtcmUndefined', 'mtcmNull', 'mtcmMain', 'mtcmDual', 'mtcmSecond', 'mtcmArbitrary');

procedure dep_004BEA50;                                     { xglMapTexCoordToNull }
procedure dep_004BEB0C;                                     { xglMapTexCoordToMain }
procedure dep_004BEBC8;                                     { xglMapTexCoordToSecond }
procedure dep_004BEC98;                                     { xglMapTexCoordToDual }
procedure dep_004BED68(const units : array of Cardinal);    { xglMapTexCoordToArbitrary }

{: xglTexCoord functions will define the specified texture units coordinates. }
procedure xglMapTexCoordMask(const bitWiseUnits : Cardinal);

{: Restores XOpenGL State from the stack. }
procedure xglPopState;

implementation

var
   vUpdCount : Integer;
   vUpdNewMode : TMapTexCoordMode;
   vStateStack : array of TMapTexCoordMode;
   vComplexMapping : array of Cardinal;
   vComplexMappingN : Integer;

procedure dep_004BEA50; begin end;
procedure dep_004BEB0C; begin end;
procedure dep_004BEBC8; begin end;
procedure dep_004BEC98; begin end;
procedure dep_004BED68(const units : array of Cardinal); begin end;

// xglPopState
//
procedure xglPopState;
var
   i : Integer;
begin
   Assert(vUpdCount=0);
   i:=Length(vStateStack)-1;
   Assert(i>=0);
   case vStateStack[i] of
      mtcmNull      : dep_004BEA50;
      mtcmMain      : dep_004BEB0C;
      mtcmDual      : dep_004BEC98;
      mtcmSecond    : dep_004BEBC8;
      mtcmArbitrary : dep_004BED68(vComplexMapping);
   else
      Assert(False);
   end;
   SetLength(vStateStack, i);
end;

// xglMapTexCoordToArbitrary (bitwise)
//
procedure xglMapTexCoordMask(const bitWiseUnits : Cardinal);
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
         units[n]:=GL_TEXTURE0_ARB+i;
         Inc(n);
      end;
   end;
   dep_004BED68(units);
end;

end.
