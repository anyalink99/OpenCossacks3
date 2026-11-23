unit GB004C10EC;
interface
type
TV004C10EC = class(TObject) Pad0: array[0..7] of Byte; FV: Integer; Pad1: array[0..7] of Byte; FB: Boolean; procedure sub_004C10EC(V: Integer); end;
implementation
procedure TV004C10EC.sub_004C10EC(V: Integer);
begin if V <> FV then begin FV := V; FB := False; end; end;
end.
