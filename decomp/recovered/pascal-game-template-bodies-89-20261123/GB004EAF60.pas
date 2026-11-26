unit GB004EAF60;
interface
type
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: AnsiString;
  Pad1: array[0..$35-$2C-1] of Byte;
  F35: Boolean;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure SetDDSFileName(const Value: AnsiString);
end;
TXA = class(TX)
end;
implementation
type
TXF = class(TX)
  Pad0: array[0..$28-5] of Byte;
  F28: AnsiString;
  Pad1: array[0..$35-$2C-1] of Byte;
  F35: Boolean;
end;
procedure TX.SetDDSFileName(const Value: AnsiString);
begin
  if Value <> F28 then begin
    F28 := Value;
    F35 := False;
    V13;
  end;
end;
end.
