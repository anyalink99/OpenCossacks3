unit GB00768460;
interface
type
TV00768460 = class;
TW00768460 = class;
TV00768460 = class(TObject) Pad0: array[0..91] of Byte; FS: AnsiString; Pad1: array[0..8] of Byte; FB: Boolean; procedure sub_00768460(P: TW00768460); end;
TW00768460 = class(TObject) Pad0: array[0..167] of Byte; FA: TW00768460; procedure dep_007CA310(const S: AnsiString); procedure dep_007B1FB0(const S: AnsiString); end;
implementation
procedure TW00768460.dep_007CA310(const S: AnsiString);
begin end;
procedure TW00768460.dep_007B1FB0(const S: AnsiString);
begin end;
procedure TV00768460.sub_00768460(P: TW00768460);
begin if FS <> '' then if not FB then P.dep_007CA310(FS) else P.FA.dep_007B1FB0(FS); end;
end.
