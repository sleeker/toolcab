// ============================================================================
// toolcab — Mandatory View 2: Exploded Assembly View
// Separates carcass panels, thin shelves, back panel, and sample Tactix boxes
// along their assembly axes so every dado, rabbet, and tenon joint is clear.
// ============================================================================

include <parts.scad>

ex_side  = 110.0;  // Lateral explosion for Left & Right sides
ex_tb    = 75.0;   // Vertical explosion for Top & Bottom panels
ex_back  = 120.0;  // Rearward explosion for Back panel
ex_shelf = 95.0;   // Forward stagger for thin shelves
ex_box   = 290.0;  // Forward explosion for sample Tactix boxes

// Left Side Panel (exploded -X)
color(col_mdf)
translate([-ex_side, 0, 0])
rotate([90, 0, 90])
    side_panel_3d();

// Right Side Panel (exploded +X)
color(col_mdf)
translate([cab_w + ex_side, 0, 0])
mirror([1, 0, 0])
rotate([90, 0, 90])
    side_panel_3d();

// Bottom Panel (exploded -Z)
color(col_mdf_alt)
translate([0, 0, -ex_tb])
    top_bottom_panel_3d();

// Top Panel (exploded +Z)
color(col_mdf_alt)
translate([0, 0, cab_h + ex_tb])
mirror([0, 0, 1])
    top_bottom_panel_3d();

// 11 Thin Shelves (staggered slightly forward to highlight finger scoops & dados)
color(col_ply)
for (i = [0 : num_shelves - 1]) {
    y_off = -ex_shelf * (0.35 + 0.65 * (i % 2));
    translate([carcass_t - dado_depth + dado_seat_clear, y_off, shelf_z(i)])
        thin_shelf_3d();
}

// Back Panel (exploded +Y)
color(col_back)
translate([carcass_t - dado_depth + dado_seat_clear, cab_d + ex_back, carcass_t - dado_depth + dado_seat_clear])
rotate([90, 0, 0])
    back_panel_3d();

// 2 Sample Tactix Boxes (exploded -Y in front of slots 0 and 11)
for (idx = [0, 6, 11]) {
    translate([carcass_t + box_clear_x / 2, -ex_box, box_z(idx)])
        tactix_box_reference();
}
