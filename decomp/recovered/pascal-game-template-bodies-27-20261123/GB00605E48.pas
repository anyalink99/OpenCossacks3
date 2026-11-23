unit GB00605E48;
interface
type
TV00605E48 = class;
TW00605E48_1 = class;
TV00605E48 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00605E48_1;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  function dep_00605D68: Integer;
  procedure sub_00605E48(A: Integer; B: Integer; S0: Single; S1: Single);
end;
TW00605E48_1 = class(TObject)
  function dep_0060590C(P0: Integer; P1: Single; P2: Single): Integer;
end;
procedure dep_006057C8(P0: Integer; P1: Byte);
implementation
function TV00605E48.dep_00605D68: Integer;
begin Result := 0; end;
function TW00605E48_1.dep_0060590C(P0: Integer; P1: Single; P2: Single): Integer;
begin Result := 0; end;
procedure dep_006057C8(P0: Integer; P1: Byte);
begin end;
procedure TV00605E48.sub_00605E48(A: Integer; B: Integer; S0: Single; S1: Single);
var L0: Integer;
begin
  L0 := F14;
  if L0 < 0 then Exit;
  if L0 >= dep_00605D68 then Exit;
  dep_006057C8(FC.dep_0060590C(F14, S0, S1), 1);
end;
end.
