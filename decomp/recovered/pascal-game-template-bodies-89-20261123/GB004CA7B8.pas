unit GB004CA7B8;
//SYM TX.sub_004CA7B8
interface
type
TA = record D: array[0..5] of Single; end;
TX = class(TObject)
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
  function v5C: TA; virtual; abstract;
  procedure sub_004CA7B8(P: Pointer);
end;
procedure dep_004C5390(var A: TA; P: Pointer);
implementation
procedure dep_004C5390(var A: TA; P: Pointer); begin end;
procedure TX.sub_004CA7B8(P: Pointer);
var R: TA;
begin
  R := v5C;
  dep_004C5390(R, P);
end;
end.
