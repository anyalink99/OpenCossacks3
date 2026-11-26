unit GB0080BFCC;
interface
type
TIt = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: AnsiString;
  F10: TObject;
end;
TM = class(TObject)
  procedure dep_004EF2AC(V: Integer);
end;
TR = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TM;
  Pad1: array[0..$AC-$A4-1] of Byte;
  FAC: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(O: TObject); virtual;
  procedure dep_0080B0CC;
end;
TP = class(TObject)
  procedure V00; virtual; procedure V01; virtual; procedure V02; virtual; procedure V03; virtual;
  procedure V04; virtual; procedure V05; virtual; procedure V06; virtual; procedure V07; virtual;
  procedure V08; virtual; procedure V09; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25; virtual; procedure V26; virtual;
  function V27(C: TClass): TR; virtual;
end;
TQ = class(TObject)
  Pad0: array[0..$38-$4-1] of Byte;
  F38: Integer;
end;
TV0080BFCC = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: TQ;
  F20: Integer;
  function dep_00425DDC: Byte;
  function dep_00425DE4(I: Integer): TIt;
  function sub_0080BFCC(P: TP; S: AnsiString): TR;
end;
var dep_0080973C: TClass;
function dep_0040BD8C(const A, B: AnsiString): Integer;
implementation
function dep_0040BD8C(const A, B: AnsiString): Integer; begin Result := 0; end;
procedure TM.dep_004EF2AC(V: Integer); begin end;
procedure TR.V0; begin end; procedure TR.V1; begin end; procedure TR.V2(O: TObject); begin end;
procedure TR.dep_0080B0CC; begin end;
procedure TP.V00; begin end; procedure TP.V01; begin end; procedure TP.V02; begin end; procedure TP.V03; begin end;
procedure TP.V04; begin end; procedure TP.V05; begin end; procedure TP.V06; begin end; procedure TP.V07; begin end;
procedure TP.V08; begin end; procedure TP.V09; begin end; procedure TP.V10; begin end; procedure TP.V11; begin end;
procedure TP.V12; begin end; procedure TP.V13; begin end; procedure TP.V14; begin end; procedure TP.V15; begin end;
procedure TP.V16; begin end; procedure TP.V17; begin end; procedure TP.V18; begin end; procedure TP.V19; begin end;
procedure TP.V20; begin end; procedure TP.V21; begin end; procedure TP.V22; begin end; procedure TP.V23; begin end;
procedure TP.V24; begin end; procedure TP.V25; begin end; procedure TP.V26; begin end;
function TP.V27(C: TClass): TR; begin Result := nil; end;
function TV0080BFCC.dep_00425DDC: Byte; begin Result := 0; end;
function TV0080BFCC.dep_00425DE4(I: Integer): TIt; begin Result := nil; end;
function TV0080BFCC.sub_0080BFCC(P: TP; S: AnsiString): TR;
var B: Byte;
begin
  Result := nil;
  if P <> nil then
  begin
    Result := P.V27(dep_0080973C);
    if Result <> nil then
    begin
      Result.FA0.dep_004EF2AC(F1C.F38);
      Result.FAC := F20;
      for B := 0 to dep_00425DDC - 1 do
        if dep_0040BD8C(dep_00425DE4(B).FC, S) = 0 then
        begin
          Result.V2(dep_00425DE4(B).F10);
          Result.dep_0080B0CC;
          Break;
        end;
    end;
  end;
end;
end.
