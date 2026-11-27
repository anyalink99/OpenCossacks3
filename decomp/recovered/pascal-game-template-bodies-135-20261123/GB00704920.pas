unit GB00704920;
interface
type
TEv = procedure(K: Byte) of object;
TX = class(TObject)
  Pad0: array[0..$2A0-5] of Byte;
  F2A0: TEv;
  Pad1: array[0..$2CC-$2A8-1] of Byte;
  F2CC: TObject;
  F2D0: TObject;
  F2D4: TObject;
  F2D8: TObject;
  F2DC: TObject;
  F2E0: TObject;
  procedure sub_00704920(K: Byte);
end;
implementation
procedure TX.sub_00704920(K: Byte);
  procedure dep_0070486C(O: Pointer);
  begin
    F2CC := TObject(O);
  end;

begin
  if Assigned(F2A0) then F2A0(K);
  if F2CC <> nil then
    case K of
      1: if F2D0 <> nil then dep_0070486C(Pointer(F2D0));
      2: if F2D4 <> nil then dep_0070486C(Pointer(F2D4));
      3: if F2D8 <> nil then dep_0070486C(Pointer(F2D8));
      4: if F2DC <> nil then dep_0070486C(Pointer(F2DC));
      5: if F2E0 <> nil then dep_0070486C(Pointer(F2E0));
    end;
end;
end.
