unit GC0041494C;
interface
type
  TCPU = packed record
    Pad: array[0..15] of Byte;
    W10: Word;
    Pad2: Word;
    Features: set of 0..15;
  end;
var
  dep_008FF9C4: TCPU;
implementation
end.
