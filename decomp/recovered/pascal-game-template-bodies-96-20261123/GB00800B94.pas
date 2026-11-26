unit GB00800B94;
//keep ["TC007C3160"]
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TR = class(TObject)
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
  function dep_00896B1C(const N: AnsiString; D: Single): Single;
  function dep_00896A8C(const N: AnsiString; D: Integer): Integer;
  function dep_00896CD4(const N: AnsiString; const D: TVec4; C: Integer): TVec4;
  function dep_008974F4(const N: AnsiString; const D: TVec3; C: Integer): TVec3;
end;
TC007C3160 = class(TObject)
  Pad0: array[0..$174-4-1] of Byte;
  F174: Integer;
  function dep_007C7D48: AnsiString;
  function dep_007C7E58: AnsiString;
end;
TPosObj = class(TObject)
  function dep_00890D28: TVec3;
  procedure dep_00890D00(const V: TVec3);
end;
TCol = class(TObject)
  Pad0: array[0..$18-4-1] of Byte;
  F18: TVec4;
end;
TAtm = class(TObject)
  Pad0: array[0..$44-4-1] of Byte;
  F44: TPosObj;
  Pad1: array[0..$64-$48-1] of Byte;
  F64: Boolean;
  Pad2: array[0..$B0-$65-1] of Byte;
  FB0: Integer;
  FB4: Byte;
  Pad3: array[0..2] of Byte;
  FB8: Single;
  FBC: Single;
  FC0: Single;
  FC4: TCol;
  FC8: TCol;
  FCC: TObject;
  procedure V000; virtual; abstract;
  procedure V004; virtual; abstract;
  procedure V008; virtual; abstract;
  procedure V00C; virtual; abstract;
  procedure V010; virtual; abstract;
  procedure V014; virtual; abstract;
  procedure V018; virtual; abstract;
  procedure V01C; virtual; abstract;
  procedure V020; virtual; abstract;
  procedure V024; virtual; abstract;
  procedure V028; virtual; abstract;
  procedure V02C; virtual; abstract;
  procedure V030; virtual; abstract;
  procedure V034; virtual; abstract;
  procedure V038(B: Boolean); virtual; abstract;
  procedure dep_007FF930(O: TObject);
  procedure dep_007FFB50(I: Integer);
  procedure dep_007FF9E8(S: Single);
  procedure dep_007FFA28(S: Single);
end;
TMgr = class(TObject)
  Pad0: array[0..$10-4-1] of Byte;
  F10: TObject;
  function dep_0075F3C0: Byte;
end;
TLibs = class(TObject)
  function dep_0076046C(const S: AnsiString): TMgr;
end;
TA = class(TObject)
  function dep_00828528(I: Integer): TObject;
end;
TL = class(TObject)
  function dep_0078F998(const S1, S2: AnsiString): TObject;
end;
TW = class(TObject)
  Pad0: array[0..$60-4-1] of Byte;
  F60: TL;
  function dep_00710238: TA;
end;
PW = ^TW;
PP = ^Pointer;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: TObject;
  F14: TAtm;
  F18, F19, F1A: Boolean;
  procedure V000; virtual; abstract;
  procedure V004; virtual; abstract;
  procedure V008; virtual; abstract;
  procedure V00C(const S: AnsiString); virtual; abstract;
  function dep_004CC5C8: TObject;
  procedure dep_00800278(O: TObject);
  function sub_00800B94(R: TR): Boolean;
