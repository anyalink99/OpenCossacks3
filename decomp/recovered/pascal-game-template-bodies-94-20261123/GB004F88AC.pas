unit GB004F88AC;
interface
type
TM = array[0..3] of Single;
TC004F5CD0 = class(TObject)
  Pad: array[0..$50-5] of Byte;
  F50: TM;
end;
TR = class(TObject)
  procedure dep_0088FCEC(V: Single);
end;
TP = class(TObject)
  Pad: array[0..$64-5] of Byte;
  F64: TR;
end;
TI = class(TObject)
  procedure v0; virtual;
  procedure v4; virtual;
  procedure v8; virtual;
  procedure vC; virtual;
  procedure v10; virtual;
  procedure v14; virtual;
  procedure v18; virtual;
  procedure v1C; virtual;
  procedure v20; virtual;
  procedure v24; virtual;
  procedure v28; virtual;
  procedure v2C; virtual;
  procedure v30; virtual;
  procedure v34; virtual;
  procedure v38; virtual;
  procedure v3C; virtual;
  procedure v40; virtual;
  procedure v44; virtual;
  procedure v48; virtual;
  procedure v4C; virtual;
  procedure v50; virtual;
  procedure v54; virtual;
  procedure v58(P: TP); virtual;
end;
TX = class(TObject)
  F4, F8, FC: Integer;
  Pad: array[0..$50-$10-1] of Byte;
  F50: TM;
  F60: TObject;
  F64: Integer;
  F68: Integer;
  F6C: TObject;
  function dep_004F8944(I: Integer): TI;
  procedure sub_004F88AC(P: TP);
end;
procedure dep_004F8814(P: TObject);
procedure dep_004AFC6C(N: Integer); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
procedure TR.dep_0088FCEC(V: Single); begin end;
procedure TI.v0; begin end;
procedure TI.v4; begin end;
procedure TI.v8; begin end;
procedure TI.vC; begin end;
procedure TI.v10; begin end;
procedure TI.v14; begin end;
procedure TI.v18; begin end;
procedure TI.v1C; begin end;
procedure TI.v20; begin end;
procedure TI.v24; begin end;
procedure TI.v28; begin end;
procedure TI.v2C; begin end;
procedure TI.v30; begin end;
procedure TI.v34; begin end;
procedure TI.v38; begin end;
procedure TI.v3C; begin end;
procedure TI.v40; begin end;
procedure TI.v44; begin end;
procedure TI.v48; begin end;
procedure TI.v4C; begin end;
procedure TI.v50; begin end;
procedure TI.v54; begin end;
procedure TI.v58(P: TP); begin end;
function TX.dep_004F8944(I: Integer): TI; begin Result := nil; end;
procedure dep_004F8814(P: TObject); begin end;
procedure dep_004AFC6C(N: Integer); stdcall; begin end;
procedure dep_004AFE9C(P: Pointer); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TX.sub_004F88AC(P: TP);
var I: Integer;
begin
  P.F64.dep_0088FCEC(5);
  dep_004AFC6C(0);
  dep_004F8814(F6C);
  dep_004AFE9C(@F50);
  dep_004AFCD4;
  P.F64.dep_0088FCEC(1);
  if F60 is TC004F5CD0 then begin
    dep_004AFC6C(1);
    dep_004AFE9C(@TC004F5CD0(F60).F50);
    dep_004AFE9C(@F50);
    dep_004AFCD4;
  end;
  for I := 0 to FC - 1 do
    dep_004F8944(I).v58(P);
end;
end.
