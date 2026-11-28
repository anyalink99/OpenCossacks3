unit GB00744AFC;
interface
type
TVec = record X, Y, Z: Single; end;
TO58 = class(TObject)
  function dep_004CA4F8(const V: TVec): TVec;
end;
TO44 = class(TObject)
  procedure dep_00890D00(const V: TVec);
end;
TS = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TO44;
  Pad1: array[0..$58-$48-1] of Byte;
  F58: TO58;
end;
TQ = class(TObject)
  F4: TS;
  F8: TVec;
end;
TP = class(TObject)
  procedure Outer(P: TObject; V: TVec);
end;
function dep_004A2338(const A, B: TVec): TVec;
implementation
function TO58.dep_004CA4F8(const V: TVec): TVec; begin end;
procedure TO44.dep_00890D00(const V: TVec); begin end;
function dep_004A2338(const A, B: TVec): TVec; begin end;
procedure TP.Outer(P: TObject; V: TVec);
  procedure sub_00744AFC(Q: TQ);
  var A: TVec;
  begin
    A := dep_004A2338(V, Q.F8);
    if Q.F4.F58 = nil then
      Q.F4.F44.dep_00890D00(A)
    else
      Q.F4.F44.dep_00890D00(Q.F4.F58.dep_004CA4F8(A));
  end;
begin
  sub_00744AFC(nil);
end;
end.
