unit GB005FA86C;
interface
type
TW = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
  Pad1: array[0..$4C-$48-1] of Byte;
  F4C: Integer;
  Pad2: array[0..$220-$50-1] of Byte;
  F220: TW;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual;
  procedure V6(const S: AnsiString); virtual;
  procedure V7; virtual; procedure V8; virtual; procedure V9; virtual; procedure V10; virtual;
  procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual;
  procedure V15; virtual; procedure V16; virtual; procedure V17; virtual; procedure V18; virtual;
  procedure V19; virtual; procedure V20; virtual; procedure V21; virtual; procedure V22; virtual;
  procedure V23; virtual; procedure V24; virtual; procedure V25; virtual;
  procedure V26(P: TObject); virtual;
  procedure dep_0048FA58(O: TObject);
  procedure dep_0048B27C(I: Integer);
  procedure dep_0048B2C8(I: Integer);
  procedure dep_0048BB64(const S: AnsiString);
  procedure dep_0048B2A0(I: Integer);
  function dep_004458DC: Integer;
end;
TD0044594C = class(TW)
  constructor dep_0044594C(AOwner: TObject);
end;
TD0044594CC = class of TD0044594C;
TD0046A944 = class(TW)
  constructor dep_0046A944(AOwner: TObject);
end;
TD0046A944C = class of TD0046A944;
TD00468020 = class(TW)
  constructor dep_00468020(AOwner: TObject);
end;
TD00468020C = class of TD00468020;
TD0046BDE0 = class(TW)
  constructor dep_0046BDE0(AOwner: TObject);
end;
TD0046BDE0C = class of TD0046BDE0;
TL = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TS = class(TObject)
  Pad0: array[0..$2F8-5] of Byte;
  F2F8: Integer;
  Pad1: array[0..$304-$2FC-1] of Byte;
  F304: TL;
  F308: TW;
  function dep_005FA828(const S: AnsiString): Pointer;
  function dep_00492324: TObject;
  function dep_0048B538: Integer;
  procedure dep_00475C28(I: Integer);
  function sub_005FA86C(const Name, Caption, Kind: AnsiString): TW;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
var dep_00443050: TD0044594CC;
var dep_004644C8: TD0046A944C;
var dep_004621F0: TD00468020C;
var dep_00465994: TD0046BDE0C;
implementation
procedure TW.V0; begin end; procedure TW.V1; begin end; procedure TW.V2; begin end; procedure TW.V3; begin end;
procedure TW.V4; begin end; procedure TW.V5; begin end;
procedure TW.V6(const S: AnsiString); begin end;
procedure TW.V7; begin end; procedure TW.V8; begin end; procedure TW.V9; begin end; procedure TW.V10; begin end;
procedure TW.V11; begin end; procedure TW.V12; begin end; procedure TW.V13; begin end; procedure TW.V14; begin end;
procedure TW.V15; begin end; procedure TW.V16; begin end; procedure TW.V17; begin end; procedure TW.V18; begin end;
procedure TW.V19; begin end; procedure TW.V20; begin end; procedure TW.V21; begin end; procedure TW.V22; begin end;
procedure TW.V23; begin end; procedure TW.V24; begin end; procedure TW.V25; begin end;
procedure TW.V26(P: TObject); begin end;
procedure TW.dep_0048FA58(O: TObject); begin end;
procedure TW.dep_0048B27C(I: Integer); begin end;
procedure TW.dep_0048B2C8(I: Integer); begin end;
procedure TW.dep_0048BB64(const S: AnsiString); begin end;
procedure TW.dep_0048B2A0(I: Integer); begin end;
function TW.dep_004458DC: Integer; begin Result := 0; end;
constructor TD0044594C.dep_0044594C(AOwner: TObject); begin end;
constructor TD0046A944.dep_0046A944(AOwner: TObject); begin end;
constructor TD00468020.dep_00468020(AOwner: TObject); begin end;
constructor TD0046BDE0.dep_0046BDE0(AOwner: TObject); begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TS.dep_005FA828(const S: AnsiString): Pointer; begin Result := nil; end;
function TS.dep_00492324: TObject; begin Result := nil; end;
function TS.dep_0048B538: Integer; begin Result := 0; end;
procedure TS.dep_00475C28(I: Integer); begin end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TS.sub_005FA86C(const Name, Caption, Kind: AnsiString): TW;
var X, Y: TW;
begin
  if (Name = '') or (dep_005FA828(Name) <> nil) then Result := nil
  else if dep_0040BE30(Kind, 'edit') then begin
    X := dep_00443050.dep_0044594C(Self);
    F304.dep_0089DD90(X);
    X.V6(Name);
    X.dep_0048FA58(dep_00492324);
    X.V26(Self);
    X.dep_0048B27C(16);
    X.dep_0048B2C8(dep_0048B538 - 32);
    if Caption = '' then X.F220.dep_0048BB64(Name) else X.F220.dep_0048BB64(Caption);
    X.dep_0048BB64('');
    X.dep_0048B2A0(F2F8 + 5 + X.F220.dep_004458DC + 5);
    F2F8 := X.F44 + X.F4C + 1;
    dep_00475C28(F2F8 + 40);
    Result := X;
  end else if dep_0040BE30(Kind, 'list') then begin
    X := dep_004644C8.dep_0046A944(Self);
    F304.dep_0089DD90(X);
    X.V6(Name);
    X.dep_0048FA58(dep_00492324);
    X.V26(Self);
    X.dep_0048B27C(16);
    X.dep_0048B2C8(dep_0048B538 - 32);
    Y := dep_004621F0.dep_00468020(Self);
    F304.dep_0089DD90(Y);
    Y.V26(Self);
    Y.dep_0048B27C(16);
    Y.dep_0048B2C8(dep_0048B538 - 32);
    if Caption = '' then Y.dep_0048BB64(Name) else Y.dep_0048BB64(Caption);
    X.dep_0048BB64('');
    Y.dep_0048B2A0(F2F8 + 5);
    X.dep_0048B2A0(Y.F44 + Y.F4C + 5);
    F2F8 := X.F44 + X.F4C + 1;
    dep_00475C28(F2F8 + 40);
    Result := X;
  end else if dep_0040BE30(Kind, 'check') then begin
    X := dep_00465994.dep_0046BDE0(Self);
    F304.dep_0089DD90(X);
    X.V6(Name);
    X.dep_0048FA58(dep_00492324);
    X.V26(Self);
    X.dep_0048B27C(16);
    X.dep_0048B2C8(dep_0048B538 - 32);
    if Caption = '' then X.dep_0048BB64(Name) else X.dep_0048BB64(Caption);
    X.dep_0048B2A0(F2F8 + 5);
    F2F8 := X.F44 + X.F4C + 1;
    dep_00475C28(F2F8 + 40);
    Result := X;
  end else Result := nil;
  F308 := Result;
end;
end.
