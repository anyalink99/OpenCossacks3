# GLScene render context and resource lifecycle

Three complete Delphi 7 bodies replay the original intervals:

| Entry | Native VA | Bytes |
| --- | ---: | ---: |
| TGLFaceProperties.Apply | 0x4E9D7C | 78 |
| TGLSilhouette.Destroy | 0x4C5C54 | 61 |
| GLCrossPlatform.QueryPerformanceFrequency | 0x891638 | 17 |

The material carrier uses the native render-context layout. The verifier
checks typed material-to-face calls, state-cache targets and the polygon
mode table. It checks the silhouette class layout and destructor VMT slot,
and resolves the timer through a typed initialization call and Win32 import.

The fixed-slot installation replay also passed. Full EXE, source-edit and
runtime tests are pending.

The library material unapply path still needs ownership of its writable
OpenGL state and additional call targets. The context-handle destructor
needs a binding for its DestroyHandle dependency.
