unit GB008779C0;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TNE = procedure(Sender: TObject) of object;
TD004E9988 = class(TObject)
  Pad0: array[0..$10-4-1] of Byte;
  F10: TNE;
  constructor dep_004E9988(AOwner: TObject);
  procedure dep_004E9A58(const P);
end;
TD004E9988C = class of TD004E9988;
TD00877950 = class(TObject)
  constructor dep_00877950(AOwner: TObject);
end;
TD00877950C = class of TD00877950;
TP008779C0 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV008779C0 = class(TP008779C0)
  Pad0: array[0..$E0-4-1] of Byte;
  FE0: TD00877950;
  FE4: Boolean;
  Pad1: array[0..2] of Byte;
  FE8: TD004E9988;
  FEC: Single;
  FF0: TVec4;
  procedure dep_00877AE0(Sender: TObject);
  constructor Create(AOwner: TObject);
end;
var dep_008744F8: TD00877950C;
  dep_004E6CA4: TD004E9988C;
  dep_008FBAAC: ^TVec4;
implementation
constructor TD004E9988.dep_004E9988(AOwner: TObject); begin end;
procedure TD004E9988.dep_004E9A58(const P); begin end;
constructor TD00877950.dep_00877950(AOwner: TObject); begin end;
constructor TP008779C0.Create(AOwner: TObject); begin end;
procedure TV008779C0.dep_00877AE0(Sender: TObject); begin end;
constructor TV008779C0.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FE0 := dep_008744F8.dep_00877950(Self);
  FE8 := dep_004E6CA4.dep_004E9988(Self);
  FE8.dep_004E9A58(dep_008FBAAC^);
  FE8.F10 := dep_00877AE0;
  FF0 := dep_008FBAAC^;
  FE4 := True;
  FEC := 1;
end;
end.
