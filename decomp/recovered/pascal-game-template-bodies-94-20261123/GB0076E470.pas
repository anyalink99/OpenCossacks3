unit GB0076E470;
interface
type
TC0086724C = class(TObject)
  F4, F8: Integer;
  FC: Integer;
  Pad: array[0..$180-$10-1] of Byte;
  F180: Integer;
end;
TE = class(TObject)
  procedure dep_00863FD0(const N, V: AnsiString);
  procedure dep_00863A54(I: Integer);
end;
TX = class(TObject)
  Pad: array[0..$2C0-5] of Byte;
  F2C0: TE;
  procedure dep_0076C95C;
  procedure dep_0076D1A0;
  procedure sub_0076E470(P: TObject);
end;
function dep_0040C758(I: Integer): AnsiString;
implementation
procedure TE.dep_00863FD0(const N, V: AnsiString); begin end;
procedure TE.dep_00863A54(I: Integer); begin end;
procedure TX.dep_0076C95C; begin end;
procedure TX.dep_0076D1A0; begin end;
function dep_0040C758(I: Integer): AnsiString; begin end;
procedure TX.sub_0076E470(P: TObject);
begin
  if (P is TC0086724C) and (F2C0 <> nil) then begin
    F2C0.dep_00863FD0('ElementHandle', dep_0040C758(Integer(P)));
    with TC0086724C(P) do begin
      F2C0.dep_00863FD0('tag', dep_0040C758(FC));
      F2C0.dep_00863FD0('Status', 'fade');
      F2C0.dep_00863FD0('Press', 'out');
      if F180 >= 0 then begin
        F2C0.dep_00863A54(F180);
        dep_0076C95C;
      end else
        dep_0076D1A0;
    end;
  end;
end;
end.
