unit GB0076E0CC;
interface
type
TC = class(TObject) F4: Integer; F8: Integer; FC: Integer; end;
TCC = class of TC;
TE = class(TObject) procedure dep_00863FD0(const N, V: AnsiString); end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TE;
  procedure dep_00770E7C(K: Byte; C: TC);
  procedure dep_0076D05C;
  procedure dep_00770EB4;
  procedure sub_0076E0CC(P: TObject);
end;
var dep_0086724C: TCC;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TE.dep_00863FD0(const N, V: AnsiString); begin end;
procedure TX.dep_00770E7C(K: Byte; C: TC); begin end;
procedure TX.dep_0076D05C; begin end;
procedure TX.dep_00770EB4; begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure TX.sub_0076E0CC(P: TObject);
begin
  if (P is dep_0086724C) and (F2C0 <> nil) then begin
    dep_00770E7C(5, TC(P));
    F2C0.dep_00863FD0('ElementHandle', dep_0040C758(Integer(P)));
    F2C0.dep_00863FD0('tag', dep_0040C758(TC(P).FC));
    F2C0.dep_00863FD0('Status', 'mouseleave');
    dep_0076D05C;
    dep_00770EB4;
  end;
end;
end.
