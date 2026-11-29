unit GB004BF03C_P13;
{ _Unit98 is GLScene's XOpenGL (OSWXOpenGL in its RTTI): the initialization clears the
  second-texture-unit veto and resets the texture coordinate mapping. The unit's managed
  globals (the mapping-mode stack and the complex-mapping table, finalized by the accepted
  _Unit98.Finalization) make the compiler wrap the section in try/finally. }
interface
type
  TMapTexCoordMode = (mtcmUndefined, mtcmNull, mtcmMain, mtcmDual, mtcmSecond, mtcmArbitrary);
var
  dep_00902E04: Boolean;                         { vSecondTextureUnitForbidden }
  dep_00902E50: array of TMapTexCoordMode;       { mapping-mode stack }
  dep_00902E54: array of Cardinal;               { complex mapping table }
procedure dep_004BEA50;                          { resets the texture coordinate mapping }
implementation
procedure dep_004BEA50;
begin
end;
initialization
  dep_00902E04 := False;
  dep_004BEA50;
end.
