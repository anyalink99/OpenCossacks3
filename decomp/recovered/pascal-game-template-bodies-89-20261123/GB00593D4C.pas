unit GB00593D4C;
interface
type
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Integer;
  procedure w0; virtual; abstract;
  procedure w1; virtual; abstract;
  procedure w2; virtual; abstract;
  procedure w3; virtual; abstract;
  procedure w4; virtual; abstract;
  procedure w5; virtual; abstract;
  procedure w6; virtual; abstract;
  procedure w7; virtual; abstract;
  procedure w8; virtual; abstract;
  procedure w9; virtual; abstract;
  procedure w10; virtual; abstract;
  procedure w11; virtual; abstract;
  procedure w12; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure sub_00593D4C(V: Integer);
end;
implementation
procedure TX.sub_00593D4C(V: Integer);
begin
  if V <> F30 then begin
    F30 := V;
    if F30 < 1 then F30 := 1;
    V34;
  end;
end;
end.
