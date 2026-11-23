unit GB007AB6F0;
interface
type
TV007AB6F0 = class;
TV007AB6F0 = class(TObject) Pad0: array[0..487] of Byte; FB: Boolean; Pad1: array[0..305] of Byte; FA: Boolean; procedure sub_007AB6F0; end;
implementation
procedure TV007AB6F0.sub_007AB6F0;
begin if FA then FB := False; end;
end.
