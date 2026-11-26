unit GB004CFE34;
interface
type
TI = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF38(P: TObject): Integer;
  procedure dep_0089DE54(I: Integer);
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Integer;
  F44: Integer;
  F48: TL;
  procedure sub_004CFE34(P: TObject);
end;
procedure dep_0089151C(var L: TL);
implementation
function TL.dep_0089DF38(P: TObject): Integer; begin Result := 0; end;
procedure TL.dep_0089DE54(I: Integer); begin end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure dep_0089151C(var L: TL); begin end;
procedure TX.sub_004CFE34(P: TObject);
var I: Integer;
begin
  if F48 <> nil then begin
    I := F48.dep_0089DF38(P);
    if I >= 0 then
      if F48.FC = 1 then begin
        dep_0089151C(F48);
        F40 := 0;
      end else begin
        F48.dep_0089DE54(I);
        F40 := F48.dep_0089DF30(0).F20;
      end;
  end;
end;
end.
