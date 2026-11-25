unit GB00850420;
interface
type
TA0 = class(TObject)
  procedure dep_004EF2AC(V: Integer);
  procedure dep_004EF2C0(V: Integer);
end;
TA4 = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TA0;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure Assign(Src: TA4); virtual; abstract;
end;
{$A1}
TR = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: Byte;
  Pad1: array[0..$A4-$A1-1] of Byte;
  FA4: TA4;
  Pad2: array[0..$E8-$A8-1] of Byte;
  FE8: Integer;
  FEC: Integer;
  FF0: AnsiString;
  Pad3: array[0..$F8-$F4-1] of Byte;
  FF8: Integer;
  procedure dep_0084F4F8;
  procedure dep_0084F740(V: Integer);
  procedure dep_0084F710(V: Integer);
  procedure dep_0084F628(V: Integer);
  procedure dep_0084F640(V: Integer);
end;
TD0084F2C4 = class(TObject)
  constructor dep_0084F2C4(AOwner: TObject);
end;
TD0084F2C4C = class of TD0084F2C4;
T3B0 = class(TObject)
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
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  procedure V23; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V25; virtual; abstract;
  procedure V26; virtual; abstract;
  procedure V27; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V29(R: TR); virtual; abstract;
end;
TL = class(TObject)
  procedure dep_00424BA4(R: TR);
end;
TArr = array of TR;
TLArr = array of TL;
TX = class(TObject)
  F4: Integer;
  F8: array[0..112] of TArr;
  F1CC: array[0..120] of TLArr;
  F3B0: T3B0;
  Pad0: array[0..$3CC-$3B4-1] of Byte;
  F3CC: array[0..63] of Byte;
  function sub_00850420(const Name: AnsiString; Idx: Byte; P8: Integer): TR;
end;
{$A8}
var dep_0084E2BC: TD0084F2C4C;
var dep_008FBD00: Integer;
function dep_004A3830(A, B: Integer): Boolean;
function dep_0084F088(const S: AnsiString): ShortInt;
implementation
procedure TA0.dep_004EF2AC(V: Integer); begin end;
procedure TA0.dep_004EF2C0(V: Integer); begin end;
procedure TR.dep_0084F4F8; begin end;
procedure TR.dep_0084F740(V: Integer); begin end;
procedure TR.dep_0084F710(V: Integer); begin end;
procedure TR.dep_0084F628(V: Integer); begin end;
procedure TR.dep_0084F640(V: Integer); begin end;
constructor TD0084F2C4.dep_0084F2C4(AOwner: TObject); begin end;
procedure TL.dep_00424BA4(R: TR); begin end;
function dep_004A3830(A, B: Integer): Boolean; begin end;
function dep_0084F088(const S: AnsiString): ShortInt; begin end;
function TX.sub_00850420(const Name: AnsiString; Idx: Byte; P8: Integer): TR;
var K: Integer;
begin
  Result := nil;
  if not dep_004A3830(P8, dep_008FBD00) then
  begin
    K := dep_0084F088(Name);
    if K >= 0 then
      if F3CC[K] <> 0 then
      begin
        Idx := Idx mod F3CC[K];
        if F3CC[K] > Idx then
        begin
          Result := TR(dep_0084E2BC.dep_0084F2C4(F3B0));
          F3B0.V29(Result);
          if (Length(F8[K]) > Idx) and (F8[K][Idx] <> nil) and (F8[K][Idx].FA4 <> nil) then
          begin
            Result.dep_0084F4F8;
            Result.FA4.Assign(F8[K][Idx].FA4);
            Result.dep_0084F740(F8[K][Idx].FEC);
            Result.dep_0084F710(F8[K][Idx].FE8);
          end;
          Result.FA0 := F8[K][Idx].FA0;
          Result.dep_0084F628(F8[K][Idx].FF8);
          Result.FF0 := Name;
          Result.dep_0084F640(P8);
          Result.FA4.FA0.dep_004EF2AC(Result.FEC);
          Result.FA4.FA0.dep_004EF2C0(Result.FE8);
          F1CC[K][Idx].dep_00424BA4(Result);
        end;
      end;
  end;
end;
end.
