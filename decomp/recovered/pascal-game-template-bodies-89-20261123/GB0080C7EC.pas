//@TS.sub_0080C7EC
unit GB0080C7EC;
interface
type
TI = class(TObject)
  Pad: array[0..$138-5] of Byte;
  F138: Pointer;
end;
PIArr = ^TIArr;
TIArr = array[0..$FFFFF] of TI;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
  procedure dep_0089DE54(I: Integer);
end;
TS = class(TObject)
  F4: TL;
  procedure sub_0080C7EC(I: Integer);
end;
implementation
procedure TL.dep_0089DE54(I: Integer); begin end;
procedure TS.sub_0080C7EC(I: Integer);
begin
  if (I >= 0) and (I < F4.FC) then begin
    with F4.F8^[I] do begin
      F138 := nil;
      Free;
    end;
    F4.dep_0089DE54(I);
  end;
end;
end.
