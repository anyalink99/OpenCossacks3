unit GB00851C50;
interface
type
TV00851C50 = class;
TW00851C50_1 = class;
TV00851C50 = class(TObject) Pad0: array[0..3] of Byte; F8: TW00851C50_1; FC: Integer; procedure sub_00851C50; end;
TW00851C50_1 = class(TObject)  procedure dep_008534D8(P0: Integer); end;
implementation
procedure TW00851C50_1.dep_008534D8(P0: Integer);
begin end;
procedure TV00851C50.sub_00851C50;
begin F8.dep_008534D8(FC); end;
end.
