unit GB00567BC0;
interface
type
TS8 = set of 0..7;
TC = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: Integer;
  function dep_00425DDC: Integer;
end;
TL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure Add(X: TObject); virtual;
end;
TE = class(TObject)
  procedure dep_004EF2AC(X: TObject);
end;
TA = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TE;
  Pad1: array[0..$17C-$A4-1] of Byte;
  F17C: Integer;
  Pad2: array[0..$1C0-$180-1] of Byte;
  F1C0: TObject;
  constructor dep_00562AC8(AOwner: TObject);
end;
TAC = class of TA;
TP = class(TObject)
  constructor Create(Collection: TC);
end;
TV00567BC0 = class(TP)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TA;
  F10: AnsiString;
  F14: TS8;
  F15: Boolean;
  Pad1: array[0..$18-$16-1] of Byte;
  F18: AnsiString;
  F1C: Integer;
  procedure dep_00567BA8(const S: AnsiString);
  function dep_00567AF8: TL;
  constructor Create(Collection: TC);
end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
var dep_005603CC: TAC;
implementation
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
procedure TL.V5; begin end;
procedure TL.V6; begin end;
procedure TL.V7; begin end;
procedure TL.V8; begin end;
procedure TL.V9; begin end;
procedure TL.V10; begin end;
procedure TL.V11; begin end;
procedure TL.V12; begin end;
procedure TL.V13; begin end;
procedure TL.V14; begin end;
procedure TL.V15; begin end;
procedure TL.V16; begin end;
procedure TL.V17; begin end;
procedure TL.V18; begin end;
procedure TL.V19; begin end;
procedure TL.V20; begin end;
procedure TL.V21; begin end;
procedure TL.V22; begin end;
procedure TL.V23; begin end;
procedure TL.V24; begin end;
procedure TL.V25; begin end;
procedure TL.V26; begin end;
procedure TL.V27; begin end;
procedure TL.V28; begin end;
procedure TL.Add(X: TObject); begin end;
function TC.dep_00425DDC: Integer; begin Result := 0; end;
procedure TE.dep_004EF2AC(X: TObject); begin end;
constructor TA.dep_00562AC8(AOwner: TObject); begin end;
constructor TP.Create(Collection: TC); begin end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
procedure TV00567BC0.dep_00567BA8(const S: AnsiString); begin end;
function TV00567BC0.dep_00567AF8: TL; begin Result := nil; end;
constructor TV00567BC0.Create(Collection: TC);
begin
  inherited Create(Collection);
  F15 := False;
  F10 := '';
  F14 := [];
  FC := dep_005603CC.dep_00562AC8(nil);
  FC.F1C0 := Self;
  FC.FA0.dep_004EF2AC(nil);
  FC.F17C := Integer(Collection.F20) * 1;
  dep_00567BA8(dep_0040DDF8('LibActor%d', [Collection.dep_00425DDC]));
  F18 := '';
  F1C := 0;
  if dep_00567AF8 <> nil then
    dep_00567AF8.Add(FC);
end;
end.
