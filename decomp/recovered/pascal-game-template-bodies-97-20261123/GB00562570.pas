unit GB00562570;
interface
type TV3 = record X, Y, Z: Single; end;
TC004F338C = class(TObject)
  procedure dep_004F4248;
  procedure dep_004F4410(var A, B: TV3; O: TObject; P: Pointer);
end;
TF8 = class(TObject)
  function dep_004FB3F0(A, B: Integer): TObject;
end;
TF60 = class(TObject)
  F4: Integer;
  F8: TF8;
end;
TM = class(TObject)
  Pad: array[0..$60-5] of Byte;
  F60: TF60;
end;
TL = class(TObject)
  function dep_0089DF30(I: Integer): TM;
end;
TX = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: TL;
  F10: Integer;
  F14: TC004F338C;
  Pad2: array[0..$28-$18-1] of Byte;
  F28: Integer;
  function dep_00562434: Integer;
  procedure dep_005624AC(var A, B: TV3);
  procedure sub_00562570(P: Pointer);
end;
implementation
procedure TC004F338C.dep_004F4248; begin end;
procedure TC004F338C.dep_004F4410(var A, B: TV3; O: TObject; P: Pointer); begin end;
function TF8.dep_004FB3F0(A, B: Integer): TObject; begin Result := nil; end;
function TL.dep_0089DF30(I: Integer): TM; begin Result := nil; end;
function TX.dep_00562434: Integer; begin Result := 0; end;
procedure TX.dep_005624AC(var A, B: TV3); begin end;
procedure TX.sub_00562570(P: Pointer);
var O: TObject; A, B: TV3; L: TC004F338C;
begin
  if dep_00562434 > 0 then begin
    if F14 = nil then F14 := TC004F338C.Create;
    dep_005624AC(A, B);
    O := FC.dep_0089DF30(F28).F60.F8.dep_004FB3F0(0, 0);
    try
      L := F14;
      L.dep_004F4248;
      L.dep_004F4410(A, B, O, P);
    finally
      O.Free;
    end;
  end;
end;
end.
