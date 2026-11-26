unit GB007468C4;
interface
type
TNode = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Pointer;
  Pad1: array[0..$30-$10-1] of Byte;
  F30: Boolean;
  Pad2: array[0..$40-$31-1] of Byte;
  F40: TNode;
  F44: TNode;
end;
TF2C = class(TObject)
  procedure dep_0074A444(P: Pointer);
end;
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: TF2C;
  procedure dep_007456E4(var N: TNode; Q: Pointer);
  procedure sub_007468C4(N: TNode; Q: Pointer);
end;
implementation
procedure TF2C.dep_0074A444(P: Pointer); begin end;
procedure TX.dep_007456E4(var N: TNode; Q: Pointer); begin end;
procedure TX.sub_007468C4(N: TNode; Q: Pointer);
var L0, L1: TNode; P: ^Pointer;
begin
  Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q; Q := Q;

  Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self;
  P := @L0;
  if N.F30 then Exit;
  P^ := N;
  F2C.dep_0074A444(TNode(P^).FC);
  dep_007456E4(TNode(P^), Q);
  P^ := N.F40;
  L1 := N.F44;
  while ((P^ <> nil) and not TNode(P^).F30) or ((L1 <> nil) and not L1.F30) do begin
    if (P^ <> nil) and not TNode(P^).F30 then begin
      F2C.dep_0074A444(TNode(P^).FC);
      dep_007456E4(TNode(P^), Q);
      P^ := TNode(P^).F40;
    end;
    if (L1 <> nil) and not L1.F30 then begin
      F2C.dep_0074A444(L1.FC);
      dep_007456E4(L1, Q);
      L1 := L1.F44;
    end;
  end;
end;
end.
