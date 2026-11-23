unit GB00704778;
interface
type
TV00704778 = class;
TW00704778_1 = class;
TW00704778_2 = class;
TV00704778 = class(TObject) Pad0: array[0..43] of Byte; F30: Byte; Pad1: array[0..6] of Byte; F38: Integer; Pad2: array[0..579] of Byte; F280: TW00704778_1; procedure sub_00704778; end;
TW00704778_1 = class(TObject) Pad0: array[0..31] of Byte; F24: TW00704778_2; function dep_004A967C: Integer; end;
TW00704778_2 = class(TObject)  procedure dep_004039EC(P0: Integer; P1: Integer); end;
procedure dep_004039EC(var P0; P1: Integer; P2: Integer);
implementation
function TW00704778_1.dep_004A967C: Integer;
begin Result := 0; end;
procedure TW00704778_2.dep_004039EC(P0: Integer; P1: Integer);
begin end;
procedure dep_004039EC(var P0; P1: Integer; P2: Integer);
begin end;
procedure TV00704778.sub_00704778;
begin dep_004039EC(F38, 580, 0); F280.F24.dep_004039EC(F280.dep_004A967C, 0); F30 := 1; end;
end.
