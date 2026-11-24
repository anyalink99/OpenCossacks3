unit GB005443A4I0;
interface
type TD00544210 = class(TObject) constructor dep_00544210; end; TD00544210C = class of TD00544210;
type
TW005443A4_0 = class;
TV005443A4 = class;
TW005443A4_2 = class;
TW005443A4_3 = class;
TW005443A4_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..15] of Byte;
  F20: Integer;
  F24: AnsiString;
end;
TV005443A4 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW005443A4_2;
  F24: AnsiString;
  procedure dep_005443FC;
  procedure dep_00544470(P0: TObject);
  procedure sub_005443A4(A: TW005443A4_0);
end;
TW005443A4_2 = class(TObject)
  F4: Integer;
  procedure dep_005433D0(P0: Integer);
end;
TW005443A4_3 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
var dep_00543B74: TD00544210C;
implementation
constructor TD00544210.dep_00544210;
begin end;
procedure TV005443A4.dep_005443FC;
begin end;
procedure TV005443A4.dep_00544470(P0: TObject);
begin end;
procedure TW005443A4_2.dep_005433D0(P0: Integer);
begin end;
procedure TV005443A4.sub_005443A4(A: TW005443A4_0);
var I1: Integer; T0: TW005443A4_3;
begin
  if A = nil then Exit;
  dep_005443FC;
  F20.dep_005433D0(A.F20);
  for I1 := 0 to ((A.FC) - 1) do begin
T0 := TW005443A4_3(dep_00543B74.dep_00544210);
T0.F10 := F20.F4;
dep_00544470(T0);
end;
  F24 := A.F24;
end;
end.
