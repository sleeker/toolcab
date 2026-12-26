// ============================================================================
// toolcab — Mandatory View 1: Assembled Cabinet (with Tactix Organiser Boxes)
// ============================================================================

include <parts.scad>

show_boxes      = true;  // Set false to inspect empty wooden cabinet interior
pull_out_index  = 4;     // Pull one box slightly forward to show sliding action
pull_out_dist   = 85.0;  // Distance to slide out the highlighted box (mm)

// Left Side Panel (inside face with dados points +X)
color(col_mdf)
translate([0, 0, 0])
rotate([90, 0, 90])
    side_panel_3d();

// Right Side Panel (inside face with dados points -X)
color(col_mdf)
translate([cab_w, 0, 0])
mirror([1, 0, 0])
rotate([90, 0, 90])
    side_panel_3d();

// Bottom Panel (rabbet on +Z inside face)
color(col_mdf_alt)
translate([0, 0, 0])
    top_bottom_panel_3d();

// Top Panel (flipped so rabbet is on -Z inside face)
color(col_mdf_alt)
translate([0, 0, cab_h])
mirror([0, 0, 1])
    top_bottom_panel_3d();

// 11 Thin Shelves (6 mm ply/MDF seated into 6 mm side dados)
color(col_ply)
for (i = [0 : num_shelves - 1]) {
    translate([carcass_t - dado_depth + dado_seat_clear, 0, shelf_z(i)])
        thin_shelf_3d();
}

// Back Panel (6 mm ply/MDF seated into 6 mm rear rabbet)
color(col_back)
translate([carcass_t - dado_depth + dado_seat_clear, cab_d, carcass_t - dado_depth + dado_seat_clear])
rotate([90, 0, 0])
    back_panel_3d();

// Reference Tactix 310mm 22-Compartment Organiser Boxes (12x)
if (show_boxes) {
    for (i = [0 : num_boxes - 1]) {
        y_pull = (i == pull_out_index) ? -pull_out_dist : 0;
        translate([carcass_t + box_clear_x / 2, y_pull, box_z(i) + 0.2])
            tactix_box_reference();
    }
}
