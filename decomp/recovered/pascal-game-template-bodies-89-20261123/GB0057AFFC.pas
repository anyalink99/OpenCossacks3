unit GB0057AFFC;
//SYM TX.sub_0057AFFC
interface
type
TC = class(TObject) Pad0: array[0..$1C-5] of Byte; F1C: Boolean; end;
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
  procedure v17; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v21; virtual; abstract;
  procedure v22; virtual; abstract;
  procedure v23; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v25; virtual; abstract;
  procedure v26; virtual; abstract;
  procedure v27; virtual; abstract;
  procedure v28; virtual; abstract;
  procedure v29; virtual; abstract;
  procedure v30; virtual; abstract;
  procedure v7C; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TC;
  Pad1: array[0..$5C-$34-1] of Byte;
  F5C: TV;
  procedure sub_0057AFFC;
end;
implementation
procedure TX.sub_0057AFFC;
begin
  if (F5C <> nil) and not F30.F1C then F5C.v7C;
end;
end.
