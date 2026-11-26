unit GB00629234;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = class(TObject)
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
  function dep_00896B1C(const N: AnsiString; D: Single): Single;
  function dep_008959F8(const N: AnsiString): TR;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TR;
end;
TMat = class(TObject)
  Pad0: array[0..$3C-4-1] of Byte;
  F3C: AnsiString;
  procedure dep_004EF2C0(const S: AnsiString);
end;
TDec = class(TObject)
  Pad0: array[0..$A0-4-1] of Byte;
  FA0: TMat;
  Pad1: array[0..3] of Byte;
  FA8: AnsiString;
  FAC: Integer;
  FB0: Single;
  FB4: Single;
  FB8: TVec3;
  FC4: TVec3;
  FD0: TVec3;
  Pad2: array[0..$10C-$DC-1] of Byte;
  F10C: Single;
  F110, F111, F112, F113: Boolean;
  function dep_0080A2D4: Single;
  procedure dep_0080A294(V: Single);
  procedure dep_0080B234(V: Single);
  procedure dep_0080B24C(V: Single);
  procedure dep_0080B264(V: Single);
  procedure dep_0080B208(const V: TVec3);
end;
TD = class(TObject)
  F4: TDec;
  F8: Single;
  FC: Single;
  F10: Single;
  procedure dep_00628784(P: TObject);
end;
TE = class(TObject)
  function dep_0080C874(const S: AnsiString): TObject;
end;
TW = class(TObject)
  function dep_00710220: TE;
end;
PW = ^TW;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: Boolean;
  procedure V000; virtual; abstract;
  procedure V004; virtual; abstract;
  procedure V008; virtual; abstract;
  procedure V00C(const S: AnsiString); virtual; abstract;
  procedure dep_00629D24;
  procedure dep_00629D7C;
  function dep_00629EA8(const S: AnsiString): TD;
  function dep_00629C44(M: TObject): TD;
  function dep_00629C8C(const S: AnsiString; G: TObject): TD;
  function dep_004CC5C8: TObject;
  function sub_00629234(R: TR): Boolean;
end;
var dep_008FC414: PW;
var dep_008FC308: TObject;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
function TR.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin end;
function TR.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TR.dep_00896B1C(const N: AnsiString; D: Single): Single; begin Result := 0; end;
function TR.dep_008959F8(const N: AnsiString): TR; begin Result := nil; end;
function TR.dep_008959B0: Integer; begin Result := 0; end;
function TR.dep_00895D5C(I: Integer): TR; begin Result := nil; end;
procedure TMat.dep_004EF2C0(const S: AnsiString); begin end;
function TDec.dep_0080A2D4: Single; begin Result := 0; end;
procedure TDec.dep_0080A294(V: Single); begin end;
procedure TDec.dep_0080B234(V: Single); begin end;
procedure TDec.dep_0080B24C(V: Single); begin end;
procedure TDec.dep_0080B264(V: Single); begin end;
procedure TDec.dep_0080B208(const V: TVec3); begin end;
procedure TD.dep_00628784(P: TObject); begin end;
function TE.dep_0080C874(const S: AnsiString): TObject; begin Result := nil; end;
function TW.dep_00710220: TE; begin Result := nil; end;
procedure TX.dep_00629D24; begin end;
procedure TX.dep_00629D7C; begin end;
function TX.dep_00629EA8(const S: AnsiString): TD; begin Result := nil; end;
function TX.dep_00629C44(M: TObject): TD; begin Result := nil; end;
function TX.dep_00629C8C(const S: AnsiString; G: TObject): TD; begin Result := nil; end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function TX.sub_00629234(R: TR): Boolean;
var Cln: Boolean; I: Integer; NameS, LibS: AnsiString; M: TObject; Lib: TE; Clr, Get, New: Boolean;
  W, H, PX, PZ, TO0, TO1, SF0, SF1, TS0, TS1, RA, Eps: Single;
  B1, B2, B3, B4: Boolean; LM: AnsiString;
  DW: TR; D: TD; V: TVec3;
