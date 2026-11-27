unit GB008CAFA0;
interface
type
TC0051EE74 = class(TObject)
end;
TC0051ED30 = class(TObject)
end;
TLB = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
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
  procedure V98; virtual;
  procedure V9C; virtual;
  procedure VA0; virtual;
  procedure VA4; virtual;
  procedure VA8; virtual;
  procedure VAC; virtual;
  procedure VB0; virtual;
  procedure VB4; virtual;
  procedure VB8; virtual;
  procedure VBC; virtual;
  procedure VC0; virtual;
  procedure VC4; virtual;
  procedure VC8; virtual;
  function VCC: Integer; virtual;
end;
TSL = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  function V0C(I: Integer): AnsiString; virtual;
end;
TReg = class(TObject)
  function dep_0051B770(const Name: AnsiString; var O: TObject; var V: Variant): Boolean;
  function dep_0051B920(const Name: AnsiString; const V: Variant): Boolean;
end;
TFormDWSDebugger = class(TObject)
  Pad0: array[0..$33C-5] of Byte;
  F33C: TLB;
  Pad1: array[0..$3B0-$340-1] of Byte;
  F3B0: TReg;
  F3B4: TSL;
  function dep_008CB514: Boolean;
  procedure dep_008CAA5C;
  procedure ActionEditWatchExecute(Sender: TObject);
end;
function dep_00440BB4(const ACaption, APrompt: AnsiString; var Value: AnsiString): Boolean;
procedure dep_00440B90(const Msg: AnsiString);
implementation
procedure TLB.V00; begin end;
procedure TLB.V04; begin end;
procedure TLB.V08; begin end;
procedure TLB.V0C; begin end;
procedure TLB.V10; begin end;
procedure TLB.V14; begin end;
procedure TLB.V18; begin end;
procedure TLB.V1C; begin end;
procedure TLB.V20; begin end;
procedure TLB.V24; begin end;
procedure TLB.V28; begin end;
procedure TLB.V2C; begin end;
procedure TLB.V30; begin end;
procedure TLB.V34; begin end;
procedure TLB.V38; begin end;
procedure TLB.V3C; begin end;
procedure TLB.V40; begin end;
procedure TLB.V44; begin end;
procedure TLB.V48; begin end;
procedure TLB.V4C; begin end;
procedure TLB.V50; begin end;
procedure TLB.V54; begin end;
procedure TLB.V58; begin end;
procedure TLB.V5C; begin end;
procedure TLB.V60; begin end;
procedure TLB.V64; begin end;
procedure TLB.V68; begin end;
procedure TLB.V6C; begin end;
procedure TLB.V70; begin end;
procedure TLB.V74; begin end;
procedure TLB.V78; begin end;
procedure TLB.V7C; begin end;
procedure TLB.V80; begin end;
procedure TLB.V84; begin end;
procedure TLB.V88; begin end;
procedure TLB.V8C; begin end;
procedure TLB.V90; begin end;
procedure TLB.V94; begin end;
procedure TLB.V98; begin end;
procedure TLB.V9C; begin end;
procedure TLB.VA0; begin end;
procedure TLB.VA4; begin end;
procedure TLB.VA8; begin end;
procedure TLB.VAC; begin end;
procedure TLB.VB0; begin end;
procedure TLB.VB4; begin end;
procedure TLB.VB8; begin end;
procedure TLB.VBC; begin end;
procedure TLB.VC0; begin end;
procedure TLB.VC4; begin end;
procedure TLB.VC8; begin end;
function TLB.VCC: Integer; begin Result := 0; end;
procedure TSL.V00; begin end;
procedure TSL.V04; begin end;
procedure TSL.V08; begin end;
function TSL.V0C(I: Integer): AnsiString; begin Result := ''; end;
function TReg.dep_0051B770(const Name: AnsiString; var O: TObject; var V: Variant): Boolean; begin Result := False; end;
function TReg.dep_0051B920(const Name: AnsiString; const V: Variant): Boolean; begin Result := False; end;
function TFormDWSDebugger.dep_008CB514: Boolean; begin Result := False; end;
procedure TFormDWSDebugger.dep_008CAA5C; begin end;
function dep_00440BB4(const ACaption, APrompt: AnsiString; var Value: AnsiString): Boolean; begin Result := False; end;
procedure dep_00440B90(const Msg: AnsiString); begin end;
procedure TFormDWSDebugger.ActionEditWatchExecute(Sender: TObject);
var S: AnsiString; O: TObject; V: Variant;
begin
  if dep_008CB514 then Exit;
  if F33C.VCC < 0 then Exit;
  if F3B0.dep_0051B770(F3B4.V0C(F33C.VCC), O, V) then
    if (O is TC0051EE74) or (O is TC0051ED30) then
    begin
      S := V;
      if dep_00440BB4('Edit ''' + F3B4.V0C(F33C.VCC) + '''', 'Enter new value', S) then
        if not F3B0.dep_0051B920(F3B4.V0C(F33C.VCC), S) then
          dep_00440B90('Can''t set value');
    end;
  dep_008CAA5C;
end;
end.
