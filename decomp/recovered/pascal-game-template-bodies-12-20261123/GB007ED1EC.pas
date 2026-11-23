unit GB007ED1EC;
interface
type
TD007ED0D4 = class(TObject) constructor dep_007ED0D4(A: TObject); end;
TD007ED0D4C = class of TD007ED0D4;
TD007ED124 = class(TObject) constructor dep_007ED124(A: TObject); end;
TD007ED124C = class of TD007ED124;
TP007ED1EC = class(TObject) constructor Create; end;
TV007ED1EC = class(TP007ED1EC) Pad0: array[0..31] of Byte; F24: TD007ED0D4; Pad1: array[0..15] of Byte; F38: TD007ED124; Pad2: array[0..7] of Byte; F44: Integer;  constructor Create; end;
var dep_007EB8BC: TD007ED0D4C;
var dep_007EB9C4: TD007ED124C;
implementation
constructor TD007ED0D4.dep_007ED0D4(A: TObject);
begin end;
constructor TD007ED124.dep_007ED124(A: TObject);
begin end;
constructor TP007ED1EC.Create;
begin end;
constructor TV007ED1EC.Create;
begin inherited Create; F24 := dep_007EB8BC.dep_007ED0D4(Self); F38 := dep_007EB9C4.dep_007ED124(Self); F44 := 0; end;
end.
