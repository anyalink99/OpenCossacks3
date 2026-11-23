unit GB0058DE3C;
interface
type
TV0058DE3C = class;
TW0058DE3C = class;
TV0058DE3C = class(TObject) Pad0: array[0..183] of Byte; FV: Integer; Pad1: array[0..3] of Byte; FX: TW0058DE3C; procedure sub_0058DE3C(V: Integer); end;
TW0058DE3C = class(TObject)  procedure dep_0058B6A8; end;
implementation
procedure TW0058DE3C.dep_0058B6A8;
begin end;
procedure TV0058DE3C.sub_0058DE3C(V: Integer);
begin FV := V; FX.dep_0058B6A8; end;
end.
