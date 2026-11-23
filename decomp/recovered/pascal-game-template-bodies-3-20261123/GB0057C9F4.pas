unit GB0057C9F4;
interface
type
TV0057C9F4 = class;
TW0057C9F4 = class;
TV0057C9F4 = class(TObject) Pad0: array[0..43] of Byte; FB: TW0057C9F4; FA: TW0057C9F4; Pad1: array[0..128] of Byte; FC: Byte; procedure sub_0057C9F4(V: Byte); end;
TW0057C9F4 = class(TObject) Pad0: array[0..220] of Byte; FY: Byte; Pad1: array[0..297] of Byte; FX: Byte;  end;
implementation
procedure TV0057C9F4.sub_0057C9F4(V: Byte);
begin FA.FX := V; FB.FY := V; FC := V; end;
end.
