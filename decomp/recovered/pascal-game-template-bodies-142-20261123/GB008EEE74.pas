unit GB008EEE74;
interface
{$G+}
uses GC008EEE74;
type
TBtns = set of 0..10;
TEv = procedure(Sender: TObject) of object;
TN = class
  function dep_00896BAC(const S, D: string): string;
  function dep_00896A8C(const S: string; D: Integer): Integer;
  function dep_008967B4(const S: string; D: Boolean): Boolean;
  procedure dep_008970B0(const S: string; V: Integer);
end;
TDoc = class
  constructor dep_008986C0;
  function dep_008990CC(const S: string): Boolean;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
  procedure dep_00899DBC(A, B, C, D: Integer);
  procedure dep_00898698;
  procedure dep_0089940C(const S: string);
end;
TDocC = class of TDoc;
THW = class Pad0: array[0..$5C-5] of Byte; F5C: Boolean;
  constructor dep_008D2540;
  function dep_008D2F14(const S: string): Boolean; end;
THWC = class of THW;
TLoc = class constructor dep_005DD9D0;
  procedure dep_005DDA5C(const S: string); end;
TLocC = class of TLoc;
TLocL = class Pad0: array[0..$C-5] of Byte; FC: TLoc; F10: Boolean;
  constructor dep_005DDECC;
  procedure dep_005DE590(const S: string); end;
TLocLC = class of TLocL;
TO7 = class procedure dep_0070ACA0(const S: string); end;
TBase = class procedure dep_0048BCD4(B: Boolean); end;
TF30C = class(TBase) Pad0: array[0..$120-5] of Byte; F120: TEv; Pad1: array[0..$1E0-$128-1] of Byte; F1E0: TEv;
  constructor dep_00474E04(AOwner: TObject);
  procedure dep_00475C58(B: Boolean);
  procedure dep_004765D8(B: Boolean);
  procedure dep_004768D4(B: Byte);
  procedure dep_0048B2C8(I: Integer);
  procedure dep_0048B2EC(I: Integer);
  function dep_00492324: Integer;
  function dep_0048B538: Integer;
  function dep_0048B57C: Integer; end;
TF30CC = class of TF30C;
TF310 = class constructor dep_0044451C(AOwner: TObject);
  procedure dep_004446B4(I: Integer);
  procedure dep_004446C4(E: TEv);
  procedure dep_004446A4(B: Boolean); end;
TF310C = class of TF310;
TF30 = class
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V44(A, B: Integer); virtual; abstract;
  procedure dep_008D1DE4(I: Integer); end;
TF314 = class Pad0: array[0..$30-5] of Byte; F30: TF30; Pad1: array[0..$40-$34-1] of Byte; F40: TEv;
  constructor dep_008D225C; end;
TF314C = class of TF314;
TL = class(TBase) Pad0: array[0..$2FC-5] of Byte; F2FC: TObject; Pad1: array[0..$305-$300-1] of Byte; F305: Boolean; Pad2: array[0..1] of Byte; F308: TObject; F30C: TObject; F310: TObject; F314: TObject; F318: Integer; F31C: string;
  function dep_008EE3A0(const A, B: string; L: TLoc; E: TLocL): string;
  function dep_008EE490(const Msg, Cap, Yes, No, Ok, Cancel: string; X: Integer; Btns: TBtns): Integer;
  procedure dep_008EE5B8(M: Byte);
  procedure dep_008F0A50(Sender: TObject);
  procedure dep_008F0A64(Sender: TObject);
  procedure dep_008F0A1C(Sender: TObject);
  procedure dep_008F0A08(Sender: TObject);
  procedure sub_008EEE74; end;
