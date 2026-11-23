unit GB0080311C;
interface
type
TV0080311C = class;
TV0080311C = class(TObject) Pad0: array[0..187] of Byte; FV: Integer; procedure sub_0080311C(Value: Integer); end;
implementation
procedure TV0080311C.sub_0080311C(Value: Integer);
begin if Value < 2000 then FV := Value else FV := 2000; end;
end.
