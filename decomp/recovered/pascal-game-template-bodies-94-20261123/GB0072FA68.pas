unit GB0072FA68;
interface
type
TE = record A: Integer; S: AnsiString; end;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: array[0..3] of TE;
  constructor Create(AOwner: TObject);
end;
implementation
constructor TP.Create(AOwner: TObject); begin end;
constructor TX.Create(AOwner: TObject);
var B: 0..127;
begin
  inherited Create(AOwner);
  FC := 0;
  for B := 0 to 3 do begin
    F10[B].A := -1;
    F10[B].S := '';
  end;
end;
end.
