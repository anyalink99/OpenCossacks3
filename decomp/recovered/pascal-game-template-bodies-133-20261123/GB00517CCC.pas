unit GB00517CCC;
interface
type
TX = class(TObject)
  F4: AnsiString;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  procedure sub_00517CCC;
end;
implementation
procedure TX.sub_00517CCC;
label Start, Stop;
var J, I, Len, K: Integer;
begin
  Len := Length(F4);
Start:
  for I := F8 to Len do
  begin
    K := I;
    case F4[I] of
      '/':
        if (I < Len) and (F4[I + 1] = '/') then
        begin
          for J := I + 1 to Len do
            if F4[J] = #10 then
            begin
              Inc(F14);
              F8 := J + 1;
              FC := J;
              goto Start;
            end;
          F8 := Len + 1;
          Exit;
        end
        else
          goto Stop;
      '{':
        begin
          for J := I + 1 to Len do
            case F4[J] of
              #10:
                begin
                  Inc(F14);
                  FC := J;
                end;
              '}':
                begin
                  F8 := J + 1;
                  goto Start;
                end;
            end;
          F8 := Len + 1;
          Exit;
        end;
      #10:
        begin
          Inc(F14);
          FC := I;
        end;
      #9, #13, ' ': ;
    else
      begin
      Stop:
        F8 := I;
        Exit;
      end;
    end;
  end;
  F8 := Len + 1;
end;
end.
