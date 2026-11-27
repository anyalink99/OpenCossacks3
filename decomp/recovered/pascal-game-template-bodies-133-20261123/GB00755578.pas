unit GB00755578;
interface
type
TT2 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  G18: TObject;
end;
TU = class(TObject)
  function dep_005DF3A8(B: Byte): AnsiString;
end;
TV = class(TObject)
  function dep_005DF5E4(X: TObject): TU;
end;
TT = class(TObject)
  function dep_0082E2F4(P: Integer): TT2;
  function dep_0082E438(const S: AnsiString): Integer;
end;
TS = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  S18: Byte;
  function dep_00576DFC(B: Byte): TT;
end;
TR = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  R18: TS;
end;
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  Q18: TR;
  Q1C: TV;
end;
type
TP = class(TObject)
  F4: TQ;
  Pad0: array[0..$84-9] of Byte;
  F84: Byte;
  procedure Outer;
end;
implementation
function TU.dep_005DF3A8(B: Byte): AnsiString; begin end;
function TV.dep_005DF5E4(X: TObject): TU; begin Result := nil; end;
function TT.dep_0082E2F4(P: Integer): TT2; begin Result := nil; end;
function TT.dep_0082E438(const S: AnsiString): Integer; begin Result := 0; end;
function TS.dep_00576DFC(B: Byte): TT; begin Result := nil; end;
procedure TP.Outer;
var SA: Pointer absolute Self;
  function sub_00755578(P: Integer): Integer;
  var T: TT2; U: TU; S: AnsiString; I: Integer;
  begin
    Result := P;
      if F84 <> F4.Q18.R18.S18 then
      begin
        T := F4.Q18.R18.dep_00576DFC(F84).dep_0082E2F4(P);
        if T <> nil then
        begin
          with F4.Q1C do U := dep_005DF5E4(T.G18);
          if U <> nil then
            S := U.dep_005DF3A8(F4.Q18.R18.S18);
        end;
        if S <> '' then
        begin
          I := F4.Q18.R18.dep_00576DFC(F4.Q18.R18.S18).dep_0082E438(S);
          if I >= 0 then Result := I;
        end;
      end;
  end;
begin
  sub_00755578(0);
end;
end.
