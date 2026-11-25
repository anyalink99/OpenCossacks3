unit GB007393A8;
{$G+}
interface
uses GC007393A8;
type
TEv = procedure(Sender: TObject) of object;
TD008958C4 = class(TObject)
  constructor dep_008958C4(P: TObject);
end;
TD008958C4C = class of TD008958C4;
TD007D719C = class(TObject)
  constructor dep_007D719C(A, B: Integer);
end;
TD007D719CC = class of TD007D719C;
TD0080C46C = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
  procedure dep_0080C9E4(O: TObject);
  procedure dep_0080C9D8(O: TObject);
  constructor dep_0080C46C;
end;
TD0080C46CC = class of TD0080C46C;
TD00851F18 = class(TObject)
  procedure dep_00851D44(O: TObject);
  procedure dep_0085224C(Sender: TObject);
  constructor dep_00851F18;
end;
TD00851F18C = class of TD00851F18;
TD005765D4 = class(TObject)
  constructor dep_005765D4;
end;
TD005765D4C = class of TD005765D4;
TD0073B828 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TObject;
  FC: TObject;
  constructor dep_0073B828;
end;
TD0073B828C = class of TD0073B828;
TD005D5F58 = class(TObject)
  procedure dep_005D5FD4(O: TObject);
  procedure dep_005D5FFC(O: TObject);
  constructor dep_005D5F58;
end;
TD005D5F58C = class of TD005D5F58;
TD00860FDC = class(TObject)
  procedure dep_00860F88(O: TObject);
  procedure dep_00860F78(I: Integer);
  procedure dep_00860F7C(O: TObject);
  constructor dep_00860FDC(O: TObject);
end;
TD00860FDCC = class of TD00860FDC;
TD00769058 = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
  Pad1: array[0..2] of Byte;
  F34: TObject;
  Pad2: array[0..3] of Byte;
  F3C: TObject;
  procedure dep_0076902C(O: TObject);
  procedure dep_007692DC(O: TObject);
  constructor dep_00769058(O: TObject);
end;
TD00769058C = class of TD00769058;
TD0059980C = class(TObject)
  procedure dep_00599904(O: TObject);
  procedure dep_00599900(I: Integer);
  procedure dep_0059988C(O: TObject);
  procedure dep_00599888(O: TObject);
  constructor dep_0059980C;
end;
TD0059980CC = class of TD0059980C;
TD00836070 = class(TObject)
  F4: TObject;
  procedure dep_00836364(O: TObject);
  constructor dep_00836070;
end;
TD00836070C = class of TD00836070;
TX1 = class(TObject)
  procedure dep_007775DC(O: TObject);
  procedure dep_007775EC(O: TObject);
end;
TC4 = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: TObject;
end;
TE4 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TObject;
end;
TGM = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: TObject;
  Pad1: array[0..$C4-$B4-1] of Byte;
  FC4: TC4;
  Pad2: array[0..$D8-$C8-1] of Byte;
  FD8: TX1;
  Pad3: array[0..$E4-$DC-1] of Byte;
  FE4: TE4;
  Pad4: array[0..$148-$E8-1] of Byte;
  F148: TObject;
end;
TBE = class(TObject)
  procedure dep_00822BF8;
  procedure dep_0082167C(A, B, C, D: Single);
end;
TCC0 = class(TObject)
  Pad0: array[0..$160-5] of Byte;
  F160: TEv;
  Pad1: array[0..$17C-$168-1] of Byte;
  F17C: TObject;
end;
TBF = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TCC0;
  Pad1: array[0..$E0-$D0-1] of Byte;
  FE0: TObject;
  procedure dep_0080CF5C(A, B: Integer);
  procedure dep_0080CFCC(I: Integer);
end;
TCC = class(TObject)
  Pad0: array[0..$104-5] of Byte;
  F104, F108: Integer;
  Pad1: array[0..$11C-$10C-1] of Byte;
  F11C: TObject;
end;
T5C = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TObject;
end;
TC20 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
  function dep_0074D380: TObject;
  function dep_0074D364: TObject;
end;
TC28 = class(TObject)
  procedure dep_0083456C(O: TObject);
end;
T238 = class(TObject)
  Pad0: array[0..$178-5] of Byte;
  F178: TEv;
end;
T58 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
end;
T4C = class(TObject)
  function dep_0056A8F8: T58;
