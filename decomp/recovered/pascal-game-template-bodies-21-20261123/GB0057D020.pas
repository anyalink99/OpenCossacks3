unit GB0057D020;
interface
type
TV0057D020 = class;
TV0057D020 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  procedure dep_0057C668(P0: Integer);
  procedure sub_0057D020;
end;
procedure dep_0057B3A4(P0: Integer; P1: Integer);
procedure dep_00412B18(var P0);
implementation
procedure TV0057D020.dep_0057C668(P0: Integer);
begin end;
procedure dep_0057B3A4(P0: Integer; P1: Integer);
begin end;
procedure dep_00412B18(var P0);
begin end;
procedure TV0057D020.sub_0057D020;
var T0: Integer;
begin
  dep_0057C668(0);
  T0 := F30;
  if Pointer(T0) <> nil then begin
dep_0057B3A4(T0, 0);
dep_00412B18(F30);
end;
  if F34 <> 0 then begin
dep_00412B18(F34);
end;
  if F38 = 0 then Exit;
  dep_00412B18(F38);
end;
end.
