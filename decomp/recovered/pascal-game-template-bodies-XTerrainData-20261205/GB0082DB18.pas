unit GB0082DB18;

{ Companion of the XTerrainData revision (wave 13, TERRAIN): the borrowed class views of round 118's accepted unit
  GB0082DB18 (game-template-bodies-118-20261123), unchanged, for the body XTerrainData.sub_0082DB18 that moved into
  the real unit XTerrainData. The views are classes, so they stay outside XTerrainData (every class of a unit takes
  one of its anonymous type numbers). The terrain set view TS is not repeated: the body's second parameter is the real
  TXTerrainSet of XTerrainData, whose two static methods are the same boundaries 0x82E3DC and 0x82E2F4. The first
  parameter is the material library view TOb (the template's TX had the same layout: the materials collection at
  34). The dep_<VA> methods are the boundaries of the installed native bodies (targets.json, as in round 118). }

interface

type
TE = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Byte;
end;
PPtrs = ^TPtrs;
TPtrs = array[0..100000] of Pointer;
TQ = class(TObject)
  F4: Integer;
  F8: PPtrs;
  FC: Integer;
end;
TF = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: string;
  procedure dep_004F0798(const S: string);
end;
TM = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004F0BE4(I: Integer): TF;
  procedure dep_004F0BDC(I: Integer; F: TF);
  procedure dep_00425D38;
end;
TSL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Get(I: Integer): string; virtual;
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
  function Add(const S: string): Integer; virtual;
  constructor dep_00404544;
end;
TSLC = class of TSL;
TIL = class(TObject)
  F4: Integer;
  F8: Integer;
  constructor dep_004AA4E4;
  procedure dep_004AA56C(I: Integer);
  function dep_004AA618(I: Integer): Integer;
end;
TILC = class of TIL;
TOb = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TM;
  constructor dep_004F0DF4(X: TObject);
  procedure dep_004F0ED4(M: TM);
end;
TObC = class of TOb;

implementation

procedure TF.dep_004F0798(const S: string); begin end;
function TM.dep_00425DDC: Integer; begin Result := 0; end;
function TM.dep_004F0BE4(I: Integer): TF; begin Result := nil; end;
procedure TM.dep_004F0BDC(I: Integer; F: TF); begin end;
procedure TM.dep_00425D38; begin end;
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
procedure TSL.V4; begin end;
procedure TSL.V5; begin end;
procedure TSL.V6; begin end;
procedure TSL.V7; begin end;
procedure TSL.V8; begin end;
procedure TSL.V9; begin end;
procedure TSL.V10; begin end;
procedure TSL.V11; begin end;
procedure TSL.V12; begin end;
procedure TSL.V13; begin end;
function TSL.Get(I: Integer): string; begin Result := ''; end;
function TSL.Add(const S: string): Integer; begin Result := 0; end;
constructor TSL.dep_00404544; begin end;
constructor TIL.dep_004AA4E4; begin end;
procedure TIL.dep_004AA56C(I: Integer); begin end;
function TIL.dep_004AA618(I: Integer): Integer; begin Result := 0; end;
constructor TOb.dep_004F0DF4(X: TObject); begin end;
procedure TOb.dep_004F0ED4(M: TM); begin end;

end.
