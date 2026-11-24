unit GB008C5744;
interface
type
TW008C5744_0 = class;
TV008C5744 = class;
TW008C5744_2 = class;
TW008C5744_3 = class;
TW008C5744_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
end;
TP008C5744 = class(TObject) destructor Destroy; override; end;
TV008C5744 = class(TP008C5744)
  Pad0: array[0..1311] of Byte;
  F524: TW008C5744_2;
  Pad1: array[0..3] of Byte;
  F52C: TW008C5744_3;
  F530: TW008C5744_0;
  destructor Destroy; override;
end;
TW008C5744_2 = class(TObject)

end;
TW008C5744_3 = class(TObject)

end;
procedure dep_0089FA50;
implementation
procedure TW008C5744_0.V0;
begin end;
procedure TW008C5744_0.V1;
begin end;
procedure TW008C5744_0.V2;
begin end;
procedure TW008C5744_0.V3;
begin end;
procedure TW008C5744_0.V4;
begin end;
procedure TW008C5744_0.V5;
begin end;
procedure TW008C5744_0.V6;
begin end;
procedure TW008C5744_0.V7;
begin end;
procedure TW008C5744_0.V8;
begin end;
procedure TW008C5744_0.V9;
begin end;
procedure TW008C5744_0.V10;
begin end;
procedure TW008C5744_0.V11;
begin end;
procedure TW008C5744_0.V12;
begin end;
procedure TW008C5744_0.V13;
begin end;
procedure TW008C5744_0.V14;
begin end;
procedure TW008C5744_0.V15;
begin end;
procedure TW008C5744_0.V16;
begin end;
procedure TW008C5744_0.V17;
begin end;
procedure TW008C5744_0.V18;
begin end;
procedure TW008C5744_0.V19;
begin end;
procedure dep_0089FA50;
begin end;
destructor TP008C5744.Destroy;
begin end;
destructor TV008C5744.Destroy;
begin
  F530.V19;
  F524.Free;
  F52C.Free;
  dep_0089FA50;
  inherited Destroy;
end;
end.
