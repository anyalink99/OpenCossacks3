# Mini-map texture rendering and refresh

RenderToTexture temporarily configures the destination surface and camera, draws the mini-map scene and restores saved terrain visibility, geometry, and surface settings. Refresh chooses the renderer path, updates the destination and marks the refresh complete. Both operate on borrowed render and scene objects. The original setters called twice during restoration remain part of RenderToTexture.

The Pascal units reproduce both native entry points, exception handlers, frame registration and cleanup. Calls into terrain, camera, texture, color, and runtime services bind to native implementations. Small declaration bodies serve as link targets and receive no source credit. Edit the corresponding Pascal unit and run build.py and verify.py for the exact baseline. A changed-source full build and in-game mini-map refresh are pending.
