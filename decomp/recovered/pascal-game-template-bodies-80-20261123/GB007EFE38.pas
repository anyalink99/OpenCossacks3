unit GB007EFE38;
//M TX.SetMaterialLibrary
interface
type
TM = class(TObject)
  Pad0: array[0..$28-$4-1] of Byte;
  F28: Integer;
  procedure dep_007ED714(V: Integer);
end;
TA0 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_004C49A8(I: Integer): TM;
end;
T14 = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TA0;
  procedure dep_007EF8AC(L: TObject);
end;
TE = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: T14;
end;
TL = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TE;
end;
TX = class(TObject)
  Pad0: array[0..$30-$4-1] of Byte;
  F30: TL;
  Pad1: array[0..$40-$34-1] of Byte;
  F40: TObject;
  procedure SetMaterialLibrary(V: TObject);
end;
implementation
procedure TM.dep_007ED714(V: Integer); begin end;
function TA0.dep_004C49A8(I: Integer): TM; begin Result := nil; end;
procedure T14.dep_007EF8AC(L: TObject); begin end;
function TL.dep_0089DF30(I: Integer): TE; begin Result := nil; end;
procedure TX.SetMaterialLibrary(V: TObject);
var I, J: Integer; E: TE;
begin
  F40 := V;
  for I := 0 to F30.FC - 1 do begin
    E := F30.dep_0089DF30(I);
    E.F14.dep_007EF8AC(F40);
    for J := 0 to E.F14.FA0.FC - 1 do
      E.F14.FA0.dep_004C49A8(J).dep_007ED714(E.F14.FA0.dep_004C49A8(J).F28);
  end;
end;
end.