end;
var dep_008FC414: PW;
var dep_008FBFA0: PP;
var dep_008FA624: array[0..1] of AnsiString;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte;
implementation
function TR.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin end;
function TR.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TR.dep_00896B1C(const N: AnsiString; D: Single): Single; begin Result := 0; end;
function TR.dep_00896A8C(const N: AnsiString; D: Integer): Integer; begin Result := 0; end;
function TR.dep_00896CD4(const N: AnsiString; const D: TVec4; C: Integer): TVec4; begin end;
function TR.dep_008974F4(const N: AnsiString; const D: TVec3; C: Integer): TVec3; begin end;
function TC007C3160.dep_007C7D48: AnsiString; begin end;
function TC007C3160.dep_007C7E58: AnsiString; begin end;
function TPosObj.dep_00890D28: TVec3; begin end;
procedure TPosObj.dep_00890D00(const V: TVec3); begin end;
procedure TAtm.dep_007FF930(O: TObject); begin end;
procedure TAtm.dep_007FFB50(I: Integer); begin end;
procedure TAtm.dep_007FF9E8(S: Single); begin end;
procedure TAtm.dep_007FFA28(S: Single); begin end;
function TMgr.dep_0075F3C0: Byte; begin Result := 0; end;
function TLibs.dep_0076046C(const S: AnsiString): TMgr; begin Result := nil; end;
function TA.dep_00828528(I: Integer): TObject; begin Result := nil; end;
function TL.dep_0078F998(const S1, S2: AnsiString): TObject; begin Result := nil; end;
function TW.dep_00710238: TA; begin Result := nil; end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TX.dep_00800278(O: TObject); begin end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte; begin Result := 0; end;
function TX.sub_00800B94(R: TR): Boolean;
var MgrName, SunPlayer, SunCustom: AnsiString; O: TMgr; K, UID: Integer;
begin
  if R <> nil then begin
    V00C(R.dep_00896BAC('LibSourceName', F8));
    MgrName := R.dep_00896BAC('LibManagerName', '');
    if (MgrName <> '') and (dep_004CC5C8 <> nil) and (dep_008FBFA0^ <> nil) then begin
      O := TLibs(dep_008FBFA0^).dep_0076046C(MgrName);
      if (O <> nil) and (O.F10 <> nil) and (F10 <> O.F10) and (O.dep_0075F3C0 = 7) then
        dep_00800278(O.F10);
    end;
    K := R.dep_00896A8C('Sun', 0);
    if (K <> 0) and (Pointer(K) <> nil) then
      F14.dep_007FF930(TObject(K))
    else begin
      if (F14.FCC <> nil) and (F14.FCC is TC007C3160) then begin
        UID := TC007C3160(F14.FCC).F174;
        SunPlayer := TC007C3160(F14.FCC).dep_007C7E58;
        SunCustom := TC007C3160(F14.FCC).dep_007C7D48;
      end else begin
        UID := 0;
        SunPlayer := '';
        SunCustom := '';
      end;
      UID := R.dep_00896A8C('SunUID', UID);
      SunPlayer := R.dep_00896BAC('SunPlayerName', SunPlayer);
      SunCustom := R.dep_00896BAC('SunCustomName', SunCustom);
      if (dep_004CC5C8 <> nil) and (dep_004CC5C8 is TC007C3160) then begin
        if UID > 0 then
          F14.dep_007FF930(dep_008FC414^.dep_00710238.dep_00828528(UID))
        else if SunCustom <> '' then
          F14.dep_007FF930(dep_008FC414^.F60.dep_0078F998(SunPlayer, SunCustom))
        else
          F14.dep_007FF930(nil);
      end else
        F14.dep_007FF930(nil);
    end;
    F14.dep_007FFB50(R.dep_00896A8C('Slices', F14.FB0));
    F14.FC0 := R.dep_00896B1C('Opacity', F14.FC0);
    F14.dep_007FF9E8(R.dep_00896B1C('AtmosphereRadius', F14.FBC));
    F14.dep_007FFA28(R.dep_00896B1C('PlanetRadius', F14.FB8));
    F14.FC4.F18 := R.dep_00896CD4('LowAtmColor', F14.FC4.F18, 4);
    F14.FC8.F18 := R.dep_00896CD4('HighAtmColor', F14.FC8.F18, 4);
    F14.FB4 := dep_00895358(dep_008FA624, R.dep_00896BAC('BlendingMode', dep_008FA624[F14.FB4]), F14.FB4);
    F14.F44.dep_00890D00(R.dep_008974F4('Position', F14.F44.dep_00890D28, 3));
    F14.V038(R.dep_008967B4('Visible', F14.F64));
    F18 := R.dep_008967B4('Unscale', F18);
    F19 := R.dep_008967B4('Unrotate', F19);
    F1A := R.dep_008967B4('Unposition', F1A);
    Result := True;
  end else
    Result := False;
end;
end.
