unit GB0073B520;
interface
type
TV0073B520 = class;
TW0073B520_1 = class;
TV0073B520 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: Single;
  FA8: Single;
  function dep_0073B660(P0: Single): Single;
  procedure sub_0073B520(A: TW0073B520_1);
end;
TW0073B520_1 = class(TObject)
  procedure dep_004C4ED0(var P0);
end;
procedure dep_004A21E8(var P0; P1: Single; P2: Single; P3: Single);
implementation
function TV0073B520.dep_0073B660(P0: Single): Single;
begin Result := 0; end;
procedure TW0073B520_1.dep_004C4ED0(var P0);
begin end;
procedure dep_004A21E8(var P0; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV0073B520.sub_0073B520(A: TW0073B520_1);
var S4: array[0..11] of Byte; S0: Integer;
begin
  dep_004A21E8(S4, dep_0073B660((FA8 * 0.5)), (FA4 * 0.5), 0.0);
  A.dep_004C4ED0(S0);
end;
end.
