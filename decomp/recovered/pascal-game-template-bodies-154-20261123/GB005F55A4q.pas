unit GB005F55A4q;
interface
type
TY = class;
TX = class(TObject)
  Pad: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad2: array[0..$C6-$65-1] of Byte;
  FC6: Boolean;
  Pad3: array[0..$2A8-$C7-1] of Byte;
  F2A8: TY;
  procedure V0; virtual;
  procedure V4; virtual;
  procedure V8; virtual;
  procedure VC; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
  procedure V50; virtual;
  procedure V54; virtual;
  procedure V58; virtual;
  procedure V5C; virtual;
  procedure V60; virtual;
  procedure V64; virtual;
  procedure V68; virtual;
  procedure V6C; virtual;
  procedure V70; virtual;
  procedure V74; virtual;
  procedure V78; virtual;
  procedure V7C; virtual;
  procedure V80; virtual;
  procedure V84; virtual;
  procedure V88; virtual;
  procedure V8C; virtual;
  procedure V90; virtual;
  procedure V94; virtual;
  procedure V98(A: Integer; C: Boolean; B: Boolean); virtual;
  procedure dep_00869330(A: Integer; C: Boolean; D: Integer);
end;
TY = class(TX)
  procedure V98(A: Integer; C: Boolean; B: Boolean); override;
end;
implementation
procedure TX.V0; begin end;
procedure TX.V4; begin end;
procedure TX.V8; begin end;
procedure TX.VC; begin end;
procedure TX.V10; begin end;
procedure TX.V14; begin end;
procedure TX.V18; begin end;
procedure TX.V1C; begin end;
procedure TX.V20; begin end;
procedure TX.V24; begin end;
procedure TX.V28; begin end;
procedure TX.V2C; begin end;
procedure TX.V30; begin end;
procedure TX.V34; begin end;
procedure TX.V38; begin end;
procedure TX.V3C; begin end;
procedure TX.V40; begin end;
procedure TX.V44; begin end;
procedure TX.V48; begin end;
procedure TX.V4C; begin end;
procedure TX.V50; begin end;
procedure TX.V54; begin end;
procedure TX.V58; begin end;
procedure TX.V5C; begin end;
procedure TX.V60; begin end;
procedure TX.V64; begin end;
procedure TX.V68; begin end;
procedure TX.V6C; begin end;
procedure TX.V70; begin end;
procedure TX.V74; begin end;
procedure TX.V78; begin end;
procedure TX.V7C; begin end;
procedure TX.V80; begin end;
procedure TX.V84; begin end;
procedure TX.V88; begin end;
procedure TX.V8C; begin end;
procedure TX.V90; begin end;
procedure TX.V94; begin end;

procedure TX.dep_00869330(A: Integer; C: Boolean; D: Integer); begin end;
procedure TY.V98(A: Integer; C: Boolean; B: Boolean); begin end;
procedure TX.V98(A: Integer; C: Boolean; B: Boolean);
begin
  dep_00869330(A * 1, False, 1);
  dep_00869330(1 * A, True, 0);
  if not FC6 then
    with F2A8 do
      if F64 then begin
        FC6 := False;
        V98(A * 1, True, B);
        Self.F2A8.FC6 := True;
      end;
end;
end.
