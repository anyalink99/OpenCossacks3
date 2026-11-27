unit GB006D0DC4;
{$G+}
interface
uses GC006D0DC4;
type
TW = class(TObject)
  procedure dep_008971C4(const N, V: AnsiString);
  procedure dep_008970B0(const N: AnsiString; V: Integer);
  procedure dep_0089713C(const N: AnsiString; V: Single);
  procedure dep_00896E90(const N: AnsiString; V: Boolean);
  procedure dep_00897600(const N: AnsiString; const V: TVec3; C: Integer);
  function dep_00895430(const N: AnsiString): TW;
end;
PPtrList = ^TPtrList;
TI = class(TObject)
  procedure dep_006CCA7C(N: TW);
end;
TPtrList = array[0..1000] of TI;
TL = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: PPtrList;
  FC: Integer;
end;
TR = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: Boolean;
  Pad1: array[0..$174-$A1-1] of Byte;
  F174: Integer;
  function dep_007C7E58: AnsiString;
  function dep_007C7D48: AnsiString;
  function dep_007CFD08: TR;
end;
TX = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: AnsiString;
  FC: Boolean;
  F10: Single;
  F14: Single;
  F18: TL;
  Pad1: array[0..$20-$1C-1] of Byte;
  F20: Integer;
  F24: TBM;
  F25: TFC;
  Pad2: array[0..$28-$26-1] of Byte;
  F28: Integer;
  F2C, F2D, F2E, F2F, F30, F31: Boolean;
  Pad3: array[0..$34-$32-1] of Byte;
  F34: TVec3;
  F40: TVec3;
  F4C: Single;
  F50: Single;
  F54: AnsiString;
  F58: AnsiString;
  F5C, F5D, F5E, F5F: Boolean;
  F60: AnsiString;
  F64: TR;
  Pad4: array[0..$140-$68-1] of Byte;
  F140: Boolean;
  function dep_006CD348: Boolean;
  function dep_006CD368: Boolean;
  function dep_006CD388: Boolean;
  function dep_006CD3A8: Boolean;
  function dep_006CD3C8: Boolean;
  function dep_006CD3E8: Boolean;
  function dep_006CD408: Boolean;
  function dep_006CD428: Boolean;
  function dep_006CD448: Boolean;
  function dep_006CD468: Boolean;
  function dep_006CD488: Boolean;
  function dep_006CD4A8: Boolean;
  function dep_006CD4C8: Boolean;
  function dep_006CD4E4: Boolean;
  function dep_006CD500: Boolean;
  function dep_006CD520: Boolean;
  function dep_006CD540: Boolean;
  function sub_006D0DC4(P: TW): Boolean;
