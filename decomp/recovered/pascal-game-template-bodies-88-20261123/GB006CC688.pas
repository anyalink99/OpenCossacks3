unit GB006CC688;
interface
type
TGS = record A: Integer; end;
PGS = ^TGS;
TQ = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PGS;
  Pad1: array[0..$102-$68-1] of Byte;
  F102: Boolean;
end;
TXZBufferEffect = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Boolean;
  F11: ByteBool;
  F12: Boolean;
  F13: ByteBool;
  F14: Boolean;
  F15: Boolean;
  procedure M144(A: Integer; P: TQ);
end;
procedure dep_0088F0E0(var G: TGS; C: Byte; B: Boolean);
procedure dep_0088FAF8(var G: TGS; B: Boolean);
implementation
procedure dep_0088F0E0(var G: TGS; C: Byte; B: Boolean); begin end;
procedure dep_0088FAF8(var G: TGS; B: Boolean); begin end;
procedure TXZBufferEffect.M144(A: Integer; P: TQ);
begin
  if (P.F102 or F14) and (not P.F102 or F15) then begin
    if F13 <> F12 then
      dep_0088F0E0(P.F64^, 5, F13);
    if F11 <> F10 then
      dep_0088FAF8(P.F64^, F11);
  end;
end;
end.
