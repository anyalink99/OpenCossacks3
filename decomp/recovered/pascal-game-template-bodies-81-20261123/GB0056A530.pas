unit GB0056A530;
//sym TX.sub_0056A530
interface
type
TR = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: Integer;
end;
TA = class(TObject)
  Pad0: array[0..$EC-5] of Byte;
  FEC: Byte;
  Pad1: array[0..$144-$ED-1] of Byte;
  F144: TObject;
  function dep_005657B0(A, B: Integer): TObject;
  function dep_00565958(A, B: Integer): TR;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA;
  FA4: Integer;
  FA8: Integer;
  function sub_0056A530: Integer;
end;
function dep_004FB0C0(O: TObject): Integer;
function dep_004F8010(O: TObject): Integer;
implementation
function dep_004FB0C0(O: TObject): Integer; begin Result := 0; end;
function dep_004F8010(O: TObject): Integer; begin Result := 0; end;
function TA.dep_005657B0(A, B: Integer): TObject; begin Result := nil; end;
function TA.dep_00565958(A, B: Integer): TR; begin Result := nil; end;
function TX.sub_0056A530: Integer;
var L: TA;
begin
  L := FA0;
  case L.FEC of
    0: Result := dep_004FB0C0(L.dep_005657B0(FA4, FA8)) * FA0.dep_00565958(FA4, FA8).F68;
    3: Result := dep_004F8010(L.F144);
    2: Result := 0;
  else
    Result := 0;
  end;
end;
end.
