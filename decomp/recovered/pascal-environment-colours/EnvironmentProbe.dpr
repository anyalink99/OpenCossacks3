library EnvironmentProbe;
uses EnvironmentColours;
var Keep:array[0..1]of Pointer;Table:TEnvironmentColourTableView;
begin Keep[0]:=Pointer(TEnvironmentColourItemView);Keep[1]:=Pointer(TEnvironmentColourTableView);
if ParamCount=-1 then begin Table.ResetDefaults;Table.Items[0].LoadFromValues(nil);Table.LoadFromResource('owned.palette');end;
end.
