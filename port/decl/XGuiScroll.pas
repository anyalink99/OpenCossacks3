unit XGuiScroll;
{$I oc3.inc}

{ Classes of the native unit XGuiScroll declared by the twenty-sixth class witness route (class-metadata-witness-26, META19).
  The scroll bars of the native unit XGuiScroll (RTTI unit name). Every own field is evidenced by installed game code
  (declarations.json).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWGui, XButton;

type
  TXGuiScroll = class(TOSWImageGuiControl)
  private
    FThumb: TXButton;                            { 268 }
    FIncButton: TXButton;                        { 26C }
    FDecButton: TXButton;                        { 270 }
    FPosition: Single;                           { 274 }
    FStep: Integer;                              { 278 }
    FDragCursor: Integer;                        { 27C }
    FDragPosition: Single;                       { 280 }
    FOnChange: TNotifyEvent;                     { 288 }
    FHorizontal: Boolean;                        { 290 }
    FScrollSpeed: Single;                        { 294 }
  end;

  TXGuiHScroll = class(TXGuiScroll);

  TXGuiVScroll = class(TXGuiScroll);

implementation

end.
