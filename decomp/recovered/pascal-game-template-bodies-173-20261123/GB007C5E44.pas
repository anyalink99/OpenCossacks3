unit GB007C5E44;
interface
type
TR = record A, B, C: Integer; end;
TQ = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  F10: Integer;
  F14: Integer;
  F18: TR;
end;
TX = class;
TC = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Integer;
  Pad1: array[0..$3C-$30-1] of Byte;
  F3C: Integer;
  procedure dep_007D5CF4(B: Single);
  destructor Destroy; override;
end;
TD007D2B88 = class(TC) constructor dep_007D2B88(X: TX); end;
TD007D2B88C = class of TD007D2B88;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad1: array[0..$CC-$A1-1] of Byte;
  FCC: TC;
  procedure dep_007CC138(const R: TR);
  procedure sub_007C5E44(P: TQ);
end;
var
  dep_008FA5D8: TC;
  dep_007D07F0: TD007D2B88C;
implementation
procedure TC.dep_007D5CF4(B: Single); begin end;
destructor TC.Destroy; begin end;
constructor TD007D2B88.dep_007D2B88(X: TX); begin end;
procedure TX.dep_007CC138(const R: TR); begin end;
procedure TX.sub_007C5E44(P: TQ);
var O: TObject;
begin
  if FA0 then begin
    if FCC = dep_008FA5D8 then
      FCC := dep_007D07F0.dep_007D2B88(Self);
    FCC.F2C := P.F10;
    FCC.dep_007D5CF4(P.FC);
    FCC.F3C := P.F14;
    dep_007CC138(P.F18);
  end else begin
    if FCC <> dep_008FA5D8 then begin
      FCC.Destroy;
      FCC := dep_008FA5D8;
    end;
  end;
end;
end.
