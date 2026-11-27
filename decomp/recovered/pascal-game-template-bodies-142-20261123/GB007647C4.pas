unit GB007647C4;
interface
type
TAff = array[0..2] of Single;
TGLStates = class(TObject)
  procedure dep_0088EFE8(S: Byte);
end;
TRCI = record
  Pad0: array[0..$64-1] of Byte;
  GLStates: TGLStates;
end;
TAffList = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_004A9D98(I: Integer): TAff;
end;
TL007647C4 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TAffList;
  FA4: TAffList;
  FA8: TAffList;
  procedure sub_007647C4(var rci: TRCI; A, B: Boolean);
end;
procedure dep_004AFC9C(R, G, B, A: Single); stdcall;
procedure dep_004AFC6C(M: Cardinal); stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
implementation
procedure dep_004AFC9C(R, G, B, A: Single); stdcall; begin end;
procedure dep_004AFC6C(M: Cardinal); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
procedure TGLStates.dep_0088EFE8(S: Byte); begin end;
function TAffList.dep_004A9D98(I: Integer): TAff; begin Result[0] := 0; end;
procedure TL007647C4.sub_007647C4(var rci: TRCI; A, B: Boolean);
var
  I: Integer;
begin
  rci.GLStates.dep_0088EFE8(8);
  rci.GLStates.dep_0088EFE8($14);
  rci.GLStates.dep_0088EFE8(4);
  dep_004AFC9C(1, 0, 0, 1);
  dep_004AFC6C(1);
  for I := 0 to FA0.F8 - 1 do
  begin
    dep_004AFE94(FA0.dep_004A9D98(I)[0], FA0.dep_004A9D98(I)[1], FA0.dep_004A9D98(I)[2]);
    dep_004AFE94(FA4.dep_004A9D98(I)[0], FA4.dep_004A9D98(I)[1], FA4.dep_004A9D98(I)[2]);
  end;
  dep_004AFCD4;
  dep_004AFC9C(1, 1, 0, 1);
  dep_004AFC6C(1);
  for I := 0 to FA8.F8 - 1 do
  begin
    dep_004AFE94(FA8.dep_004A9D98(I)[0], FA8.dep_004A9D98(I)[1] + 0.1, FA8.dep_004A9D98(I)[2]);
    dep_004AFE94(FA8.dep_004A9D98(I)[0], FA8.dep_004A9D98(I)[1] - 0.1, FA8.dep_004A9D98(I)[2]);
    dep_004AFE94(FA8.dep_004A9D98(I)[0] + 0.1, FA8.dep_004A9D98(I)[1], FA8.dep_004A9D98(I)[2]);
    dep_004AFE94(FA8.dep_004A9D98(I)[0] - 0.1, FA8.dep_004A9D98(I)[1], FA8.dep_004A9D98(I)[2]);
    dep_004AFE94(FA8.dep_004A9D98(I)[0], FA8.dep_004A9D98(I)[1], FA8.dep_004A9D98(I)[2] + 0.1);
    dep_004AFE94(FA8.dep_004A9D98(I)[0], FA8.dep_004A9D98(I)[1], FA8.dep_004A9D98(I)[2] - 0.1);
  end;
  dep_004AFCD4;
end;
end.
