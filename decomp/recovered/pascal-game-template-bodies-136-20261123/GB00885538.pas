unit GB00885538;
interface
uses GC00885538;
type
TP00885538 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TD00404544 = class(TObject)
  constructor dep_00404544;
end;
TD00404544C = class of TD00404544;
TD00890888 = class(TObject)
  constructor dep_00890888(AOwner: TObject; const V: TVec4; I: Integer);
end;
TD00890888C = class of TD00890888;
TD004E9988 = class(TObject)
  constructor dep_004E9988(AOwner: TObject);
  procedure dep_004E9A58(const V: TVec4);
end;
TD004E9988C = class of TD004E9988;
TV00885538 = class(TP00885538)
  Pad0: array[0..43] of Byte;
  F30: TD00404544;
  Pad1: Integer;
  F38: TD00890888;
  F3C: TD00890888;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Single;
  F50: Single;
  F54: Single;
  F58: Single;
  F5C: Single;
  F60: Integer;
  Pad2: Integer;
  F68: TD004E9988;
  F6C: TD004E9988;
  F70: Integer;
  F74: Single;
  F78, F79, F7A, F7B: Boolean;
  F7C: Integer;
  F80: AnsiString;
  procedure dep_0089072C;
  procedure dep_00885940;
  constructor Create(AOwner: TObject);
end;
var dep_00422354: TD00404544C; dep_00890314: TD00890888C; dep_004E6CA4: TD004E9988C;
function dep_004A21E8(A, B, C, D: Single): TVec4;
implementation
constructor TP00885538.Create(AOwner: TObject); begin end;
constructor TD00404544.dep_00404544; begin end;
constructor TD00890888.dep_00890888(AOwner: TObject; const V: TVec4; I: Integer); begin end;
constructor TD004E9988.dep_004E9988(AOwner: TObject); begin end;
procedure TD004E9988.dep_004E9A58(const V: TVec4); begin end;
procedure TV00885538.dep_0089072C; begin end;
procedure TV00885538.dep_00885940; begin end;
function dep_004A21E8(A, B, C, D: Single): TVec4; begin end;
constructor TV00885538.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F30 := dep_00422354.dep_00404544;
  dep_0089072C;
  F38 := dep_00890314.dep_00890888(Self, dep_004A21E8(0, 0.5, 0, 0), 2);
  F3C := dep_00890314.dep_00890888(Self, dep_008F4AB4, 2);
  F44 := 256;
  F4C := 1;
  F68 := dep_004E6CA4.dep_004E9988(Self);
  F68.dep_004E9A58(dep_008F597C);
  F6C := dep_004E6CA4.dep_004E9988(Self);
  F6C.dep_004E9A58(dep_008F593C);
  F50 := 1;
  F54 := 0.86;
  F58 := 0;
  F48 := 3;
  F70 := 0;
  F74 := 1;
  F5C := 0.1;
  F78 := False;
  F79 := False;
  F7A := True;
  F7B := True;
  F60 := 0;
  dep_00885940;
  F7C := 0;
  F40 := 0;
  F80 := '';
end;
end.
