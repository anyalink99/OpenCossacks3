unit GB007CF89C;
//sym TX.sub_007CF89C
interface
type
TC = class(TObject)
  procedure dep_007D2E38(O: TC);
  destructor Destroy; override;
end;
TD007D2B88 = class(TC) constructor dep_007D2B88(AOwner: TObject); end;
TD007D2B88C = class of TD007D2B88;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TX;
  Pad1: array[0..$A0-$5C-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..$CC-$A1-1] of Byte;
  FCC: TC;
  procedure sub_007CF89C;
end;
var dep_008FA5D8: TC; dep_007D07F0: TD007D2B88C;
implementation
procedure TC.dep_007D2E38(O: TC); begin end;
destructor TC.Destroy; begin end;
constructor TD007D2B88.dep_007D2B88(AOwner: TObject); begin end;
procedure TX.sub_007CF89C;
begin
  if not FA0 then
    if F58.FCC <> dep_008FA5D8 then begin
      if FCC = dep_008FA5D8 then
        FCC := dep_007D07F0.dep_007D2B88(Self);
      FCC.dep_007D2E38(F58.FCC);
    end else if FCC <> dep_008FA5D8 then begin
      FCC.Destroy;
      FCC := dep_008FA5D8;
    end;
end;
end.
