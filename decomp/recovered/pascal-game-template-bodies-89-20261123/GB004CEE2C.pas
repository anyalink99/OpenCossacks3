unit GB004CEE2C;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TE;
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TS;
  Pad1: array[0..$A8-$3D-1] of Byte;
  FA8: Boolean;
  procedure SetUseBuildList(Value: Boolean);
end;
implementation
procedure TX.SetUseBuildList(Value: Boolean);
begin
  if FA8 <> Value then begin
    FA8 := Value;
    if Value then F3C := F3C - [e0] else F3C := F3C + [e0];
  end;
end;
end.
