# `toolcab` — 12-Slot Tactix Organiser Storage Cabinet (LowRider v4 CNC)

Parametric CNC-milled workshop storage cabinet designed for **12× Tactix 310mm 22-Compartment Organiser Storage Boxes** (Bunnings I/N `2580701` / Tactix Model `320018`, `310 × 240 × 50 mm`).

Built on the **V1 Engineering LowRider v4 CNC** from a **`16 mm` MDF carcass** with interlocking T-bone finger joints and **`6 mm` thin plywood/MDF dadoed shelves** (with front finger-scoop cutouts) plus a rabbeted `6 mm` back panel that squares the cabinet and acts as a positive rear stop for every box.

---

## Key Specifications

| Parameter | Value | Notes |
| :--- | :--- | :--- |
| **Target Box** | Tactix 310mm 22-Compartment (`I/N 2580701`) | `310 mm (W) × 240 mm (D) × 50 mm (H)` |
| **Capacity** | `12` boxes *(parametric via `num_boxes`)* | `11` thin shelves + cabinet floor |
| **External Cabinet Size** | `348 mm (W) × 248 mm (D) × 794 mm (H)` | Flush rear rabbet sits flat against a wall |
| **Slot Opening** | `316 mm (W) × 242 mm (D) × 58 mm (H)` | `+3 mm` per side & `+8 mm` vertical clearance |
| **Carcass Material** | `16 mm` Standard MDF | Fits **1× `1200 × 600 × 16 mm`** project panel (`521 × 1167 mm` nested) |
| **Thin Shelves & Back** | `6 mm` Plywood *(recommended)* or `6 mm` MDF | Fits **1× `2400 × 1200 × 6 mm`** sheet (`1032.5 × 1395.5 mm` nested) |
| **CNC Tooling** | `6.35 mm` (`1/4"`) + `3.175 mm` (`1/8"`) endmills | All internal joints include T-bone corner reliefs |

---

## Design Views

### 1. Assembled View (`cad/assembled.scad`)
![Assembled View](./renders/assembled.png)

### 2. Exploded View (`cad/exploded.scad`)
![Exploded View](./renders/exploded.png)

### 3. All Parts Laid Flat (`cad/flat_layout.scad`)
Left: **Sheet A** (`16 mm` MDF carcass — `521 × 1167 mm`). Right: **Sheet B** (`6 mm` thin shelves + back panel — `1032.5 × 1395.5 mm`).
![Flat Layout](./renders/flat_layout.png)

---

## Building & Exporting

1. **Measure physical sheet stock** with digital calipers and update `carcass_t`, `shelf_t`, and `back_t` in [`cad/params.scad`](./cad/params.scad).
2. **Re-render static PNGs** and verify zero OpenSCAD errors/warnings:
   ```bash
   ./scripts/render-views.sh
   ```
3. **Export 1:1 mm CNC DXF files** into `exports/dxf/`:
   ```bash
   ./scripts/export-cad.sh
   ```
4. **CAM & Machining Order (LowRider v4)**:
   - **16 mm MDF Side Panels (`Qty: 2`, identical)**: Zero both files to the same `[0, 0]` origin. Mill `cnc_side_panel_dados_6mm.dxf` (`6.0 mm` deep pocket, `3.175 mm` bit) first, then cut `cnc_side_panel_profile.dxf` (through-cut, `6.35 mm` bit, `3–4 mm` holding tabs).
   - **16 mm MDF Top & Bottom Panels (`Qty: 2`, identical)**: Mill `cnc_top_bottom_rabbet_6mm.dxf` (`6.0 mm` deep pocket) first, then cut `cnc_top_bottom_profile.dxf` (through-cut, `6.35 mm` bit).
   - **6 mm Plywood/MDF**: Cut `11×` `cnc_thin_shelf.dxf` and `1×` `cnc_back_panel.dxf` (`3.175 mm` bit, holding tabs).
5. **Assembly**:
   - Dry-fit one side panel with Top, Bottom, and all 11 thin shelves seated in their `6 mm` dados.
   - Apply PVA glue to dados and finger joints, seat the second side panel, then glue and pin the `6 mm` back panel into the rear rabbet to lock the carcass dead square. Clamp and wipe squeeze-out from inside the slots before it dries.

See [`BOM.md`](./BOM.md) for the complete cut list, endmill selection, and Bunnings shopping list.
