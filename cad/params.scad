// ============================================================================
// toolcab — Shared Parametric Dimensions & Configuration
// All dimensions in millimeters (mm) and degrees (deg).
// Target storage box: Tactix 310mm 22-Compartment Organiser Storage Box
//   Bunnings I/N: 2580701 (Tactix Model 320018)
//   Manufacturer dims: 310 mm (W) x 240 mm (D) x 50 mm (H)
// ============================================================================

include <../workshop/scad-libs/workshop.scad>
include <../workshop/scad-libs/cnc_helpers.scad>

// --- Tactix Organiser Box Dimensions (Bunnings I/N 2580701) ---
box_w = 310.0;        // Front width (side with handle & latches)
box_d = 240.0;        // Front-to-back depth
box_h = 50.0;         // Box height
num_boxes = 12;       // Total stacked boxes (matches reference rack)

// --- Box Clearances ---
box_clear_x = 6.0;    // Total side-to-side clearance (3.0 mm per side)
box_clear_z = 8.0;    // Vertical clearance above each box for easy sliding
box_clear_y = 2.0;    // Front-to-back breathing room to back panel

// --- Stock Material Thicknesses (MEASURE WITH CALIPERS BEFORE CAM!) ---
carcass_t = 16.0;     // 16 mm MDF for Left/Right sides, Top, and Bottom
shelf_t   = 6.0;      // 6 mm Plywood/MDF thin shelves between boxes
back_t    = 6.0;      // 6 mm Plywood/MDF rear panel (racks square + rear stop)

// --- CNC Tooling & Joinery Clearances (LowRider v4) ---
bit_carcass = ENDMILL_1_4_IN; // 6.35 mm (1/4") bit for 16 mm MDF profiles/mortises
bit_thin    = ENDMILL_1_8_IN; // 3.175 mm (1/8") bit for 6 mm dados & thin shelves

joint_clear       = 0.15;     // Tab-in-mortise total clearance for MDF glue fit
shelf_dado_clear  = 0.20;     // Total width clearance for 6 mm shelf dados
back_rabbet_clear = 0.20;     // Clearance for 6 mm back panel rabbet
dado_depth        = 6.0;      // Depth of shelf dados & rear rabbet in 16 mm MDF
dado_seat_clear   = 0.25;     // Per-side bottoming gap so carcass pulls tight

// --- Tenon / Tab Joinery (Top & Bottom into Side Panels) ---
tab_len       = 50.0;         // Width of each tenon tab along Y (depth)
tab_y_centers = [65.0, 175.0];// Y positions of the 2 tabs per side edge

// --- Shelf Front Finger Scoop ---
scoop_w = 96.0;               // Finger notch width along X
scoop_d = 22.0;               // Finger notch depth along Y
scoop_r = 12.0;               // Corner fillet radius of notch

// --- Derived Cabinet Dimensions ---
inner_w     = box_w + box_clear_x;                                // 316.0 mm
slot_clear_z = box_h + box_clear_z;                               // 58.0 mm
num_shelves = num_boxes - 1;                                      // 11 shelves
inner_h     = num_boxes * slot_clear_z + num_shelves * shelf_t;   // 762.0 mm
cab_inner_d = box_d + box_clear_y;                                // 242.0 mm

cab_w = inner_w + 2 * carcass_t;                                  // 348.0 mm
cab_d = cab_inner_d + back_t;                                     // 248.0 mm
cab_h = inner_h + 2 * carcass_t;                                  // 794.0 mm

// Shelf & Back Panel cut dimensions (seated into 6 mm dados/rabbets)
shelf_cut_w = inner_w + 2 * (dado_depth - dado_seat_clear);       // 327.5 mm
shelf_cut_d = cab_inner_d;                                        // 242.0 mm
back_cut_w  = inner_w + 2 * (dado_depth - dado_seat_clear);       // 327.5 mm
back_cut_h  = inner_h + 2 * (dado_depth - dado_seat_clear);       // 773.5 mm

// Helper: Z coordinate of the bottom face of thin shelf i (0-indexed: 0..num_shelves-1)
function shelf_z(i) = carcass_t + (i + 1) * slot_clear_z + i * shelf_t;

// Helper: Z coordinate of the bottom face of storage box i (0-indexed: 0..num_boxes-1)
function box_z(i) = carcass_t + i * (slot_clear_z + shelf_t);

// --- Visual Colors ---
col_mdf      = [0.76, 0.62, 0.44]; // Warm MDF tan
col_mdf_alt  = [0.68, 0.54, 0.37]; // Darker MDF tone for Top/Bottom contrast
col_ply      = [0.88, 0.78, 0.60]; // Lighter thin plywood shelves
col_back     = [0.80, 0.70, 0.54]; // Back panel
col_box_body = [0.18, 0.19, 0.21]; // Tactix charcoal polypropylene body
col_box_lid  = [0.78, 0.80, 0.83, 0.55]; // Translucent lid
col_latch    = [0.95, 0.52, 0.08]; // Tactix orange latches

// --- Render Quality ---
$fn = 36;