begin
  Result := False;
  if R <> nil then begin
    V00C(R.dep_00896BAC('Name', F8));
    F10 := R.dep_008967B4('DoCleanOnDestroy', F10);
    Clr := R.dep_008967B4('Clear', False);
    Cln := R.dep_008967B4('Clean', True);
    if Clr then dep_00629D24;
    if Cln then dep_00629D7C;
    DW := R.dep_008959F8('Decals');
    if DW <> nil then begin
      Lib := dep_008FC414^.dep_00710220;
      if Lib <> nil then
        for I := 0 to DW.dep_008959B0 - 1 do begin
          R := DW.dep_00895D5C(I);
          Get := R.dep_008967B4('Get', False);
          New := R.dep_008967B4('New', True);
          NameS := R.dep_00896BAC('Name', '');
          LibS := R.dep_00896BAC('Lib', '');
          D := nil;
          if Get and (NameS <> '') then begin
            D := dep_00629EA8(NameS);
            if D = nil then begin
              M := Lib.dep_0080C874(NameS);
              if M <> nil then D := dep_00629C44(M);
            end;
          end;
          if New and (D = nil) then D := dep_00629C8C(LibS, dep_008FC308);
          if (D <> nil) and (D.F4 <> nil) then begin
            if NameS <> '' then D.F4.FA8 := NameS;
            PX := R.dep_00896B1C('PositionX', D.F8);
            PZ := R.dep_00896B1C('PositionZ', D.F10);
            W := R.dep_00896B1C('Width', D.F4.FB0);
            H := R.dep_00896B1C('Height', D.F4.FB4);
            TO0 := R.dep_00896B1C('TexOffset0', D.F4.FB8.X);
            TO1 := R.dep_00896B1C('TexOffset1', D.F4.FB8.Y);
            SF0 := R.dep_00896B1C('ScaleFactor0', D.F4.FC4.X);
            SF1 := R.dep_00896B1C('ScaleFactor1', D.F4.FC4.Y);
            TS0 := R.dep_00896B1C('TexScale0', D.F4.FD0.X);
            TS1 := R.dep_00896B1C('TexScale1', D.F4.FD0.Y);
            RA := R.dep_00896B1C('TexRollAngle', D.F4.dep_0080A2D4);
            Eps := R.dep_00896B1C('Epsilon', D.F4.F10C);
            B1 := R.dep_008967B4('TexRotateEnable', D.F4.F110);
            B2 := R.dep_008967B4('TexScaleEnable', D.F4.F111);
            B3 := R.dep_008967B4('TexOffsetEnable', D.F4.F112);
            B4 := R.dep_008967B4('TexOffsetByRotate', D.F4.F113);
            LM := R.dep_00896BAC('LibMaterialName', D.F4.FA0.F3C);
            if D.F8 <> PX then D.F8 := PX;
            if D.F10 <> PZ then D.F10 := PZ;
            if D.F4.FB0 <> W then D.F4.dep_0080B234(W);
            if D.F4.FB4 <> H then D.F4.dep_0080B24C(H);
            if (D.F4.FB8.X <> TO0) or (D.F4.FB8.Y <> TO1) then
              D.F4.FB8 := dep_004A2144(TO0, TO1, D.F4.FB8.Z);
            if (D.F4.FC4.X <> SF0) or (D.F4.FC4.Y <> SF1) then
              D.F4.dep_0080B208(dep_004A2144(SF0, SF1, D.F4.FC4.Z));
            if (D.F4.FD0.X <> TS0) or (D.F4.FD0.Y <> TS1) then
              D.F4.FD0 := dep_004A2144(TS0, TS1, D.F4.FD0.Z);
            if D.F4.dep_0080A2D4 <> RA then D.F4.dep_0080A294(RA);
            if D.F4.F10C <> Eps then D.F4.dep_0080B264(Eps);
            if D.F4.F110 <> B1 then D.F4.F110 := B1;
            if D.F4.F111 <> B2 then D.F4.F111 := B2;
            if D.F4.F112 <> B3 then D.F4.F112 := B3;
            if D.F4.F113 <> B4 then D.F4.F113 := B4;
            if not dep_0040BE30(D.F4.FA0.F3C, LM) then D.F4.FA0.dep_004EF2C0(LM);
            D.dep_00628784(dep_004CC5C8);
          end;
        end;
    end;
    Result := True;
  end;
end;
end.
