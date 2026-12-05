unit GB007682C4;

{ Round 133's views of the native targets that TXAIRegion's two script notifications call
  (game-template-bodies-133-20261123, GB007682C4/GB007683A4: identical apart from the region view TX), unchanged
  except: TX (the region) is now the real XAIRegion.TXAIRegion, and the two parameters that receive the region's
  script name strings are declared `const S: string` (the views had `P: Pointer`; the bodies pass the published
  string fields OnInclude/OnDeclude, RTTI 0x766550). }

interface

type
TPA = array of Pointer;
TQ = class(TObject)
  procedure dep_007059F0(const A: array of Pointer);
end;
TR = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TQ;
end;
TG = class(TObject)
  function dep_0070E9FC(const S: string): TR;
end;
TF = class(TObject)
  procedure dep_008638E0(const S: string);
end;
function dep_00705944: TG;

implementation

procedure TQ.dep_007059F0(const A: array of Pointer); begin end;
function TG.dep_0070E9FC(const S: string): TR; begin Result := nil; end;
procedure TF.dep_008638E0(const S: string); begin end;
function dep_00705944: TG; begin Result := nil; end;

end.