end;
TGame = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: T4C;
  Pad1: array[0..$60-$50-1] of Byte;
  F60: TObject;
  Pad2: array[0..$70-$64-1] of Byte;
  F70: TObject;
  function dep_00710238: T238;
  function dep_00710218: TObject;
end;
TXMap = class(TObject)
  F4: TD007D719C;
  F8, FC: Integer;
  F10: TGame;
  F14: Byte;
  Pad0: array[0..2] of Byte;
  F18: Integer;
  F1C: Single;
  F20: TD0080C46C;
  F24: TD0073B828;
  F28: TD00851F18;
  F2C: TD005765D4;
  F30: TD005D5F58;
  F34: TD00860FDC;
  F38: TD00769058;
  F3C: TD0059980C;
  F40: TD00836070;
  F44, F48, F4C, F50: AnsiString;
  F54, F55, F56: Boolean;
  Pad1: Byte;
  F58: T58;
  F5C, F60: Single;
  Pad2: array[0..$88-$64-1] of Byte;
  F88: TD008958C4;
  F8C, F8D: Boolean;
  procedure dep_0073A814;
  function dep_00739BD8: TGM;
  function dep_00739BE4: TBE;
  function dep_00739BF8: TBF;
  function dep_00739C0C: TCC;
  function dep_00739C20: TC20;
  function dep_00739C28: TC28;
  procedure dep_007390F0(Sender: TObject);
  constructor Create(AOwner: TGame);
end;
var
  dep_00894DBC: TD008958C4C;
  dep_007D70BC: TD007D719CC;
  dep_00809DA4: TD0080C46CC;
  dep_008519F4: TD00851F18C;
  dep_00574714: TD005765D4C;
  dep_0073AA40: TD0073B828C;
  dep_005D16FC: TD005D5F58C;
  dep_0085FC9C: TD00860FDCC;
  dep_00766A8C: TD00769058C;
  dep_0059788C: TD0059980CC;
  dep_00833484: TD00836070C;

