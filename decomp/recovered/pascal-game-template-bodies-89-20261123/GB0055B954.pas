unit GB0055B954;
interface
type
TRec = record A, B: Integer; end;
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
  procedure v31; virtual; abstract;
  procedure v32; virtual; abstract;
  procedure v33; virtual; abstract;
  procedure v34; virtual; abstract;
  procedure v35; virtual; abstract;
  procedure v36; virtual; abstract;
  procedure v37; virtual; abstract;
  procedure v38; virtual; abstract;
  procedure V39(const R: TRec); virtual; abstract;
end;
TVA = array[0..1000] of TV;
PVA = ^TVA;
TL = class(TObject)
  F4: Integer;
  F8: PVA;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  procedure sub_0055B954(const R: TRec);
end;
implementation
procedure TX.sub_0055B954(const R: TRec);
var I: Integer;
begin
  for I := 0 to FC.FC - 1 do FC.F8^[I].V39(R);
end;
end.
