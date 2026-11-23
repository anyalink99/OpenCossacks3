unit GB004C10FC;
interface
type
TV004C10FC = class(TObject) Pad0: array[0..11] of Byte; FV: Integer; Pad1: array[0..3] of Byte; FB: Boolean; procedure sub_004C10FC(V: Integer); end;
implementation
procedure TV004C10FC.sub_004C10FC(V: Integer);
begin if V <> FV then begin FV := V; FB := False; end; end;
end.