var dep_00894E68: TDocC; dep_008D24B0: THWC; dep_005DD88C: TLocC; dep_005DD930: TLocLC; dep_00472090: TF30CC; dep_00441938: TF310C; dep_008D1B14: TF314C;
function dep_0089B514: Boolean;
function dep_0089B680(const S: string; D: Boolean): Boolean;
function dep_0089B5FC(const S, D: string): string;
function dep_0089B520(const S: string; N: Integer): Integer;
function dep_0089B700(const S: string; D: Integer): Integer;
function dep_0040C138(const S: string): string;
function dep_0040D1C0(const S: string): string;
function dep_00891EE0: string;
procedure dep_00440B90(const S: string);
procedure dep_008E9950;
procedure dep_008E9970;
function dep_0040CEB0(const S: string): Boolean;
function dep_0040838C(A, B: PChar; F: Cardinal): LongBool; stdcall;
procedure dep_00891628(N: Integer);
function dep_0067E180(const S: string; A, B, C, D: Integer): string;
function dep_004C3618(const S: string): Boolean;
function dep_00705944: TO7;
function dep_0043DC3C(H: Integer; Op, F, P, D: PChar; Show: Integer): Integer; stdcall;
function dep_00895358(const Names: array of string; const S: string; Def: Integer): Integer;
implementation
function TN.dep_00896BAC(const S, D: string): string; begin end;
function TN.dep_00896A8C(const S: string; D: Integer): Integer; begin Result := 0; end;
function TN.dep_008967B4(const S: string; D: Boolean): Boolean; begin Result := False; end;
procedure TN.dep_008970B0(const S: string; V: Integer); begin end;
constructor TDoc.dep_008986C0; begin end;
function TDoc.dep_008990CC(const S: string): Boolean; begin Result := False; end;
function TDoc.dep_0089909C: Integer; begin Result := 0; end;
function TDoc.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TDoc.dep_00899DBC(A, B, C, D: Integer); begin end;
procedure TDoc.dep_00898698; begin end;
procedure TDoc.dep_0089940C(const S: string); begin end;
constructor THW.dep_008D2540; begin end;
function THW.dep_008D2F14(const S: string): Boolean; begin Result := False; end;
constructor TLoc.dep_005DD9D0; begin end;
procedure TLoc.dep_005DDA5C(const S: string); begin end;
constructor TLocL.dep_005DDECC; begin end;
procedure TLocL.dep_005DE590(const S: string); begin end;
procedure TO7.dep_0070ACA0(const S: string); begin end;
procedure TBase.dep_0048BCD4(B: Boolean); begin end;
constructor TF30C.dep_00474E04(AOwner: TObject); begin end;
procedure TF30C.dep_00475C58(B: Boolean); begin end;
procedure TF30C.dep_004765D8(B: Boolean); begin end;
procedure TF30C.dep_004768D4(B: Byte); begin end;
procedure TF30C.dep_0048B2C8(I: Integer); begin end;
procedure TF30C.dep_0048B2EC(I: Integer); begin end;
function TF30C.dep_00492324: Integer; begin Result := 0; end;
function TF30C.dep_0048B538: Integer; begin Result := 0; end;
function TF30C.dep_0048B57C: Integer; begin Result := 0; end;
constructor TF310.dep_0044451C(AOwner: TObject); begin end;
procedure TF310.dep_004446B4(I: Integer); begin end;
procedure TF310.dep_004446C4(E: TEv); begin end;
procedure TF310.dep_004446A4(B: Boolean); begin end;
procedure TF30.dep_008D1DE4(I: Integer); begin end;
constructor TF314.dep_008D225C; begin end;
function TL.dep_008EE3A0(const A, B: string; L: TLoc; E: TLocL): string; begin end;
function TL.dep_008EE490(const Msg, Cap, Yes, No, Ok, Cancel: string; X: Integer; Btns: TBtns): Integer; begin Result := 0; end;
procedure TL.dep_008EE5B8(M: Byte); begin end;
procedure TL.dep_008F0A50(Sender: TObject); begin end;
procedure TL.dep_008F0A64(Sender: TObject); begin end;
procedure TL.dep_008F0A1C(Sender: TObject); begin end;
procedure TL.dep_008F0A08(Sender: TObject); begin end;
function dep_0089B514: Boolean; begin Result := False; end;
function dep_0089B680(const S: string; D: Boolean): Boolean; begin Result := False; end;
function dep_0089B5FC(const S, D: string): string; begin end;
function dep_0089B520(const S: string; N: Integer): Integer; begin Result := 0; end;
function dep_0089B700(const S: string; D: Integer): Integer; begin Result := 0; end;
function dep_0040C138(const S: string): string; begin end;
function dep_0040D1C0(const S: string): string; begin end;
function dep_00891EE0: string; begin end;
procedure dep_00440B90(const S: string); begin end;
procedure dep_008E9950; begin end;
procedure dep_008E9970; begin end;
function dep_0040CEB0(const S: string): Boolean; begin Result := False; end;
function dep_0040838C(A, B: PChar; F: Cardinal): LongBool; stdcall; begin Result := False; end;
procedure dep_00891628(N: Integer); begin end;
function dep_0067E180(const S: string; A, B, C, D: Integer): string; begin end;
function dep_004C3618(const S: string): Boolean; begin Result := False; end;
function dep_00705944: TO7; begin Result := nil; end;
function dep_0043DC3C(H: Integer; Op, F, P, D: PChar; Show: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00895358(const Names: array of string; const S: string; Def: Integer): Integer; begin Result := 0; end;
procedure TL.sub_008EEE74;
const SHw = 'hardware.info'; SVid = 'video.info';
var S4, S8, SC, S10: string; B11: Boolean; S18, S1C, S20, S24, S28, S2C, S30: string; I34, I38: Integer; B39: Boolean; L40: TLoc;
  S44, S48, S4C, S50, S54, S58, S5C, S60, S64, S68, S6C, S70: string; B71, B72, B73: Boolean;
  Doc: TDoc; R: TLocL; M: Byte; HW: THW; X: TObject;
begin
  F30C := nil;
  F310 := nil;
  F314 := nil;
  F308 := nil;
  F2FC := nil;
  R := TLocL(1);
  Doc := dep_00894E68.dep_008986C0;
  if Doc.dep_008990CC('cossacks.ini') and (Doc.dep_0089909C > 0) then begin
    dep_00905C04 := Doc.dep_008990A4(0).dep_008967B4('LogFileEnabled', dep_00905C04);
    dep_00905C0C := Doc.dep_008990A4(0).dep_008967B4('LogFileRoot', dep_00905C0C);
    dep_00905C10 := Doc.dep_008990A4(0).dep_00896BAC('LogFileName', dep_00905C10);
    F305 := Doc.dep_008990A4(0).dep_008967B4('HideHelloScreen', False);
  end;
  Doc.Free;
  if dep_0089B514 then begin
    dep_00905C04 := dep_0089B680('logfileenabled', dep_00905C04);
    dep_00905C0C := dep_0089B680('logfileroot', dep_00905C0C);
    dep_00905C10 := dep_0089B5FC('logfilename', dep_00905C10);
    F305 := dep_0089B680('hidehello', F305);
  end;
  Doc := dep_00894E68.dep_008986C0;
  Doc.dep_008990CC('data\projects\project.main.prj');
  if Doc.dep_0089909C = 0 then Doc.dep_00899DBC(0, 0, 0, 0);
  S10 := Doc.dep_008990A4(0).dep_00896BAC('Resource.LoadFromFile', '');
  B11 := Doc.dep_008990A4(0).dep_008967B4('SaveToGameRoot', False);
  S18 := dep_0040C138(Doc.dep_008990A4(0).dep_00896BAC('BuildVersion', ''));
  S1C := dep_0040C138(Doc.dep_008990A4(0).dep_00896BAC('SockDataFile', ''));
  S20 := dep_0040C138(Doc.dep_008990A4(0).dep_00896BAC('HttpDataFile', ''));
  Doc.Free;
  if B11 then S4 := SHw else S4 := dep_00891EE0 + SHw;
  HW := dep_008D24B0.dep_008D2540;
  if not HW.F5C then dep_00440B90('Your video card does not support hardware acceleration. Try to update your video card drivers.');
  B71 := HW.dep_008D2F14(S4);
  B72 := dep_0089B520('showconfig', 1) > 0;
  B73 := (dep_0089B520('res', 1) > 0) or (dep_0089B520('eng', 1) > 0) or (dep_0089B520('var', 1) > 0);
  if (not B71) or B72 or B73 then begin
    dep_008E9950;
    if not B73 then
      R := TLocL(dep_00906060.VEC)
    else begin
      dep_00906060.dep_008ED038;
      dep_00906060.dep_008EB0B8;
      R := TLocL(1);
    end;
  end;
  HW.Destroy;
  if Integer(R) <> 1 then begin
    dep_008E9970;
    Exit;
  end;
  if dep_0040CEB0('update.bin') then begin
    dep_0040838C('update.bin', 'update.exe', 3);
    dep_00891628(100);
  end;
  if dep_0040CEB0('update.exe') then begin
    Doc := dep_00894E68.dep_008986C0;
    Doc.dep_008990CC(S20);
    if Doc.dep_0089909C > 0 then begin
      S24 := dep_0040C138(Doc.dep_008990A4(0).dep_00896BAC('verh', ''));
      S28 := dep_0040C138(Doc.dep_008990A4(0).dep_00896BAC('updh', ''));
      S2C := dep_0040C138(Doc.dep_008990A4(0).dep_00896BAC('sock', ''));
      S30 := dep_0040C138(Doc.dep_008990A4(0).dep_00896BAC('keyh', S30));
      I34 := Doc.dep_008990A4(0).dep_00896A8C('outh', I34);
      I38 := Doc.dep_008990A4(0).dep_00896A8C('maxh', I38);
      B39 := Doc.dep_008990A4(0).dep_008967B4('dish', B39);
      if not B39 and (S24 <> '') and (S18 <> '') then begin
        SC := dep_0067E180(S24, I34, I34, I34, I38);
        if (SC <> '') and ((S30 = '') or (Pos(S30, SC) = 1)) then begin
          if S30 = '' then S8 := SC
          else if Pos(S30, SC) = 1 then S8 := Copy(SC, Length(S30) + 1, Length(SC));
          if S8 <> S18 then begin
            S44 := Doc.dep_008990A4(0).dep_00896BAC('msgid', '');
            S48 := Doc.dep_008990A4(0).dep_00896BAC('msgkey', '');
            S4C := Doc.dep_008990A4(0).dep_00896BAC('capid', '');
            S50 := Doc.dep_008990A4(0).dep_00896BAC('capkey', '');
            S54 := Doc.dep_008990A4(0).dep_00896BAC('yesid', '');
            S58 := Doc.dep_008990A4(0).dep_00896BAC('yeskey', '');
            S5C := Doc.dep_008990A4(0).dep_00896BAC('noid', '');
            S60 := Doc.dep_008990A4(0).dep_00896BAC('nokey', '');
            S64 := Doc.dep_008990A4(0).dep_00896BAC('okid', '');
            S68 := Doc.dep_008990A4(0).dep_00896BAC('okkey', '');
            S6C := Doc.dep_008990A4(0).dep_00896BAC('cancelid', '');
            S70 := Doc.dep_008990A4(0).dep_00896BAC('cancelkey', '');
            L40 := dep_005DD88C.dep_005DD9D0;
            R := dep_005DD930.dep_005DDECC;
            R.FC := L40;
            R.F10 := True;
            Doc.dep_00898698;
            if not B11 and dep_004C3618(dep_00891EE0 + dep_0040D1C0(S10)) then
              Doc.dep_008990CC(dep_00891EE0 + dep_0040D1C0(S10))
            else
              Doc.dep_008990CC(S10);
            if Doc.dep_0089909C > 0 then begin
              dep_00904464 := Doc.dep_008990A4(0);
              dep_00705944.dep_0070ACA0(Doc.dep_008990A4(0).dep_00896BAC('OnLoadScriptFileName', ''));
              dep_00904464 := nil;
              L40.dep_005DDA5C(Doc.dep_008990A4(0).dep_00896BAC('LocaleTableFileName', ''));
              R.dep_005DE590(Doc.dep_008990A4(0).dep_00896BAC('LocaleTableListFileName', ''));
            end;
            if dep_008EE490(dep_008EE3A0(S44, S48, L40, R), dep_008EE3A0(S4C, S50, L40, R), dep_008EE3A0(S54, S58, L40, R), dep_008EE3A0(S5C, S60, L40, R), dep_008EE3A0(S64, S68, L40, R), dep_008EE3A0(S6C, S70, L40, R), 3, [0, 1]) = 6 then begin
              Doc.Free;
              L40.Free;
              R.Free;
              dep_0043DC3C(0, 'open', 'update.exe', nil, nil, 1);
              Exit;
            end;
            L40.Free;
            R.Free;
          end;
        end;
      end;
    end;
    Doc.Free;
  end;
  if B11 then F31C := SVid else F31C := dep_00891EE0 + SVid;
  Doc := dep_00894E68.dep_008986C0;
  if dep_0040CEB0(F31C) then Doc.dep_008990CC(F31C);
  if Doc.dep_0089909C = 0 then Doc.dep_00899DBC(0, 0, 0, 0);
  F318 := Doc.dep_008990A4(0).dep_00896A8C('Run', 0);
  if dep_0089B514 then F318 := dep_0089B700('videorunned', F318);
  Doc.dep_008990A4(0).dep_008970B0('Run', 1);
  Doc.dep_0089940C(F31C);
  Doc.Free;
  dep_0048BCD4(False);
  if F318 = 0 then begin
    X := dep_00472090.dep_00474E04(Self);
    F30C := X;
    TF30C(X).dep_00475C58(False);
    TF30C(F30C).dep_004765D8(False);
    TF30C(F30C).dep_004768D4(3);
    TF30C(F30C).dep_0048B2C8(dep_00900038.dep_0047A1D0);
    TF30C(F30C).dep_0048B2EC(dep_00900038.dep_0047A1C4);
    with TF30C(F30C) do begin
      F1E0 := dep_008F0A50;
      F120 := dep_008F0A64;
      dep_0048BCD4(False);
    end;
    X := dep_00441938.dep_0044451C(F30C);
    F310 := X;
    TF310(X).dep_004446B4($37);
    TF310(F310).dep_004446C4(dep_008F0A1C);
    TF310(F310).dep_004446A4(False);
    X := dep_008D1B14.dep_008D225C;
    F314 := X;
    TF314(X).F30.dep_008D1DE4(TF30C(F30C).dep_00492324);
    TF314(F314).F30.V44(TF30C(F30C).dep_0048B538, TF30C(F30C).dep_0048B57C);
    TF314(F314).F40 := dep_008F0A08;
  end else begin
    F30C := nil;
    F310 := nil;
    F314 := nil;
  end;
  Doc := dep_00894E68.dep_008986C0;
  if not B11 and dep_004C3618(dep_00891EE0 + dep_0040D1C0(S10)) then
    Doc.dep_008990CC(dep_00891EE0 + dep_0040D1C0(S10))
  else
    Doc.dep_008990CC(S10);
  if Doc.dep_0089909C > 0 then
    M := dep_00895358(dep_008F5E90, Doc.dep_008990A4(0).dep_00896BAC('DisplayMode', ''), 3)
  else
    M := 3;
  dep_008EE5B8(M);
  Doc.Free;
  if F314 <> nil then begin F314.Free; F314 := nil; end;
  if F310 <> nil then begin F310.Free; F310 := nil; end;
  if F30C <> nil then begin F30C.Free; F30C := nil; end;
  dep_008E9970;  while False and (@B11 = nil) do ;
end;
end.
