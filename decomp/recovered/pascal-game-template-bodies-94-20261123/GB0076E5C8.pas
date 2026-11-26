unit GB0076E5C8;
//keep ["TC0086724C"]
interface
type
TC0086724C = class(TObject)
  F4, F8: Integer;
  FC: Integer;
  Pad0: array[0..$180-$10-1] of Byte;
  F180: Integer;
end;
TF = class(TObject)
  procedure dep_00863FD0(const N, V: AnsiString);
  procedure dep_00863A54(I: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TF;
  procedure dep_0076C95C;
  procedure dep_0076D1A0;
  procedure sub_0076E5C8(P: TObject);
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TF.dep_00863FD0(const N, V: AnsiString); begin end;
procedure TF.dep_00863A54(I: Integer); begin end;
procedure TX.dep_0076C95C; begin end;
procedure TX.dep_0076D1A0; begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
procedure TX.sub_0076E5C8(P: TObject);
begin
  if (P is TC0086724C) and (F2C0 <> nil) then begin
    F2C0.dep_00863FD0('ElementHandle', dep_0040C758(Integer(P)));
    F2C0.dep_00863FD0('tag', dep_0040C758(TC0086724C(P).FC));
    F2C0.dep_00863FD0('Status', 'fade');
    F2C0.dep_00863FD0('Press', 'freeze');
    if TC0086724C(P).F180 >= 0 then begin
      F2C0.dep_00863A54(TC0086724C(P).F180);
      dep_0076C95C;
    end else
      dep_0076D1A0;
  end;
end;
end.
