unit GB005764F0;
interface
type
TV4 = record A, B, C, D: Integer; end;
TA = record X, Y: Integer; end;
TM = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TV4;
end;
TN2 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18, F1C, F20, F24: TM;
end;
TN = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TN2;
  function dep_004EF108: TN2;
end;
TC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TN;
  procedure dep_004F025C(const P: TA);
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TC;
  F20, F30, F40, F50, F60, F70, F80, F90: TV4;
  FA0: Boolean;

  procedure sub_005764F0(const P: TA);
end;
implementation
function TN.dep_004EF108: TN2; begin Result := nil; end;
procedure TC.dep_004F025C(const P: TA); begin end;
procedure dep_004AFCD4; begin end;
procedure TX.sub_005764F0(const P: TA);
begin
  dep_004AFCD4;
  F1C.dep_004F025C(P);
  if FA0 then
    with F1C.F18 do begin
      with F18 do begin
        F18.F18 := Self.F20;
        F1C.F18 := Self.F30;
        F24.F18 := Self.F40;
        F20.F18 := Self.F50;
      end;
      dep_004EF108.F18.F18 := Self.F60;
      dep_004EF108.F1C.F18 := Self.F70;
      dep_004EF108.F24.F18 := Self.F80;
      dep_004EF108.F20.F18 := Self.F90;
    end;
end;
end.
