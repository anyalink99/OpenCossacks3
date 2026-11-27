unit GB008F0214;
interface
type
TNotifyEv = procedure(Sender: TObject) of object;
TF30 = class(TObject)
  Pad0: array[0..$F0-5] of Byte;
  FF0: Double;
  Pad1: array[0..3] of Byte;
  FFC: Boolean;
  function dep_0057BBD4: Cardinal;
end;
TF54 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TF30;
  function dep_0057C964: Byte;
  procedure dep_0057D3B0(A: Integer);
end;
TO710070 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Integer;
end;
TO7101F0 = class(TObject)
  Pad0: array[0..$13C-5] of Byte;
  F13C: Integer;
end;
TF2FC = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: AnsiString;
  Pad1: array[0..$54-$40-1] of Byte;
  F54: TF54;
  Pad2: array[0..$F1-$58-1] of Byte;
  FF1: Boolean;
  function dep_007101EC: Integer;
  function dep_00710070: TO710070;
  function dep_007101F0: TO7101F0;
  procedure dep_007101E4(B: Byte);
  procedure dep_00714270(const S: AnsiString; A: Integer; B: Integer);
  procedure dep_00712FB4(A: Integer);
  procedure dep_0071801C(const S: AnsiString);
  procedure dep_00718030(const S: AnsiString);
end;
TD0044451C = class(TObject)
  constructor dep_0044451C(AOwner: TObject);
  procedure dep_004446B4(V: Cardinal);
  procedure dep_004446C4(V: TNotifyEv);
  procedure dep_004446A4(V: Boolean);
end; TD0044451CC = class of TD0044451C;
TD008986C0 = class(TD0044451C)
  constructor dep_008986C0;
  procedure dep_008990CC(const S: AnsiString);
  function dep_0089909C: Integer;
  procedure dep_00899DBC(A, B, C, D: Integer);
  function dep_008990A4(I: Integer): TD008986C0;
  procedure dep_008970B0(const S: AnsiString; I: Integer);
  procedure dep_0089940C(const S: AnsiString);
end; TD008986C0C = class of TD008986C0;
TL008F0214 = class(TObject)
  Pad0: array[0..$2B8-5] of Byte;
  F2B8: Double;
  Pad1: array[0..$2FC-$2C0-1] of Byte;
  F2FC: TF2FC;
  Pad2: array[0..$308-$300-1] of Byte;
  F308: TD0044451C;
  Pad3: array[0..$318-$30C-1] of Byte;
  F318: Integer;
  F31C: AnsiString;
  procedure dep_008F0A78(Sender: TObject);
  procedure sub_008F0214;
end;
function dep_0089B514: Boolean;
function dep_0089B5FC(const Name, Def: AnsiString): AnsiString;
function dep_0089B520(const Name: AnsiString; I: Integer): Integer;
function dep_004C3618(const S: AnsiString): Boolean;
function dep_0040CEB0(const S: AnsiString): Boolean;
function dep_00408E5C(H: Cardinal; C: Integer): LongBool; stdcall;
var
  dep_00894E68: TD008986C0C;
  dep_00441938: TD0044451CC;
implementation
function dep_0089B514: Boolean; begin Result := False; end;
function dep_0089B5FC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function dep_0089B520(const Name: AnsiString; I: Integer): Integer; begin Result := 0; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function dep_0040CEB0(const S: AnsiString): Boolean; begin Result := False; end;
function dep_00408E5C(H: Cardinal; C: Integer): LongBool; stdcall; begin Result := False; end;
function TF30.dep_0057BBD4: Cardinal; begin Result := 0; end;
function TF54.dep_0057C964: Byte; begin Result := 0; end;
procedure TF54.dep_0057D3B0(A: Integer); begin end;
function TF2FC.dep_007101EC: Integer; begin Result := 0; end;
function TF2FC.dep_00710070: TO710070; begin Result := nil; end;
function TF2FC.dep_007101F0: TO7101F0; begin Result := nil; end;
procedure TF2FC.dep_007101E4(B: Byte); begin end;
procedure TF2FC.dep_00714270(const S: AnsiString; A: Integer; B: Integer); begin end;
procedure TF2FC.dep_00712FB4(A: Integer); begin end;
procedure TF2FC.dep_0071801C(const S: AnsiString); begin end;
procedure TF2FC.dep_00718030(const S: AnsiString); begin end;
constructor TD0044451C.dep_0044451C(AOwner: TObject); begin end;
procedure TD0044451C.dep_004446B4(V: Cardinal); begin end;
procedure TD0044451C.dep_004446C4(V: TNotifyEv); begin end;
procedure TD0044451C.dep_004446A4(V: Boolean); begin end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_008990CC(const S: AnsiString); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
procedure TD008986C0.dep_00899DBC(A, B, C, D: Integer); begin end;
function TD008986C0.dep_008990A4(I: Integer): TD008986C0; begin Result := nil; end;
procedure TD008986C0.dep_008970B0(const S: AnsiString; I: Integer); begin end;
procedure TD008986C0.dep_0089940C(const S: AnsiString); begin end;
procedure TL008F0214.dep_008F0A78(Sender: TObject); begin end;
procedure TL008F0214.sub_008F0214;
const
  SScript = 'startscript';
  SThread = 'startthread';
var
  O: TD008986C0;
  G: TF2FC;
begin
  O := TD008986C0(F2FC);
  if (O <> nil) and (TF2FC(O).F54 <> nil) and (TF2FC(O).dep_007101EC <> 0) and (F2FC.dep_00710070 <> nil) and (F2FC.dep_00710070.F50 = 0) then
  begin
    if F2FC.F54.dep_0057C964 = 1 then
    begin
      F2B8 := 0;
    end;
    with F2FC.F54.F30 do
    begin
      FF0 := 0;
      G := F2FC;
      O := TD008986C0(G.F54);
      FFC := False;
      TF54(O).dep_0057D3B0(G.dep_007101F0.F13C);
    end;
    F2FC.dep_007101E4(2);
    if dep_0089B514 then
      F2FC.F3C := dep_0089B5FC('startmapfile', F2FC.F3C);
    if (F2FC.F3C <> '') and dep_004C3618(F2FC.F3C) then
      F2FC.dep_00714270(F2FC.F3C, 0, 0)
    else
      with F2FC do
        if FF1 then
          dep_00712FB4(0);
    if dep_0089B514 then
    begin
      if dep_0089B520(SScript, 1) > 0 then
        F2FC.dep_0071801C(dep_0089B5FC(SScript, ''));
      if dep_0089B520(SThread, 1) > 0 then
        F2FC.dep_00718030(dep_0089B5FC(SThread, ''));
    end;
    if F318 = 0 then
    begin
      O := dep_00894E68.dep_008986C0;
      if dep_0040CEB0(F31C) then
        O.dep_008990CC(F31C);
      if O.dep_0089909C = 0 then
        O.dep_00899DBC(0, 0, 0, 0);
      O.dep_008990A4(0).dep_008970B0('Run', 0);
      O.dep_0089940C(F31C);
      O.Free;
    end;
    if F308 = nil then
    begin
      O := TD008986C0(dep_00441938.dep_0044451C(Self));
      F308 := O;
      O.dep_004446B4(1000);
      F308.dep_004446C4(dep_008F0A78);
      F308.dep_004446A4(True);
    end;
    if F2FC.F54.dep_0057C964 = 2 then
    begin
      dep_00408E5C(F2FC.F54.F30.dep_0057BBD4, 9);
      dep_00408E5C(F2FC.F54.F30.dep_0057BBD4, 3);
    end;
  end;
end;
end.
