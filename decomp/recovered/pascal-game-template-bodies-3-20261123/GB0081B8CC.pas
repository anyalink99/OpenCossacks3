unit GB0081B8CC;
interface
type
TR = packed record Pad: array[0..$17] of Byte; F: Integer; end; PTR = ^TR;
TV0081B8CC = class;
TW0081B8CC = class;
TV0081B8CC = class(TObject) Pad0: array[0..219] of Byte; FX: TW0081B8CC; procedure sub_0081B8CC(P: PTR); end;
TW0081B8CC = class(TObject)  procedure dep_004E9A90(Q: Pointer); end;
implementation
procedure TW0081B8CC.dep_004E9A90(Q: Pointer);
begin end;
procedure TV0081B8CC.sub_0081B8CC(P: PTR);
begin FX.dep_004E9A90(@P^.F); end;
end.
