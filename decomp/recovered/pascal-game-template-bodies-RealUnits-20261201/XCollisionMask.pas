unit XCollisionMask;
{ Source revision of GB00849FCC (game-template-bodies-136-20261123): the real unit XCollisionMask and its class
  TXCollisionMask (VMT 0x849970, size 0x20, parent TObject, InitTable: one dynamic array at 4). The field layout
  joins the accepted views: Create (round 136: Boolean at 0x10), SetWidth/SetHeight/sub_0084A1C8 (round 175:
  width 0x08, height 0x0C, Integer 0x14, TNotifyEvent 0x18). The field type at 4 is the source of the unit's
  anonymous dynamic-array TypeInfo `.2` (0x8498D4, array of Boolean) and `.3` (0x8498FC, its outer array). }

interface

uses
  Classes;

type
  TXCollisionMask = class(TObject)
    F4: array of array of Boolean;    { 04 }
    F8: Integer;                      { 08 }
    FC: Integer;                      { 0C }
    F10: Boolean;                     { 10 }
    F14: Integer;                     { 14 }
    F18: TNotifyEvent;                { 18 }
    procedure dep_0084A1C8(A, B: Integer);
    procedure dep_0084A0E0;
    constructor Create(A, B: Integer);
  end;

implementation

procedure TXCollisionMask.dep_0084A1C8(A, B: Integer); begin end;
procedure TXCollisionMask.dep_0084A0E0; begin end;

constructor TXCollisionMask.Create(A, B: Integer);
begin
  F4 := nil;
  F10 := True;
  dep_0084A1C8(A, B);
  dep_0084A0E0;
end;

end.
