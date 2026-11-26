unit GB008830EC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TQ = class(TObject)
  procedure dep_00881C40(const V: TVec4);
end;
PQA = ^TQA;
TQA = array[0..0] of TQ;
TL = class(TObject)
  F4: Integer;
  F8: PQA;
  FC: Integer;
end;
TXDebugLinesManager = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TVec4;
  Pad1: array[0..$48-$40-1] of Byte;
  F48: TL;
  procedure sub_008830EC(const V: TVec4);
end;
implementation
procedure TQ.dep_00881C40(const V: TVec4); begin end;
procedure TXDebugLinesManager.sub_008830EC(const V: TVec4);
var I: Integer;
begin
  F30 := V;
  for I := F48.FC - 1 downto 0 do F48.F8^[I].dep_00881C40(V);
end;
end.