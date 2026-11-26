unit GB00704658;
interface
type
TPArr = array[0..1023] of Pointer;
TA = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: Integer;
  Pad1: array[0..$24-$C-1] of Byte;
  F24: ^TPArr;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
  Pad1: array[0..$38-$31-1] of Byte;
  F38: Pointer;
  Pad2: array[0..$27C-$3C-1] of Byte;
  F27C: TA;
  F280: TA;
  procedure sub_00704658(I: Integer; V: Pointer);
end;
implementation
procedure TX.sub_00704658(I: Integer; V: Pointer);
begin
  if (I >= 0) and (I < F27C.F8) then begin
    if V = nil then
      PPointer(Integer(@F38) + I * 4)^ := nil
    else
      PPointer(Integer(@F38) + I * 4)^ := F27C.F24^[I];
    F280.F24^[I] := V;
    F30 := True;
  end;
end;
end.
