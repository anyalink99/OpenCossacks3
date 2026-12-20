unit GameUnit440;
{$I oc3.inc}

{ Direct3D 9 probe of the native unit at 0x8D1564..0x8D15C8 (no RTTI unit name). The game imports
  Direct3DCreate9 statically from d3d9.dll (thunk 0x8D1564). Ported from the disassembly of
  decomp/game-g/cossacks.exe. }

interface

{ 0x8D1564: the d3d9.dll import }
function Direct3DCreate9(SDKVersion: Cardinal): Pointer; stdcall; external 'd3d9.dll' name 'Direct3DCreate9';

{ 0x8D156C: R := Direct3DCreate9(SDKVersion) (interface assignment, adds a reference); then, if assigned,
  R._Release. Stdcall, R pushed last (first argument). }
procedure Sub_008D156C(var R: IInterface; SDKVersion: Integer); stdcall;

implementation

procedure Sub_008D156C(var R: IInterface; SDKVersion: Integer); stdcall;
begin
  R := IInterface(Direct3DCreate9(Cardinal(SDKVersion)));
  if R <> nil then
    R._Release;
end;

end.
