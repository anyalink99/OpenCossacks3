unit GB00506408;
interface
type
TR = record A, B: Integer; end;
TQ = class(TObject)
  procedure dep_004FA3E4(const P: TR; B: Integer);
end;
TF8 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TQ;
end;
T1C = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Pointer;
  Pad1: array[0..$24-$C-1] of Byte;
  F24: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TF8;
  Pad1: array[0..$1C-$C-1] of Byte;
  F1C: T1C;
  F20: Byte;
  procedure dep_00506264(const P: TR);
  procedure sub_00506408(const P: TR);
end;
var dep_008F5CA0: array[Byte] of Integer;
procedure dep_004AFB84(A, B, C: Integer; D: Pointer); stdcall;
implementation
procedure TQ.dep_004FA3E4(const P: TR; B: Integer); begin end;
procedure TX.dep_00506264(const P: TR); begin end;
procedure dep_004AFB84(A, B, C: Integer; D: Pointer); stdcall; begin end;
procedure TX.sub_00506408(const P: TR);
begin
  if F1C.F8 <> nil then begin
    F8.F1C.dep_004FA3E4(P, 0);
    dep_00506264(P);
    with F1C do
      dep_004AFB84(dep_008F5CA0[F20], Integer(F8), $1405, Pointer(F24));
  end;
end;
end.
