unit GB0076D28C;
{$G+}
interface
uses GC0076D28C;
type
TT = class(TObject)
  procedure dep_00863FD0(const A, B: string);
  procedure dep_008640F4(const A, B: string);
  procedure dep_00863A38(P: Pointer);
end;
TP = class(TObject)
  Pad: array[4..$F] of Byte;
  F10: string;
end;
TX = class(TObject)
  Pad: array[4..$2BF] of Byte;
  F2C0: TT;
  Pad2: array[$2C4..$32B] of Byte;
  F32C: Pointer;
  procedure dep_0076C95C;
  procedure sub_0076D28C(Sender: TObject; P2: TP);
end;
implementation
procedure TT.dep_00863FD0(const A, B: string); begin end;
procedure TT.dep_008640F4(const A, B: string); begin end;
procedure TT.dep_00863A38(P: Pointer); begin end;
procedure TX.dep_0076C95C; begin end;
procedure TX.sub_0076D28C(Sender: TObject; P2: TP);
begin
  repeat
  if (F32C <> nil) and (F2C0 <> nil) then begin
    if P2 = nil then F2C0.dep_00863FD0('tag', '0')
    else F2C0.dep_008640F4('tag', P2.F10);
    dep_009048F0 := 6;
    F2C0.dep_00863A38(F32C);
    dep_0076C95C;
  end;
  until True;
end;
end.
