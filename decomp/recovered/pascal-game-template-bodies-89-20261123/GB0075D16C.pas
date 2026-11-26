//@TS.sub_0075D16C
unit GB0075D16C;
interface
type
TL = class(TObject)
  function dep_0089DF30(I: Integer): TObject;
  procedure dep_0089DE54(I: Integer);
end;
TS = class(TObject)
  F4: TL;
  function dep_0075D1C8: Integer;
  procedure sub_0075D16C(I: Integer);
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure TL.dep_0089DE54(I: Integer); begin end;
function TS.dep_0075D1C8: Integer; begin Result := 0; end;
procedure TS.sub_0075D16C(I: Integer);
begin
  if (I >= 0) and (I < dep_0075D1C8) then begin
    F4.dep_0089DF30(I).Free;
    F4.dep_0089DE54(I);
  end;
end;
end.
