unit GB007AEB38;
//SYM TX.sub_007AEB38
interface
type
TVec3 = record X, Y, Z: Single; end;
TO1 = class(TObject) procedure dep_00890D28(var V: TVec3); end;
TO2 = class(TObject) Pad0: array[0..$44-5] of Byte; F44: TO1; end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TO1;
  Pad1: array[0..$B4-$48-1] of Byte;
  FB4: TO2;
  function dep_007AF50C(A, B: Single): Single;
  function sub_007AEB38: Single;
end;
implementation
procedure TO1.dep_00890D28(var V: TVec3); begin end;
function TX.dep_007AF50C(A, B: Single): Single; begin Result := 0; end;
function TX.sub_007AEB38: Single;
var L1, L2: TVec3;
begin
  FB4.F44.dep_00890D28(L1);
  F44.dep_00890D28(L2);
  Result := (L1.Y + L2.Y) - dep_007AF50C(L1.X + L2.X, L1.Z + L2.Z);
end;
end.
