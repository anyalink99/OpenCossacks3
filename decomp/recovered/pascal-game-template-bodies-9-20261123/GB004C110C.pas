unit GB004C110C;
interface
type
TV004C110C = class(TObject) Pad0: array[0..15] of Byte; FV: Integer; FB: Boolean; procedure sub_004C110C(V: Integer); end;
implementation
procedure TV004C110C.sub_004C110C(V: Integer);
begin if V <> FV then begin FV := V; FB := False; end; end;
end.
