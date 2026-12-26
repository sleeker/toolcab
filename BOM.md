# Bill of Materials — `toolcab`

12-Slot Organiser Storage Cabinet built on the **V1 Engineering LowRider v4 CNC** (`1200 × 2400 mm`) for **Tactix 310mm 22-Compartment Organiser Storage Boxes** (Bunnings I/N `2580701`, Tactix Model `320018`, `310 × 240 × 50 mm`).

- **Overall External Dimensions**: `348 mm (W) × 248 mm (D) × 794 mm (H)`
- **Interior Slot Opening**: `316 mm (W) × 242 mm (D) × 58 mm (H)` per box (`12` slots, `11` thin shelves)
- **All dimensions derived directly from [`cad/params.scad`](./cad/params.scad).**

> **Pre-CAM Caliper Check**: Measure your physical `16 mm` MDF and `6 mm` plywood/MDF sheets with digital calipers and update `carcass_t`, `shelf_t`, and `back_t` in [`cad/params.scad`](./cad/params.scad) before running `./scripts/export-cad.sh`.

---

## 1. CNC Sheet Parts — LowRider v4 CNC (`1200 × 2400 mm`)

### Sheet A — `16 mm` Standard MDF (Carcass)

- **Nested Footprint**: `521 × 1167 mm` (`25 mm` part spacing) — fits on **1× `1200 × 600 × 16 mm` MDF Project Panel** (or `~0.25` of a full `2400 × 1200 × 16 mm` sheet).

| Part Name | DXF Toolpath Files | Qty | Stock Material | Dimensions (`X × Y`) | Target Endmill | Notes |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| **Side Panel (Left & Right)** | [`cnc_side_panel_profile.dxf`](./exports/dxf/cnc_side_panel_profile.dxf) *(through)*<br>[`cnc_side_panel_dados_6mm.dxf`](./exports/dxf/cnc_side_panel_dados_6mm.dxf) *(6.0 mm pocket)* | 2 | `16 mm` Standard MDF | `248 × 794 mm` | `6.35 mm` (`1/4"`) profile<br>`3.175 mm` (`1/8"`) dados | Left & Right are symmetric/identical — flip one `180°` at assembly. Cut `6.0 mm` deep shelf dados & rear rabbet first, then outer profile + T-bone finger slots. |
| **Top & Bottom Panel** | [`cnc_top_bottom_profile.dxf`](./exports/dxf/cnc_top_bottom_profile.dxf) *(through)*<br>[`cnc_top_bottom_rabbet_6mm.dxf`](./exports/dxf/cnc_top_bottom_rabbet_6mm.dxf) *(6.0 mm pocket)* | 2 | `16 mm` Standard MDF | `348 × 248 mm` | `6.35 mm` (`1/4"`) profile<br>`3.175 mm` (`1/8"`) rabbet | Top & Bottom are identical. Cut `6.0 mm` deep rear rabbet first, then outer profile with mating tenon tabs & T-bone shoulder reliefs. |

### Sheet B — `6 mm` Thin Plywood or MDF (Shelves & Back Panel)

- **Nested Footprint**: `1032.5 × 1395.5 mm` (`25 mm` part spacing) — fits on **1× `2400 × 1200 × 6 mm` sheet** (`~0.50` sheet used).

| Part Name | DXF Toolpath File | Qty | Stock Material | Dimensions (`X × Y`) | Target Endmill | Notes |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| **Thin Shelf Divider** | [`cnc_thin_shelf.dxf`](./exports/dxf/cnc_thin_shelf.dxf) | 11 | `6 mm` Plywood *(recommended for low sag)* or `6 mm` MDF | `327.5 × 242.0 mm` | `3.175 mm` (`1/8"`) upcut/downcut | Seats `5.75 mm` into each `6.0 mm` side dado; includes `96 × 22 mm` front finger-scoop cutout. |
| **Back Panel** | [`cnc_back_panel.dxf`](./exports/dxf/cnc_back_panel.dxf) | 1 | `6 mm` Plywood or `6 mm` MDF | `327.5 × 773.5 mm` | `3.175 mm` (`1/8"`) or `6.35 mm` (`1/4"`) | Seats into `6.0 mm` perimeter rear rabbet; squares the cabinet and acts as rear stop for all 12 boxes. |

---

## 2. 3D Printed Parts — Bambu Lab A1 (`256 × 256 × 256 mm`)

*None required for the base cabinet build (100% CNC wood/MDF construction).*

---

## 3. Purchased Storage Boxes, Hardware & Consumables

| Item | Specification / SKU | Qty | Preferred Supplier | Notes |
| :--- | :--- | :---: | :--- | :--- |
| **Tactix 310mm 22-Compartment Organiser Storage Box** | Bunnings I/N **`2580701`** (Tactix Model `320018`, `310 × 240 × 50 mm`) | 12 | [Bunnings](./workshop/suppliers/bunnings.md) | Target storage boxes ([product link](https://www.bunnings.com.au/tactix-310mm-22-compartment-organiser-storage-box_p2580701)). |
| **`16 mm` Standard MDF Panel** | `1200 × 600 × 16 mm` MDF Project Panel *(or `2400 × 1200 × 16 mm` full sheet)* | 1 | [Bunnings](./workshop/suppliers/bunnings.md) | Carcass sides, top, and bottom (`521 × 1167 mm` nested). |
| **`6 mm` Thin Plywood or MDF Sheet** | `2400 × 1200 × 6 mm` BC/Hardwood Plywood *(recommended)* or `6 mm` MDF | 1 | [Bunnings](./workshop/suppliers/bunnings.md) | `11` thin shelves + `1` back panel (`1032.5 × 1395.5 mm` nested). `6 mm` ply resists sag better than `3 mm` MDF under heavy fastener boxes. |
| **PVA Wood Glue** | Selleys Aquadhere Interior/Exterior PVA (`500 mL`) | 1 | [Bunnings](./workshop/suppliers/bunnings.md) | Glue all finger joints, shelf dados, and rear rabbet. |
| **Brad Nails / Fine Wood Screws** *(optional)* | `18G × 25 mm` brads or `6G × 20 mm` countersunk screws | ~24 | [Bunnings](./workshop/suppliers/bunnings.md) | Optional mechanical pinning for the `6 mm` back panel into the rear rabbet during glue-up. |
| **MDF Sealer / Primer + Topcoat** *(recommended)* | Water-based MDF sealer/undercoat + satin enamel or polyurethane | 1 | [Bunnings](./workshop/suppliers/bunnings.md) | Seals exposed MDF edges and makes the thin shelves slick for smooth box sliding (paste wax on shelves also works great). |
