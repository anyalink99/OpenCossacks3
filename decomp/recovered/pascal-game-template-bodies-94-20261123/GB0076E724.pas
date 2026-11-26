unit GB0076E724;
interface
type
TC005A7CC0 = class(TObject)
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
  procedure dep_00770E7C(B: Byte; P: TObject);
  procedure dep_00770690(I: Integer);
  procedure dep_00770EB4;
  procedure sub_0076E724(P: TObject);
end;
function dep_0040C758(I: Integer): AnsiString;
implementation
procedure TE.dep_00863FD0(const N, V: AnsiString); begin end;
procedure TE.dep_00863A54(I: Integer); begin end;
procedure TX.dep_0076C95C; begin end;
procedure TX.dep_0076D1A0; begin end;
procedure TX.dep_00770E7C(B: Byte; P: TObject); begin end;
procedure TX.dep_00770690(I: Integer); begin end;
procedure TX.dep_00770EB4; begin end;
function dep_0040C758(I: Integer): AnsiString; begin end;
procedure TX.sub_0076E724(P: TObject);
begin
  if (P is TC005A7CC0) and (F2C0 <> nil) then begin
    with TC005A7CC0(P) do begin
      dep_00770E7C(11, TC005A7CC0(P));
      F2C0.dep_00863FD0('ElementHandle', dep_0040C758(Integer(P)));
      F2C0.dep_00863FD0('tag', dep_0040C758(FC));
      F2C0.dep_00863FD0('Status', 'scroll');
      dep_00770690(0);
      if F180 >= 0 then begin
        F2C0.dep_00863A54(F180);
        dep_0076C95C;
      end else
        dep_0076D1A0;
      dep_00770EB4;
    end;
  end;
end;
end.
