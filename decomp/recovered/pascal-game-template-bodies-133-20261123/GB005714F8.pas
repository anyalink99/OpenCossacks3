unit GB005714F8;
{$G+}
interface
uses GC005714F8;
type

TBuf = class(TObject)
  procedure dep_00572480(S: Cardinal);
end;
TSnd = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: Integer;
  FC: TBuf;
  Pad1: array[0..$14-$10-1] of Byte;
  F14: TSnd;
  procedure V0; virtual;
  function V1: Boolean; virtual;
end;
TC00570AB8 = class(TSnd) end;
TP = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: Integer;
end;
TV005714F8 = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12(P: TP); virtual;
  procedure dep_00515C80(P: TP; S: Cardinal);
  procedure sub_005714F8(P: TP);
end;
function dep_005151E8(V: Integer): TSnd;
procedure dep_00570C78;
implementation
procedure TBuf.dep_00572480(S: Cardinal); begin end;
procedure TSnd.V0; begin end;
function TSnd.V1: Boolean; begin Result := False; end;
procedure TV005714F8.V00; begin end; procedure TV005714F8.V01; begin end; procedure TV005714F8.V02; begin end; procedure TV005714F8.V03; begin end;
procedure TV005714F8.V04; begin end; procedure TV005714F8.V05; begin end; procedure TV005714F8.V06; begin end; procedure TV005714F8.V07; begin end;
procedure TV005714F8.V08; begin end; procedure TV005714F8.V09; begin end; procedure TV005714F8.V10; begin end; procedure TV005714F8.V11; begin end;
procedure TV005714F8.V12(P: TP); begin end;
procedure TV005714F8.dep_00515C80(P: TP; S: Cardinal); begin end;
function dep_005151E8(V: Integer): TSnd; begin Result := nil; end;
procedure dep_00570C78; begin end;
procedure TV005714F8.sub_005714F8(P: TP);
var S: Cardinal; O, B: TSnd;
begin
  Self := Self; Self := Self; P := P; O := O; O := O; O := O; O := O;
  O := dep_005151E8(P.F18);
  if O <> nil then
  begin
    B := O.F14;
    if (B <> nil) and (B is TC00570AB8) then
    begin
      V12(P);
      O := O.F14;
      dep_009034D4(1, Pointer(@S));
      dep_00570C78;
      if O.V1 then
      begin
        with O.FC do dep_00572480(S);
        dep_00570C78;
      end
      else
      begin
        dep_009034E0(S, $1009, O.F8);
        dep_00570C78;
        dep_00903510(S);
        dep_00570C78;
      end;
      dep_009034EC(S, $100A, 0);
      dep_00515C80(P, S);
    end;
  end;
end;
end.
