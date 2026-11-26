unit GB005F5AE4;
interface
type
TC = class(TObject)
  procedure w0; virtual; abstract;
  procedure w1; virtual; abstract;
  procedure w2; virtual; abstract;
  procedure w3; virtual; abstract;
  procedure w4; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure dep_0053E550;
end;
TX = class(TObject)
  Pad0: array[0..$270-5] of Byte;
  F270: TC;
  Pad1: array[0..$2B4-$274-1] of Byte;
  F2B4: Boolean;
  procedure sub_005F5AE4;
end;
implementation
procedure TC.dep_0053E550; begin end;
procedure TX.sub_005F5AE4;
begin
  if F2B4 then begin F270.dep_0053E550; Exit; end
  else F270.V14;
end;
end.
