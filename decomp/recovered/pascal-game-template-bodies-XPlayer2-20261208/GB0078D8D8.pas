unit GB0078D8D8;

{ Round 136's views of the native targets that TXProgressSection.sub_0078D8D8 calls
  (game-template-bodies-136-20261123, GB0078D8D8), unchanged except: TX (the section) is now the real
  XPlayer.TXProgressSection and TF14 (its owner) the real XPlayer.TXProgressPartition. }

interface

type
TT = class(TObject)
  procedure dep_007059F0(const A: array of Pointer);
end;
TL = class(TObject)
  Pad: array[4..$13] of Byte;
  F14: TT;
end;

implementation

procedure TT.dep_007059F0(const A: array of Pointer); begin end;

end.
