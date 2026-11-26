unit GB0056DA00;
interface
type
TGP = procedure(N: Single); stdcall;
TOSWSMFMOD = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: Single;
  F38: Single;
  F3C: Single;
  Pad1: array[0..$84-$40-1] of Byte;
  F84: Boolean;
  procedure sub_0056DA00;
end;
var
  dep_008FC9B4: ^Integer;
  dep_008FC6B0: ^Integer;
  dep_008FC788: ^Integer;
implementation
procedure TOSWSMFMOD.sub_0056DA00;
begin
  if F84 then begin
    TGP(dep_008FC9B4^ + 0)(F34);
    TGP(dep_008FC6B0^ + 0)(F38);
    TGP(dep_008FC788^ + 0)(F3C);
  end;
end;
end.