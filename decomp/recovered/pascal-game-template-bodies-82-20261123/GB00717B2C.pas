unit GB00717B2C;
interface
type
TX = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: Byte;
  Pad1: array[0..$1D1-$75-1] of Byte;
  F1D1: Boolean;
  F1D2: Boolean;
  F1D3: Boolean;
  procedure dep_00717A74(B: Boolean);
  procedure dep_00717A84(B: Boolean);
  procedure sub_00717B2C;
end;
implementation
procedure TX.dep_00717A74(B: Boolean); begin end;
procedure TX.dep_00717A84(B: Boolean); begin end;
procedure TX.sub_00717B2C;
begin
  dep_00717A74(F1D1 and F1D2 and (F74 <> 0));
  dep_00717A84(F1D1 and F1D3 and (F74 = 2));
end;
end.
