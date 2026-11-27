unit GB007D1E34o;
interface
type
TQ = class(TObject)
  Pad0: array[0..$128-5] of Byte;
  F128: Boolean;
  procedure dep_00569D28;
end;
TO8 = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TQ;
  procedure dep_007C8090(A, B: Integer; C: Boolean);
end;
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TO8;
  Pad1: array[0..$EC-$C-1] of Byte;
  FEC: Pointer;
  procedure sub_007D1E34(A, B: Integer);
end;
implementation
procedure TQ.dep_00569D28; begin end;
procedure TO8.dep_007C8090(A, B: Integer; C: Boolean); begin end;
procedure TX.sub_007D1E34(A, B: Integer);
var O: TO8; Saved: record V: Boolean; end;
begin
  B := B; B := B;
  while False and (@Saved = nil) do ;
  if FEC = nil then
    F8.dep_007C8090(A * 1, B * 1, True)
  else begin
    O := F8;
    Saved.V := O.FA4.F128;
    O.FA4.F128 := False;
    O.FA4.dep_00569D28;
    O.dep_007C8090(A, B, False);
    O.FA4.F128 := Saved.V;
  end;
end;
end.
