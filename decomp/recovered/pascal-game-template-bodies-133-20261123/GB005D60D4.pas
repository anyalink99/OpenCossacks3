unit GB005D60D4;
interface
type
TQ = class(TObject)
  Pad: array[0..$1F7-4] of Byte;
  F1F8: Single;
  F1FC: Single;
  F200: Single;
end;
TP = class(TObject)
  Pad: array[0..$B-4] of Byte;
  FC: TQ;
end;
TR = class(TObject)
  Pad: array[0..$5F-4] of Byte;
  F60: Single;
  F64: Single;
  F68: Single;
  Pad2: array[0..$8F-$6C] of Byte;
  F90: Integer;
end;
TE = class(TObject)
  Pad: array[0..$F-4] of Byte;
  F10: Integer;
end;
TF = class(TObject)
  function dep_007EB6F0: TE;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TP;
  F10: Integer;
  F14: TF;
  function dep_005D618C(N: Integer): TR;
  procedure sub_005D60D4(A, B, C: Single);
end;
implementation
function TF.dep_007EB6F0: TE; begin Result := nil; end;
function TX.dep_005D618C(N: Integer): TR; begin Result := nil; end;
procedure TX.sub_005D60D4(A, B, C: Single);
var R: TR; P: TP;
begin
  if FC <> nil then
  begin
    FC.FC.F1F8 := A;
    FC.FC.F1FC := B;
    FC.FC.F200 := C;
    R := dep_005D618C(F8);
    if R <> nil then
    begin
      R.F60 := A;
      R.F64 := B;
      R.F68 := C;
      R := dep_005D618C(R.F90);
      if R <> nil then
      begin
        R.F60 := A;
        R.F64 := B;
        R.F68 := C;
      end;
    end;
    if (F14 <> nil) and (F14.dep_007EB6F0 <> nil) then
      R := dep_005D618C(F14.dep_007EB6F0.F10)
    else
      R := nil;
    if R <> nil then
    begin
      R.F60 := A;
      R.F64 := B;
      R.F68 := C;
    end;
  end;
end;
end.
