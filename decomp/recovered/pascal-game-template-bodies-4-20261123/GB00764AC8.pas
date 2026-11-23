unit GB00764AC8;
interface
type
TV00764AC8 = class;
TW00764AC8 = class;
TV00764AC8 = class(TObject) Pad0: array[0..155] of Byte; FA: TW00764AC8; FB: TW00764AC8; FC: TW00764AC8; procedure sub_00764AC8; end;
TW00764AC8 = class(TObject)  procedure dep_004A96C4; end;
implementation
procedure TW00764AC8.dep_004A96C4;
begin end;
procedure TV00764AC8.sub_00764AC8;
begin FA.dep_004A96C4; FB.dep_004A96C4; FC.dep_004A96C4; end;
end.
