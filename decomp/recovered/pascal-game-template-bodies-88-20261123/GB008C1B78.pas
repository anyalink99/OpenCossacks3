unit GB008C1B78;
interface
type
TG = class(TObject)
  Pad0: array[0..$318-5] of Byte;
  F318: Double;
  procedure dep_0089EDDC(P: TObject);
  procedure dep_0089EF84(D: Double);
  procedure dep_0089EFC4(D: Double);
  procedure dep_0047916C;
end;
TFormStateMachines = class(TObject)
  procedure DoApplyConstants(Sender: TObject);
end;
function dep_0089ED84: TG;
implementation
procedure TG.dep_0089EDDC(P: TObject); begin end;
procedure TG.dep_0089EF84(D: Double); begin end;
procedure TG.dep_0089EFC4(D: Double); begin end;
procedure TG.dep_0047916C; begin end;
function dep_0089ED84: TG; begin Result := nil; end;
procedure TFormStateMachines.DoApplyConstants(Sender: TObject);
begin
  dep_0089ED84.dep_0089EDDC(nil);
  dep_0089ED84.F318 := 0;
  dep_0089ED84.dep_0089EF84(0);
  dep_0089ED84.dep_0089EFC4(0);
  dep_0089ED84.dep_0047916C;
end;
end.
