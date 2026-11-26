unit GB00568CD4;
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
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  function V44: AnsiString; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TV;
  procedure sub_00568CD4(var S: AnsiString);
end;
implementation
procedure TX.sub_00568CD4(var S: AnsiString);
begin
  S := 'TXLODProxyActor-' + F58.V44;
end;
end.
