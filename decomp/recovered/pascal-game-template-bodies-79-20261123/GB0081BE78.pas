unit GB0081BE78;
interface
type
TV0081BE78 = class(TObject)
  Pad0: array[0..$AC-$4-1] of Byte;
  FAC: Boolean;
  Pad1: array[0..$BD-$AD-1] of Byte;
  FBD: Boolean;
  FBE: Boolean;
  FBF: Boolean;
  FC0: Boolean;
  FC1: Boolean;
  Pad2: array[0..$C4-$C2-1] of Byte;
  FC4: Integer;
  FC8: Boolean;
  procedure sub_0081BE78;
end;
var dep_008FC688, dep_008FCE0C, dep_008FC1C4, dep_008FC6B8, dep_008FC914: ^Boolean;
var dep_008FC87C: ^Integer;
procedure dep_004AFBC4(N: Cardinal; P: PInteger); stdcall;
function dep_004B004C: Byte;
implementation
procedure dep_004AFBC4(N: Cardinal; P: PInteger); stdcall; begin end;
function dep_004B004C: Byte; begin Result := 0; end;
procedure TV0081BE78.sub_0081BE78;
begin
  FC8 := True;
  FBE := dep_008FC688^;
  FBF := dep_008FCE0C^;
  FBD := dep_008FC1C4^;
  FC0 := dep_008FC6B8^;
  FC1 := dep_008FC914^;
  if FC0 = False then FC8 := False;
  if dep_008FC87C^ = 0 then FC8 := False;
  if FBE = False then FC8 := False;
  if FBF = False then FC8 := False;
  dep_004AFBC4($84E2, @FC4);
  if FC4 < 2 then FC8 := False;
  if FC8 and FC1 and (dep_004B004C = 1) then FAC := True;
end;
end.
