//@TS.sub_008942C4
unit GB008942C4;
interface
type
TL = class(TObject)
  F4: Integer;
  F8: Pointer;
  FC: Integer;
  procedure dep_0089DE54(I: Integer);
  procedure dep_0089DF80(I: Integer; P: Pointer);
end;
TS = class(TObject)
  Pad: array[0..$24-5] of Byte;
  F24: TL;
  function dep_00893908(P: Pointer): Integer;
  procedure sub_008942C4(P: Pointer);
end;
implementation
procedure TL.dep_0089DE54(I: Integer); begin end;
procedure TL.dep_0089DF80(I: Integer; P: Pointer); begin end;
function TS.dep_00893908(P: Pointer): Integer; begin Result := 0; end;
procedure TS.sub_008942C4(P: Pointer);
var I: Integer;
begin
  I := dep_00893908(P);
  if (I > 0) and (I < F24.FC) then begin
    F24.dep_0089DE54(I);
    F24.dep_0089DF80(0, P);
  end;
end;
end.
