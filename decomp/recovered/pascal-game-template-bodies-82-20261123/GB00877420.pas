unit GB00877420;
interface
type
TC008745AC = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
  FAC: Word;
  FB0: Integer;
  FB4: Byte;
  procedure dep_004CD084(Source: TObject);
  procedure sub_00877420(Source: TObject);
end;
implementation
procedure TC008745AC.dep_004CD084(Source: TObject); begin end;
procedure TC008745AC.sub_00877420(Source: TObject);
begin
  if Source is TC008745AC then
    with TC008745AC(Source) do begin
      Self.FA8 := FA8;
      Self.FAC := FAC;
      Self.FB0 := FB0;
      Self.FB4 := FB4;
    end;
  dep_004CD084(Source);
end;
end.
