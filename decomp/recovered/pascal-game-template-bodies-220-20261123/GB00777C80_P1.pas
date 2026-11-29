unit GB00777C80_P1;
interface
type
  TRectangle = record
    Left, Top, Width, Height: Integer;
  end;
  TOSWCamera = class(TObject)
    procedure dep_004CD334(const AViewport: TRectangle; AWidth, AHeight, ADPI: Integer; AFar: Single);
  end;
  TBufferView = class(TObject)
    Pad: array[0..71] of Byte;
    Camera: TOSWCamera;
  end;
  TRenderContextInfo = record
    Buffer: TBufferView;
    Pad: array[0..55] of Byte;
    ViewPortWidth: Integer;
    ViewPortHeight: Integer;
  end;
  THorizonRender = class(TObject)
    function dep_00777CD0: Single;
    procedure sub_00777C80(var rci: TRenderContextInfo);
  end;
implementation
function THorizonRender.dep_00777CD0: Single;
begin Result := 0; end;
procedure TOSWCamera.dep_004CD334(const AViewport: TRectangle; AWidth, AHeight, ADPI: Integer; AFar: Single);
begin end;
procedure THorizonRender.sub_00777C80(var rci: TRenderContextInfo);
var
  Viewport: TRectangle;
begin
  Viewport.Left := 0;
  Viewport.Top := 0;
  Viewport.Width := rci.ViewPortWidth;
  Viewport.Height := rci.ViewPortHeight;
  rci.Buffer.Camera.dep_004CD334(Viewport, Viewport.Width, Viewport.Height, 96, dep_00777CD0);
end;
end.