implementation
constructor TD008958C4.dep_008958C4(P: TObject); begin end;
constructor TD007D719C.dep_007D719C(A, B: Integer); begin end;
constructor TD0080C46C.dep_0080C46C; begin end;
procedure TD0080C46C.dep_0080C9E4(O: TObject); begin end;
procedure TD0080C46C.dep_0080C9D8(O: TObject); begin end;
constructor TD00851F18.dep_00851F18; begin end;
procedure TD00851F18.dep_00851D44(O: TObject); begin end;
procedure TD00851F18.dep_0085224C(Sender: TObject); begin end;
constructor TD005765D4.dep_005765D4; begin end;
constructor TD0073B828.dep_0073B828; begin end;
constructor TD005D5F58.dep_005D5F58; begin end;
procedure TD005D5F58.dep_005D5FD4(O: TObject); begin end;
procedure TD005D5F58.dep_005D5FFC(O: TObject); begin end;
constructor TD00860FDC.dep_00860FDC(O: TObject); begin end;
procedure TD00860FDC.dep_00860F88(O: TObject); begin end;
procedure TD00860FDC.dep_00860F78(I: Integer); begin end;
procedure TD00860FDC.dep_00860F7C(O: TObject); begin end;
constructor TD00769058.dep_00769058(O: TObject); begin end;
procedure TD00769058.dep_0076902C(O: TObject); begin end;
procedure TD00769058.dep_007692DC(O: TObject); begin end;
constructor TD0059980C.dep_0059980C; begin end;
procedure TD0059980C.dep_00599904(O: TObject); begin end;
procedure TD0059980C.dep_00599900(I: Integer); begin end;
procedure TD0059980C.dep_0059988C(O: TObject); begin end;
procedure TD0059980C.dep_00599888(O: TObject); begin end;
constructor TD00836070.dep_00836070; begin end;
procedure TD00836070.dep_00836364(O: TObject); begin end;
procedure TX1.dep_007775DC(O: TObject); begin end;
procedure TX1.dep_007775EC(O: TObject); begin end;
procedure TBE.dep_00822BF8; begin end;
procedure TBE.dep_0082167C(A, B, C, D: Single); begin end;
procedure TBF.dep_0080CF5C(A, B: Integer); begin end;
procedure TBF.dep_0080CFCC(I: Integer); begin end;
function TC20.dep_0074D380: TObject; begin Result := nil; end;
function TC20.dep_0074D364: TObject; begin Result := nil; end;
procedure TC28.dep_0083456C(O: TObject); begin end;
function T4C.dep_0056A8F8: T58; begin Result := nil; end;
function TGame.dep_00710238: T238; begin Result := nil; end;
function TGame.dep_00710218: TObject; begin Result := nil; end;
procedure TXMap.dep_0073A814; begin end;
function TXMap.dep_00739BD8: TGM; begin Result := nil; end;
function TXMap.dep_00739BE4: TBE; begin Result := nil; end;
function TXMap.dep_00739BF8: TBF; begin Result := nil; end;
function TXMap.dep_00739C0C: TCC; begin Result := nil; end;
function TXMap.dep_00739C20: TC20; begin Result := nil; end;
function TXMap.dep_00739C28: TC28; begin Result := nil; end;
procedure TXMap.dep_007390F0(Sender: TObject); begin end;
constructor TXMap.Create(AOwner: TGame);
begin
  dep_0073A814;
  F88 := dep_00894DBC.dep_008958C4(nil);
  F8C := True;
  F8D := True;
  F5C := 0;
  F60 := 0;
  F10 := AOwner;
  F8 := 1;
  FC := 1;
  F14 := 4;
  F1C := dep_008FA500;
  F4 := dep_007D70BC.dep_007D719C(FC * F14, F8 * F14);
  dep_00739BD8.FD8.dep_007775DC(F4);
  dep_00739BD8.FD8.dep_007775EC(Self);
  F20 := dep_00809DA4.dep_0080C46C;
  F28 := dep_008519F4.dep_00851F18;
  F28.dep_00851D44(Self);
  F2C := dep_00574714.dep_005765D4;
  F10.dep_00710238.F178 := F28.dep_0085224C;
  F24 := dep_0073AA40.dep_0073B828;
  F24.F8 := dep_00739BE4;
  F24.FC := F28;
  F30 := dep_005D16FC.dep_005D5F58;
  F30.dep_005D5FD4(dep_00739BD8.F148);
  F30.dep_005D5FFC(dep_00739BD8.FC4.F190);
  F34 := dep_0085FC9C.dep_00860FDC(F10);
  F34.dep_00860F88(F10.F70);
  F34.dep_00860F78(0);
  F34.dep_00860F7C(F10.dep_00710218);
  F38 := dep_00766A8C.dep_00769058(F10);
  F38.dep_0076902C(F10.F70);
  F38.F30 := False;
  F38.F3C := F10.F60;
  F38.dep_007692DC(F10.dep_00710238);
  dep_00739BD8.FE4.FA0 := F38.F34;
  F3C := dep_0059788C.dep_0059980C;
  F3C.dep_00599904(F10.F70);
  F3C.dep_00599900(0);
  F3C.dep_0059988C(F10.dep_00710218);
  F3C.dep_00599888(dep_00739C0C.F11C);
  if dep_00739BE4 <> nil then
  begin
    dep_00739BE4.dep_00822BF8;
    dep_00739BE4.dep_0082167C(F8, FC, F1C, F1C);
  end;
  if dep_00739BF8 <> nil then
  begin
    dep_00739BF8.dep_0080CF5C(F8, FC);
    dep_00739BF8.dep_0080CFCC(0);
    if dep_00739C20 <> nil then dep_00739C20.F5C.F20 := dep_00739BF8.FCC;
    dep_00739BF8.FE0 := F28;
    dep_00739BF8.FCC.F160 := dep_007390F0;
    dep_00739BF8.FCC.F17C := F2C;
  end;
  if dep_00739C0C <> nil then
  begin
    dep_00739C0C.F104 := F8;
    dep_00739C0C.F108 := FC;
  end;
  F18 := 0;
  F20.dep_0080C9E4(dep_00739BD8.FB0);
  F20.F10 := Self;
  if dep_00739C20 <> nil then F20.dep_0080C9D8(dep_00739C20.F5C);
  if (dep_00739C28 <> nil) and (dep_00739C20 <> nil) then
    dep_00739C28.dep_0083456C(dep_00739C20.dep_0074D380);
  F40 := dep_00833484.dep_00836070;
  if dep_00739C20 <> nil then F40.dep_00836364(dep_00739C20.dep_0074D364);
  F40.F4 := F10;
  F58 := F10.F4C.dep_0056A8F8;
  F58.F10 := Self;
  F44 := '';
  F48 := '';
  F4C := '';
  F50 := '';
  F54 := True;
  F56 := True;
  F55 := True;
end;
end.
