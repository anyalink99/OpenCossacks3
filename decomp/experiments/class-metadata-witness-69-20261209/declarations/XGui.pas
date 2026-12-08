unit XGui;

{ Classes of the native unit XGui declared by the twenty-fifth class witness route (class-metadata-witness-25, META19).
  The GUI camera control of the native unit XGui (RTTI unit name): no own fields.
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWGui, XGuiLayer;

type
  TXGUICameraControl = class(TOSWBaseGuiControl);

  { Sixty-fifth route (class-metadata-witness-65, ANON17): the progress thread that TXBaseControl creates
    (0x76B808); FBaseControl is descriptive. Its own field block starts at $40 (TThread's InstanceSize $3C rounded
    up to the 8-byte alignment of TThread.FOnTerminate). }
  TXProgressControl = class(TThread)
  private
    FBaseControl: TOSWImageGuiControl;           { 40 TXBaseControl; identifier not evidenced; role from code }
  end;

type
  { type stub; layout declared elsewhere or pending (RTTI unit name XGui): no declaration in the installed routes or accepted layers. }
  TXBaseControl = class(TXGuiLayer);


implementation

end.
