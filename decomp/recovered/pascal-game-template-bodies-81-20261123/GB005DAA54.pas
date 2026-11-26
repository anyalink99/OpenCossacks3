unit GB005DAA54;
//SYM TX.Create
//BINDS {"GB005DAA54.TP.Create": 4383680}
interface
type
TQ = class(TObject)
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
  procedure V29(P: TObject); virtual; abstract;
end;
TA = class(TObject) Pad0: array[0..$38-5] of Byte; F38: TQ; end;
TX = class;
TDA = class(TA) constructor dep_004CFB8C(X: TX); end;
TDAC = class of TDA;
TB = class(TObject) end;
TDB = class(TB) constructor dep_005DB2DC(Q: TQ; X: TX); end;
TDBC = class of TDB;
TP = class(TObject) constructor Create(AOwner: TObject); end;
TX = class(TP)
  Pad0: array[0..$30-5] of Byte;
  F30: TA;
  F34: TB;
  procedure dep_005DAB0C;
  constructor Create(AOwner: TObject);
end;
var
  dep_004C86F8: TDAC;
  dep_005DA018: TDBC;
implementation
constructor TDA.dep_004CFB8C(X: TX); begin end;
constructor TDB.dep_005DB2DC(Q: TQ; X: TX); begin end;
constructor TP.Create(AOwner: TObject); begin end;
procedure TX.dep_005DAB0C; begin end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F30 := dep_004C86F8.dep_004CFB8C(Self);
  dep_005DAB0C;
  F34 := dep_005DA018.dep_005DB2DC(F30.F38, Self);
  F30.F38.V29(F34);
end;
end.
