unit GB0053EE7C;
interface
type
TW0053EE7C_0 = class;
TV0053EE7C = class;
TW0053EE7C_2 = class;
TW0053EE7C_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Double;
end;
TP0053EE7C = class(TObject) destructor Destroy; override; end;
TV0053EE7C = class(TP0053EE7C)
  Pad0: array[0..163] of Byte;
  FA8: TW0053EE7C_2;
  Pad1: array[0..27] of Byte;
  FC8: TW0053EE7C_0;
  Pad2: array[0..31] of Byte;
  FEC: Integer;
  destructor Destroy; override;
end;
TW0053EE7C_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Double;
end;
function dep_0053EC18: Integer;
procedure dep_005410D0(P0: Integer; P1: Integer; P2: TObject);
implementation
function dep_0053EC18: Integer;
begin Result := 0; end;
procedure dep_005410D0(P0: Integer; P1: Integer; P2: TObject);
begin end;
destructor TP0053EE7C.Destroy;
begin end;
destructor TV0053EE7C.Destroy;
begin
  FC8.F8 := 0;
  FC8.Free;
  FA8.F8 := 0;
  FA8.Free;
  dep_005410D0(dep_0053EC18, FEC, Self);
  inherited Destroy;
end;
end.
