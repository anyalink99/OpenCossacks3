unit GB00508818;
interface
type
TV = record X, Y, Z: Single; end;
TO2 = class(TObject)
  function dep_004A9D98(I: Integer): TV;
end;
TB = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_004A9670(N: Integer);
  procedure dep_004A9C10(const V: TV);
  procedure dep_004A9C50(const A, B, C: TV);
  procedure dep_004F4FB8(O: TO2);
end;
TC1 = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TE = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Pointer;
  F10: Pointer;
end;
TF = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C: TE;
end;
TX = class(TObject)
  F4: Integer;
  F8: TF;
  Pad: array[0..$1C-$C-1] of Byte;
  F1C: TC1;
  F20: Byte;
  Pad2: array[0..2] of Byte;
  F24: TO2;
  procedure dep_00506454(A, B: Pointer; C: TC1);
  procedure sub_00508818(A: Pointer; B: TB; C: Pointer);
end;
implementation
function TO2.dep_004A9D98(I: Integer): TV; begin end;
procedure TB.dep_004A9670(N: Integer); begin end;
procedure TB.dep_004A9C10(const V: TV); begin end;
procedure TB.dep_004A9C50(const A, B, C: TV); begin end;
procedure TB.dep_004F4FB8(O: TO2); begin end;
procedure TX.dep_00506454(A, B: Pointer; C: TC1); begin end;
procedure TX.sub_00508818(A: Pointer; B: TB; C: Pointer);
var O: TO2; N, I: Integer;
begin
  dep_00506454(F8.F1C.FC, A, F1C);
  dep_00506454(F8.F1C.F10, C, F1C);
  O := F24;
  case F20 of
    0, 2:
      if B <> nil then begin
        N := (F1C.F8 div 3) * 3;
        B.dep_004A9670(B.F8 + N);
        for I := 0 to N - 1 do
          B.dep_004A9C10(O.dep_004A9D98(I));
      end;
    1:
      if B <> nil then B.dep_004F4FB8(O);
    3:
      if B <> nil then begin
        B.dep_004A9670(B.F8 + (F1C.F8 - 2) * 3);
        for I := 2 to F1C.F8 - 1 do
          B.dep_004A9C50(O.dep_004A9D98(0), O.dep_004A9D98(I - 1), O.dep_004A9D98(I));
      end;
  end;
end;
end.
