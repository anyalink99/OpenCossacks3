# System Metrics and Lifetime of TScreen Objects

Five TScreen methods totaling 631 unique bytes are installed, of which 306 are outside the historical index. [Bounds](forecast.json) · [Proof](proof.json)

The batch covers configuring menu, icon, and hint fonts, managing the data module list, and freeing screen resources. The proof confirms obtaining Application from Controls.InitControls and writing two TMethod handlers during TScreen creation.

Win32 metrics retrieval, font installation, window creation, and other methods remain base-image dependencies. After editing, build the [full EXE](../../recovered/README.md) and test font updates, hint state persistence, adding and removing a data module, and application shutdown. Edit and runtime checks are pending.
