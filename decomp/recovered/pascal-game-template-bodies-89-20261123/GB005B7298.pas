//@TS.sub_005B7298
unit GB005B7298;
interface
type
TR = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C: Integer;
end;
TB = class(TObject)
  Pad: array[0..$78-5] of Byte;
  F78: Integer;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v14; virtual;
  procedure v15; virtual;
  procedure v16; virtual;
  function v44: TR; virtual;
end;
TA = class(TObject)
  procedure dep_005B2D74(X: Integer);
end;
TS = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TA;
  F10: TObject;
  procedure sub_005B7298(X: Integer);
end;
implementation
procedure TB.v0; begin end;
procedure TB.v1; begin end;
procedure TB.v2; begin end;
procedure TB.v3; begin end;
procedure TB.v4; begin end;
procedure TB.v5; begin end;
procedure TB.v6; begin end;
procedure TB.v7; begin end;
procedure TB.v8; begin end;
procedure TB.v9; begin end;
procedure TB.v10; begin end;
procedure TB.v11; begin end;
procedure TB.v12; begin end;
procedure TB.v13; begin end;
procedure TB.v14; begin end;
procedure TB.v15; begin end;
procedure TB.v16; begin end;
function TB.v44: TR; begin Result := nil; end;
procedure TA.dep_005B2D74(X: Integer); begin end;
procedure TS.sub_005B7298(X: Integer);
begin
  FC.dep_005B2D74(X);
  TB(F10).F78 := X;
  TB(F10).v44.F1C := X;
end;
end.
