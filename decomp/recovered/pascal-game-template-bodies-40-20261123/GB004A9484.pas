unit GB004A9484;
interface
type
TV004A9484 = class;
TW004A9484_1 = class;
TP004A9484 = class(TObject) destructor Destroy; override; end;
TV004A9484 = class(TP004A9484)
  Pad0: array[0..15] of Byte;
  F14: TW004A9484_1;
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
  procedure V16(P0: Integer); virtual;
  procedure dep_004A95B4(P0: Integer);
  destructor Destroy; override;
end;
TW004A9484_1 = class(TObject)
  procedure dep_00402EAC;
end;
implementation
procedure TV004A9484.V0;
begin end;
procedure TV004A9484.V1;
begin end;
procedure TV004A9484.V2;
begin end;
procedure TV004A9484.V3;
begin end;
procedure TV004A9484.V4;
begin end;
procedure TV004A9484.V5;
begin end;
procedure TV004A9484.V6;
begin end;
procedure TV004A9484.V7;
begin end;
procedure TV004A9484.V8;
begin end;
procedure TV004A9484.V9;
begin end;
procedure TV004A9484.V10;
begin end;
procedure TV004A9484.V11;
begin end;
procedure TV004A9484.V12;
begin end;
procedure TV004A9484.V13;
begin end;
procedure TV004A9484.V14;
begin end;
procedure TV004A9484.V15;
begin end;
procedure TV004A9484.V16(P0: Integer);
begin end;
procedure TV004A9484.dep_004A95B4(P0: Integer);
begin end;
procedure TW004A9484_1.dep_00402EAC;
begin end;
destructor TP004A9484.Destroy;
begin end;
destructor TV004A9484.Destroy;
begin
  if Self <> nil then begin
dep_004A95B4(0);
V16(0);
end;
  if F14 <> nil then begin
F14.dep_00402EAC;
end;
  inherited Destroy;
end;
end.
