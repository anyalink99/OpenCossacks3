unit GB0076A074;
interface
type
TV0076A074 = class;
TW0076A074_1 = class;
TV0076A074 = class(TObject) Pad0: array[0..3] of Byte; F8: Integer; FC: Integer; procedure sub_0076A074(A: TW0076A074_1); end;
TW0076A074_1 = class(TObject)  procedure dep_008970B0(const P0: AnsiString; P1: Integer); end;
implementation
procedure TW0076A074_1.dep_008970B0(const P0: AnsiString; P1: Integer);
begin end;
procedure TV0076A074.sub_0076A074(A: TW0076A074_1);
begin A.dep_008970B0('min', F8); A.dep_008970B0('max', FC); end;
end.
