# Super Big 2

## Build & Debug

[source/main.asm](source/main.asm) is the entry point. Run **Build and Check** in VS Code or build from the project root.

```sh
uttori-asm source build .
```

The build receipt gives the ROM and debug-map paths and the 2,162,688-byte, headerless LoROM.

In VS Code, select **Debug Rebuilt ROM (ares)** to build and launch the saved source with its matching debug map.
