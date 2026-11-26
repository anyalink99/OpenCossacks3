unit GB007CFA24;
//SYM TX.sub_007CFA24
interface
type
TX = class;
TOb = class(TObject) end;
TDO = class(TOb) constructor dep_0082BA04(A: TX); end;
TDOC = class of TDO;
TF = class(TObject) Pad0: array[0..$70-5] of Byte; F70: TOb; end;
TX = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TF;
  Pad1: array[0..3] of Byte;
  FA0: Boolean;
  Pad2: array[0..$198-$A1-1] of Byte;
  F198: TOb;
  F19C: Boolean;
  procedure sub_007CFA24(B: Boolean);
end;
var
  dep_0082B9A4: TDOC;
implementation
constructor TDO.dep_0082BA04(A: TX); begin end;
procedure TX.sub_007CFA24(B: Boolean);
begin
  if FA0 and (B <> F19C) then begin
    if F19C then begin
      F198.Free;
      F198 := nil;
      F98.F70 := nil;
    end else begin
      if F198 = nil then
        F198 := dep_0082B9A4.dep_0082BA04(Self);
      F98.F70 := F198;
    end;
    F19C := B;
  end;
end;
end.
