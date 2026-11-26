unit GB006152D8;
{$G+}
interface
uses GC006152D8;
type
TB = class(TObject)
  F4: Integer;
  F8: TObject;
  Pad0: array[0..$38-$C-1] of Byte;
  F38: Integer;
  Pad1: array[0..$44-$3C-1] of Byte;
  F44: Integer;
end;
TQ = class(TObject)
  function dep_00425A7C: Integer;
end;
TH = class(TObject)
  function dep_005A1F74(P: Integer): TQ;
end;
TG = class(TObject)
  Pad0: array[0..$21C-5] of Byte;
  F21C: TH;
  function dep_007744CC(P: Integer): TB;
end;
TW = class(TObject)
  Pad0: array[0..$2BC-5] of Byte;
  F2BC: TG;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Boolean;
  Pad1: array[0..$14-$D-1] of Byte;
  F14: Integer;
  F18: Integer;
  function dep_006150DC: TB;
  function dep_004CC5C8: TObject;
  procedure dep_00615DE0(A: Integer);
  function sub_006152D8(P: Integer): TB;
end;
function dep_00710248(O: TObject): TW;
implementation
function TQ.dep_00425A7C: Integer; begin Result := 0; end;
function TH.dep_005A1F74(P: Integer): TQ; begin Result := nil; end;
function TG.dep_007744CC(P: Integer): TB; begin Result := nil; end;
function TX.dep_006150DC: TB; begin Result := nil; end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TX.dep_00615DE0(A: Integer); begin end;
function dep_00710248(O: TObject): TW; begin Result := nil; end;
function TX.sub_006152D8(P: Integer): TB;
var G: TObject;
begin
  G := dep_00710248(dep_008FA508).F2BC;
  Result := dep_006150DC;
  if Result = nil then begin
    Result := TG(G).dep_007744CC(P);
    if Result <> nil then begin
      F14 := Result.F38;
      F18 := Result.F44;
      Result.F8 := dep_004CC5C8;
      FC := True;
      dep_00615DE0(0);
    end;
  end else begin
    G := TG(G).F21C.dep_005A1F74(P);
    if G <> nil then begin
      P := TQ(G).dep_00425A7C;
      F14 := P;
      Result.F38 := P;
    end;
  end;
end;
end.
