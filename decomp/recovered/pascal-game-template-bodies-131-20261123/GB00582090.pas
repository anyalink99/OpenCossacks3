unit GB00582090;
interface
type
TX = class(TObject)
  Pad: array[4..$C3] of Byte;
  FC4: Integer;
  FC8: Integer;
  FCC, FD0: array of Single;
  FD4, FD8: array of Single;
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V4C; virtual; abstract;
  procedure V50; virtual; abstract;
  procedure V54; virtual; abstract;
  procedure V58; virtual; abstract;
  procedure V5C; virtual; abstract;
  procedure V60; virtual; abstract;
  procedure V64; virtual; abstract;
  procedure V68; virtual; abstract;
  procedure V6C; virtual; abstract;
  procedure V70; virtual; abstract;
  procedure V74; virtual; abstract;
  procedure V78; virtual; abstract;
  procedure V7C; virtual; abstract;
  procedure V80; virtual; abstract;
  procedure V84; virtual; abstract;
  procedure V88; virtual; abstract;
  procedure V8C; virtual; abstract;
  procedure V90; virtual; abstract;
  procedure V94; virtual; abstract;
  procedure V98; virtual; abstract;
  procedure V9C; virtual; abstract;
  procedure VA0; virtual; abstract;
  procedure SetResolution(Value: Integer);
end;
procedure dep_004A665C(const A, B: array of Single; Lo, Hi: Single);
implementation
procedure dep_004A665C(const A, B: array of Single; Lo, Hi: Single); begin end;
procedure TX.SetResolution(Value: Integer);
begin
  if FC4 = Value then Exit;
  FC4 := Value;
  VA0;
  SetLength(FCC, FC4 * 20);
  SetLength(FD0, FC4 * 20);
  dep_004A665C(FCC, FD0, 0, 360);
  SetLength(FD4, FC4);
  SetLength(FD8, FC4);
  dep_004A665C(FD4, FD8, 0, 360);
end;
end.
