//8C6E5C 150 frmAIXEditor.TAIXEditor.PrevStateMenuItemClick TX.PrevStateMenuItemClick
unit GB008C6E5C;
interface
type
T3CC = class(TObject)
  procedure v00; virtual;   procedure v04; virtual;   procedure v08; virtual;   procedure v0C; virtual;
  procedure v10; virtual;   procedure v14; virtual;   procedure v18; virtual;   procedure v1C; virtual;
  procedure v20; virtual;   procedure v24; virtual;   procedure v28; virtual;   procedure v2C; virtual;
  procedure v30; virtual;   procedure v34; virtual;   procedure v38; virtual;   procedure v3C; virtual;
  procedure v40; virtual;   procedure v44; virtual;   procedure v48; virtual;   procedure v4C; virtual;
  procedure v50; virtual;   procedure v54; virtual;   procedure v58; virtual;   procedure v5C; virtual;
  procedure v60; virtual;   procedure v64; virtual;   procedure v68; virtual;   procedure v6C; virtual;
  procedure v70; virtual;   procedure v74; virtual;   procedure v78; virtual;   procedure v7C; virtual;
  procedure v80; virtual;   procedure v84; virtual;   procedure v88; virtual;   procedure v8C; virtual;
  procedure v90; virtual;   procedure v94; virtual;   procedure v98; virtual;   procedure v9C; virtual;
  procedure vA0; virtual;   procedure vA4; virtual;   procedure vA8; virtual;   procedure vAC; virtual;
  procedure vB0; virtual;   procedure vB4; virtual;   procedure vB8; virtual;   procedure vBC; virtual;
  procedure vC0; virtual;   procedure vC4; virtual;   function vC8: Integer; virtual;   function vCC: Integer; virtual;
  procedure vD0(I: Integer); virtual;
  procedure dep_0046CDD0(I: Integer; B: Boolean);
end;
TX = class(TObject)
  Pad0: array[0..$3CC-$4-1] of Byte;
  F3CC: T3CC;
  procedure dep_008C68B4(P: TObject);
  procedure PrevStateMenuItemClick(Sender: TObject);
end;
implementation
procedure T3CC.v00; begin end; procedure T3CC.v04; begin end; procedure T3CC.v08; begin end;
procedure T3CC.v0C; begin end; procedure T3CC.v10; begin end; procedure T3CC.v14; begin end;
procedure T3CC.v18; begin end; procedure T3CC.v1C; begin end; procedure T3CC.v20; begin end;
procedure T3CC.v24; begin end; procedure T3CC.v28; begin end; procedure T3CC.v2C; begin end;
procedure T3CC.v30; begin end; procedure T3CC.v34; begin end; procedure T3CC.v38; begin end;
procedure T3CC.v3C; begin end; procedure T3CC.v40; begin end; procedure T3CC.v44; begin end;
procedure T3CC.v48; begin end; procedure T3CC.v4C; begin end; procedure T3CC.v50; begin end;
procedure T3CC.v54; begin end; procedure T3CC.v58; begin end; procedure T3CC.v5C; begin end;
procedure T3CC.v60; begin end; procedure T3CC.v64; begin end; procedure T3CC.v68; begin end;
procedure T3CC.v6C; begin end; procedure T3CC.v70; begin end; procedure T3CC.v74; begin end;
procedure T3CC.v78; begin end; procedure T3CC.v7C; begin end; procedure T3CC.v80; begin end;
procedure T3CC.v84; begin end; procedure T3CC.v88; begin end; procedure T3CC.v8C; begin end;
procedure T3CC.v90; begin end; procedure T3CC.v94; begin end; procedure T3CC.v98; begin end;
procedure T3CC.v9C; begin end; procedure T3CC.vA0; begin end; procedure T3CC.vA4; begin end;
procedure T3CC.vA8; begin end; procedure T3CC.vAC; begin end; procedure T3CC.vB0; begin end;
procedure T3CC.vB4; begin end; procedure T3CC.vB8; begin end; procedure T3CC.vBC; begin end;
procedure T3CC.vC0; begin end; procedure T3CC.vC4; begin end; function T3CC.vC8: Integer; begin Result := 0; end;
function T3CC.vCC: Integer; begin Result := 0; end; procedure T3CC.vD0(I: Integer); begin  end;
procedure T3CC.dep_0046CDD0(I: Integer; B: Boolean); begin end;
procedure TX.dep_008C68B4(P: TObject); begin end;
procedure TX.PrevStateMenuItemClick(Sender: TObject);
var I: Integer;
begin
  for I := F3CC.vC8 - 1 downto 0 do
    F3CC.dep_0046CDD0(I, False);
  I := F3CC.vCC - 1;
  if I < 0 then
    I := F3CC.vC8 - 1;
  F3CC.vD0(I);
  if (I >= 0) and (I < F3CC.vC8) then
    F3CC.dep_0046CDD0(I, True);
  dep_008C68B4(nil);
end;
end.
