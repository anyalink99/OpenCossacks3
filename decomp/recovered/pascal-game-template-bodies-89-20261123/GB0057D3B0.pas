unit GB0057D3B0;
interface
type
TV = class(TObject)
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
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure V15(P: Pointer); virtual; abstract;
end;
TW = class(TObject)
  procedure dep_004D24D8(P: Pointer);
end;
TB = class(TObject)
  Pad0: array[0..$208-5] of Byte;
  F208: TW;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TV;
  F34: TB;
  F38: TV;
  F3C: Byte;
  procedure sub_0057D3B0(P: Pointer);
end;
implementation
procedure TW.dep_004D24D8(P: Pointer); begin end;
procedure TX.sub_0057D3B0(P: Pointer);
begin
  if F3C = 1 then F34.F208.dep_004D24D8(P)
  else if F3C = 2 then F30.V15(P)
  else if F3C = 3 then F38.V15(P);
end;
end.
