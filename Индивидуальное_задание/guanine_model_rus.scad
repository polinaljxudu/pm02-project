$fn = 96;

scale = 1.5;

w       = 11.0 * scale;
t       = 6.0 * scale;
body_h  = 14 * scale;
bowl_r  = 4.0 * scale;
fit     = 0.25 * scale;

// параметры магнитов

mag_d    = 4.9;
mag_h    = 4.6;
clear_m  = 0.23;
hole_m_d = mag_d + clear_m;   // 5.1
hole_m_h = mag_h + clear_m;   // 4.8
r_h      = hole_m_d / 2;      // 2.55

gap_arc  = 0.8 * scale;
mag_y    = r_h + gap_arc;     // 2.75
mag_z    = t / 2;             // 3.0

//параматры для буквы "G"

letter       = "Г";
letter_h     = 5.5 * scale;
letter_font  = "Arial:style=Bold";
letter_fit   = 0.0;
letter_x     = w / 2;
letter_y     = body_h / 2 + 1.5  * scale;
letter_depth = 1.5 * scale;

insert_gap   = 3.0 * scale;

roof_len   = hole_m_h + 0.2;
roof_angle = 30;

module guanine_2d() {
    square([w, body_h]);
    translate([w/2, 0]) circle(r = bowl_r);
}

module guanine_body() {
    linear_extrude(height = t) guanine_2d();
}

module magnet_cut() {
    len = roof_len;
    translate([hole_m_h + 0.1, mag_y, mag_z])
        rotate([0, -90, 0])
            linear_extrude(height = len)
                union() {
                    circle(r = r_h);
                    polygon([
                        [ r_h * cos(roof_angle), -r_h * sin(roof_angle)],
                        [ r_h * cos(roof_angle),  r_h * sin(roof_angle)],
                        [ r_h / cos(roof_angle),  0]
                    ]);
                }
    translate([w + 0.1, mag_y, mag_z])
        rotate([0, -90, 0])
            linear_extrude(height = len)
                union() {
                    circle(r = r_h);
                    polygon([
                        [ r_h * cos(roof_angle), -r_h * sin(roof_angle)],
                        [ r_h * cos(roof_angle),  r_h * sin(roof_angle)],
                        [ r_h / cos(roof_angle),  0]
                    ]);
                }
}

module letter_2d() {
    text(letter, size = letter_h, font = letter_font,
         halign = "center", valign = "center");
}

module letter_recess() {
    translate([letter_x, letter_y, t - letter_depth])
        linear_extrude(height = letter_depth + 0.1)
            letter_2d();
}

module guanine_body_with_recess() {
    difference() {
        guanine_body();
        letter_recess();
    }
}

module guanine() {
    difference() {
        guanine_body_with_recess();
        magnet_cut();
    }
}

module letter_insert() {
    linear_extrude(height = letter_depth)
        offset(delta = letter_fit) letter_2d();
}

module print_layout() {
    //guanine();
    translate([w + insert_gap, letter_y, 0])
        letter_insert();
}

print_layout();