unit GB00703A08;
interface
type
TPt = record X, Y: Integer; end;
TCB = procedure(var P: TPt); cdecl;
TQ = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TPt;
end;
TR = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TQ;
  procedure dep_0089307C(D: Double);
  procedure dep_00892FA4;
end;
TG = class(TObject)
  Pad0: array[0..$288-5] of Byte;
  F288: TR;
  procedure dep_00705024(R: TR);
  procedure dep_00704920(K: Byte; A: Byte);
end;
var
  dep_0090512C: TG;
  dep_008FBA70: ^Integer;
procedure sub_00703A08(A1: Byte; D: Double; A4: Boolean); cdecl;
implementation
procedure TR.dep_0089307C(D: Double); begin end;
procedure TR.dep_00892FA4; begin end;
procedure TG.dep_00705024(R: TR); begin end;
procedure TG.dep_00704920(K: Byte; A: Byte); begin end;
procedure sub_00703A08(A1: Byte; D: Double; A4: Boolean); cdecl;
var L: TPt; R: TR; V: Byte;
begin
  if (dep_0090512C <> nil) and (dep_0090512C.F288 <> nil) then begin
    R := dep_0090512C.F288;
    dep_0090512C.F288 := nil;
    case A1 of 0..255: ; end;
    if A4 then ;
    if A1 = 1 then begin
      R.dep_0089307C(D);
      TCB(dep_008FBA70^ + 0)(L);
      R.F10.F20 := L;
      R.dep_00892FA4;
      dep_0090512C.dep_00705024(R);
    end;
    dep_0090512C.dep_00704920(2, A1);
  end;
end;
end.
