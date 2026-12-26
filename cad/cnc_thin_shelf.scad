// CNC Through-Cut Profile: Thin Shelf Divider (6 mm Plywood/MDF, Qty: 11)
// Target Endmill: 3.175 mm (1/8") upcut/downcut
include <parts.scad>
export_2d = false;
sheet_panel_extrude(thickness = shelf_t, export_2d = export_2d)
    thin_shelf_2d();