end;
implementation
procedure TW.dep_008971C4(const N, V: AnsiString); begin end;
procedure TW.dep_008970B0(const N: AnsiString; V: Integer); begin end;
procedure TW.dep_0089713C(const N: AnsiString; V: Single); begin end;
procedure TW.dep_00896E90(const N: AnsiString; V: Boolean); begin end;
procedure TW.dep_00897600(const N: AnsiString; const V: TVec3; C: Integer); begin end;
function TW.dep_00895430(const N: AnsiString): TW; begin Result := nil; end;
function TR.dep_007C7E58: AnsiString; begin end;
function TR.dep_007C7D48: AnsiString; begin end;
function TR.dep_007CFD08: TR; begin Result := nil; end;
procedure TI.dep_006CCA7C(N: TW); begin end;
function TX.dep_006CD348: Boolean; begin Result := False; end;
function TX.dep_006CD368: Boolean; begin Result := False; end;
function TX.dep_006CD388: Boolean; begin Result := False; end;
function TX.dep_006CD3A8: Boolean; begin Result := False; end;
function TX.dep_006CD3C8: Boolean; begin Result := False; end;
function TX.dep_006CD3E8: Boolean; begin Result := False; end;
function TX.dep_006CD408: Boolean; begin Result := False; end;
function TX.dep_006CD428: Boolean; begin Result := False; end;
function TX.dep_006CD448: Boolean; begin Result := False; end;
function TX.dep_006CD468: Boolean; begin Result := False; end;
function TX.dep_006CD488: Boolean; begin Result := False; end;
function TX.dep_006CD4A8: Boolean; begin Result := False; end;
function TX.dep_006CD4C8: Boolean; begin Result := False; end;
function TX.dep_006CD4E4: Boolean; begin Result := False; end;
function TX.dep_006CD500: Boolean; begin Result := False; end;
function TX.dep_006CD520: Boolean; begin Result := False; end;
function TX.dep_006CD540: Boolean; begin Result := False; end;
function TX.sub_006D0DC4(P: TW): Boolean;
var I: Integer; L: TW; N: TW;
begin
  if P <> nil then begin
    P.dep_008971C4('ClassName', ClassName);
    P.dep_008971C4('Name', F8);
    P.dep_0089713C('DeltaTime', F10);
    P.dep_0089713C('DeltaSleep', F14);
    L := P.dep_00895430('LifeColors');
    for I := 0 to F18.FC - 1 do begin
      N := L.dep_00895430('*');
      F18.F8^[I].dep_006CCA7C(N);
    end;
    P.dep_00896E90('UseAmbient', dep_006CD348);
    P.dep_00896E90('UseDiffuse', dep_006CD368);
    P.dep_00896E90('UseEmission', dep_006CD388);
    P.dep_00896E90('UseSpecular', dep_006CD3A8);
    P.dep_00896E90('UseAlphaChannel', dep_006CD3C8);
    P.dep_00896E90('UseShininess', dep_006CD3E8);
    P.dep_00896E90('UseTexOffset', dep_006CD408);
    P.dep_00896E90('UseTexScale', dep_006CD428);
    P.dep_00896E90('UseShaderID', dep_006CD448);
    P.dep_00896E90('UseBlendMode', dep_006CD468);
    P.dep_00896E90('UseColor', dep_006CD488);
    P.dep_00896E90('UseJustColorIfNoLight', dep_006CD4A8);
    P.dep_00896E90('UseFrontFace', dep_006CD4C8);
    P.dep_00896E90('UseBackFace', dep_006CD4E4);
    P.dep_00896E90('UseIgnoreFog', dep_006CD500);
    P.dep_00896E90('UseNoLighting', dep_006CD520);
    P.dep_00896E90('UseCullFace', dep_006CD540);
    P.dep_008970B0('CurrIndex', F28);
    P.dep_00896E90('Enable', F2C);
    P.dep_00896E90('Loop', F2D);
    P.dep_00896E90('LoopBackward', F2E);
    P.dep_00896E90('BounceBackward', F2F);
    P.dep_00896E90('ZWrite', F30);
    P.dep_00896E90('ZTest', F31);
    P.dep_00897600('TexScrollOffset', F34, 3);
    P.dep_00897600('TexScrollCurrent', F40, 3);
    P.dep_0089713C('TexScrollTime', F4C);
    P.dep_0089713C('TexScrollDelta', F50);
    P.dep_008971C4('OnStartReachedState', F54);
    P.dep_008971C4('OnEndReachedState', F58);
    P.dep_00896E90('OnEndReachedDisable', F5C);
    P.dep_00896E90('OnEndReachedFreeEffect', F5D);
    P.dep_00896E90('OnEndReachedFreeOwner', F5E);
    P.dep_00896E90('OnEndReachedInvisible', F5F);
    P.dep_008971C4('OnChangeReachedState', F60);
    if F64 <> nil then begin
      P.dep_00896E90('ReachObjIsParent', F64.FA0);
      P.dep_008970B0('ReachObjUniqId', F64.F174);
      P.dep_008971C4('ReachObjPlayerName', F64.dep_007C7E58);
      P.dep_008971C4('ReachObjCustomName', F64.dep_007C7D48);
      with F64 do
      if not FA0 then begin
        P.dep_008970B0('RootUniqId', dep_007CFD08.F174);
        P.dep_008971C4('RootPlayerName', Self.F64.dep_007CFD08.dep_007C7E58);
        P.dep_008971C4('RootCustomName', Self.F64.dep_007CFD08.dep_007C7D48);
      end else begin
        P.dep_008970B0('RootUniqId', 0);
        P.dep_008971C4('RootPlayerName', '');
        P.dep_008971C4('RootCustomName', '');
      end;
    end else begin
      P.dep_00896E90('ReachObjIsParent', False);
      P.dep_008970B0('ReachObjUniqId', 0);
      P.dep_008971C4('ReachObjPlayerName', '');
      P.dep_008971C4('ReachObjCustomName', '');
      P.dep_008970B0('RootUniqId', 0);
      P.dep_008971C4('RootPlayerName', '');
      P.dep_008971C4('RootCustomName', '');
    end;
    P.dep_008970B0('ShaderID', F20);
    P.dep_008971C4('BlendingMode', dep_008F5A78[F24]);
    P.dep_008971C4('FaceCulling', dep_008F5A90[F25]);
    P.dep_00896E90('Deferred', FC);
    P.dep_00896E90('UseOwnerAlpha', F140);
    Result := True;
  end else
    Result := False;
end;
end.
