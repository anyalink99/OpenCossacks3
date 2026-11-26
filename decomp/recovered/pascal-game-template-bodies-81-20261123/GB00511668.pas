unit GB00511668;
//sym TX.sub_00511668
{$G+}
interface
uses GC00511668;
type
TX = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: TR8;
  FB8: TR8;
  FC0: TR8;
  FC8: TR8;
  Pad1: Integer;
  FD4: Single;
  FD8: Boolean;
  procedure sub_00511668;
end;
implementation
procedure TX.sub_00511668;
begin
  FB0 := dep_008F5CCC;
  FB8 := dep_008F5CCC;
  FC8 := dep_008F5CCC;
  FC0 := dep_008F5CCC;
  FD8 := False;
  FD4 := 1;
end;
end.
