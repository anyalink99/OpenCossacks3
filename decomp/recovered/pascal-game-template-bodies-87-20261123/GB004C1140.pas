unit GB004C1140;
interface
type
TGP = procedure(N: Integer; P: Pointer); stdcall;
TOSWRBOHandle = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$18-$C-1] of Byte;
  F18: Boolean;
  procedure sub_004C1140;
end;
var
  dep_008F4D28: Boolean;
  dep_008FCC68: ^Integer;
procedure dep_004AFBB4;
procedure dep_004B0304;
implementation
procedure dep_004AFBB4; begin end;
procedure dep_004B0304; begin end;
procedure TOSWRBOHandle.sub_004C1140;
begin
  dep_004AFBB4;
  if dep_008F4D28 = False then TGP(dep_008FCC68^ + 0)(1, @F8);
  F18 := False;
  dep_004B0304;
end;
end.