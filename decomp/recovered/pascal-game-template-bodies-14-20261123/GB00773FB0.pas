unit GB00773FB0;
interface
type
TV00773FB0 = class;
TW00773FB0_1 = class;
TV00773FB0 = class(TObject) Pad0: array[0..383] of Byte; F184: TW00773FB0_1; F188: Integer; procedure dep_00771CEC; procedure sub_00773FB0; end;
TW00773FB0_1 = class(TObject)  procedure dep_004D2B84(P0: Integer); end;
implementation
procedure TV00773FB0.dep_00771CEC;
begin end;
procedure TW00773FB0_1.dep_004D2B84(P0: Integer);
begin end;
procedure TV00773FB0.sub_00773FB0;
begin dep_00771CEC; F184.dep_004D2B84(F188); end;
end.
