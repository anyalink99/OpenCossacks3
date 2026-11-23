unit GB0052F40C;
interface
type
TV0052F40C = class;
TW0052F40C_1 = class;
TV0052F40C = class(TObject) F4: TW0052F40C_1; Pad0: array[0..7] of Byte; F10: Integer; procedure sub_0052F40C; end;
TW0052F40C_1 = class(TObject)  procedure dep_00520F58(P0: Integer); end;
implementation
procedure TW0052F40C_1.dep_00520F58(P0: Integer);
begin end;
procedure TV0052F40C.sub_0052F40C;
begin F4.dep_00520F58(F10); end;
end.
