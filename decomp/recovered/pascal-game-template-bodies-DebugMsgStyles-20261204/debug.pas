unit debug;
//sym Finalization
interface
type TMsgStyle = record A: Integer; B: Integer; S: string; end;
var
  dep_00905A18: string;
  dep_00905A1C: string;
  dep_00905A20: string;
  dep_00905A24: string;
  dep_00905A28: string;
  dep_00905A2C: string;
  dep_00905A30: string;
  dep_00905A34: string;
  dep_00905C10: string;
  dep_00905C34: TObject;
const
  dep_008FB800: array[0..14] of string = ('', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
  { identifiers not evidenced (record type TMsgStyle: its TypeInfo); values, type and placement proved by the
    compile (owner decision Q-DATA9-1). The debug window's message styles: two colours and a tag. }
  MsgStyleNormal: TMsgStyle = (A: 0; B: Integer($FF000005); S: 'NORMAL');
  MsgStyleError: TMsgStyle = (A: $00FFFFFF; B: $00000080; S: 'ERROR');
  MsgStyleInfo: TMsgStyle = (A: Integer($FF000011); B: Integer($FF000005); S: 'INFO');
  MsgStyleAssert: TMsgStyle = (A: $00FFFFFF; B: $000000FF; S: 'ASSERT');
  MsgStyleTimer: TMsgStyle = (A: 0; B: $00C0DCC0; S: 'TIMER');
  MsgStyleBlock: TMsgStyle = (A: 0; B: Integer($FF000018); S: 'BLOCK');
  MsgStyleLog: TMsgStyle = (A: $00FFFFFF; B: $00800000; S: 'LOG');
  MsgStyleErr: TMsgStyle = (A: $000000FF; B: $00800000; S: 'ERR');
  MsgStyleTim: TMsgStyle = (A: $00C0DCC0; B: $00800000; S: 'TIM');
procedure dep_008CE778;
procedure dep_008D0000;
procedure sub_008D0030;
implementation
procedure dep_008CE778; begin end;
procedure dep_008D0000; begin end;
procedure sub_008D0030;
begin end;
initialization
finalization
  dep_008CE778;
  dep_00905C34.Free;
  dep_00905C34 := nil;
  dep_008D0000;
end.
