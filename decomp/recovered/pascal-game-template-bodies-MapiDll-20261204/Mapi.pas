unit Mapi;
{ The two globals of Delphi 7 Mapi.pas (Source/Rtl/Win/Mapi.pas) that its finalization uses; the rest of the
  unit stays native. FreeLibrary is the native import thunk 0x4081EC (round 87's dep_ boundary). }
interface
var
  MAPIDLL: string = 'MAPI32.DLL';
procedure dep_004081EC(H: Integer); stdcall;
procedure sub_0044A6E0;
implementation
var
  MAPIModule: Integer = 0;
procedure dep_004081EC(H: Integer); stdcall; begin end;
procedure sub_0044A6E0;
begin end;
initialization
finalization
  if MAPIModule <> 0 then dep_004081EC(MAPIModule);
end.
