unit GB005F5D90;
interface
type
TY = class(TObject)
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
  function v23(P: Pointer): Integer; virtual; abstract;
end;
TX = class(TObject)
  Pad4: array[0..$270-5] of Byte;
  F270: TY;
  Pad274: array[0..$2B4-$274-1] of Byte;
  F2B4: Boolean;
  function M(P: Pointer): Integer;
end;
function dep_0053E624(Y: TY; P: Pointer): Integer;
implementation
function dep_0053E624(Y: TY; P: Pointer): Integer; begin Result := 0; end;
function TX.M(P: Pointer): Integer;
begin
  if F2B4 then Result := dep_0053E624(F270, P) else Result := F270.v23(P);
end;
end.
