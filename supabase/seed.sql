-- ModMyRide Seed Data
-- Run this after schema.sql in your Supabase SQL Editor

-- Insert Manufacturers
INSERT INTO manufacturers (id, name) VALUES
    ('11111111-1111-1111-1111-111111111101', 'Royal Enfield'),
    ('11111111-1111-1111-1111-111111111102', 'KTM'),
    ('11111111-1111-1111-1111-111111111103', 'Bajaj'),
    ('11111111-1111-1111-1111-111111111104', 'Yamaha'),
    ('11111111-1111-1111-1111-111111111105', 'Harley-Davidson'),
    ('11111111-1111-1111-1111-111111111106', 'Triumph'),
    ('11111111-1111-1111-1111-111111111107', 'BMW Motorrad'),
    ('11111111-1111-1111-1111-111111111108', 'Kawasaki')
ON CONFLICT (name) DO NOTHING;

-- Insert Bikes
INSERT INTO bikes (id, manufacturer_id, name, type, engine, power, mileage, weight, image) VALUES
    -- Royal Enfield
    ('22222222-2222-2222-2222-222222222201', '11111111-1111-1111-1111-111111111101', 'Classic 350', 'Cruiser', '349', '20.2', 35, 195, 'https://images.unsplash.com/photo-1625043484550-df60256f6ea5?q=80&w=2070&auto=format&fit=crop'),
    ('22222222-2222-2222-2222-222222222202', '11111111-1111-1111-1111-111111111101', 'Himalayan 450', 'Adventure', '452', '40', 30, 196, 'https://images.unsplash.com/photo-1622650394034-754d9c79234b?q=80&w=2070&auto=format&fit=crop'),
    ('22222222-2222-2222-2222-222222222203', '11111111-1111-1111-1111-111111111101', 'Continental GT 650', 'Cafe Racer', '648', '47', 24, 211, 'https://images.unsplash.com/photo-1591637333184-19aa84b3e01f?q=80&w=1974&auto=format&fit=crop'),
    ('22222222-2222-2222-2222-222222222204', '11111111-1111-1111-1111-111111111101', 'Hunter 350', 'Roadster', '349', '20.2', 36, 181, 'https://images.unsplash.com/photo-1695229862215-015849929239?q=80&w=2070&auto=format&fit=crop'),
    -- KTM
    ('22222222-2222-2222-2222-222222222205', '11111111-1111-1111-1111-111111111102', 'Duke 390', 'Naked Sport', '373', '43.5', 26, 171, 'https://images.unsplash.com/photo-1568772585407-9361f9bf3a87?q=80&w=2070&auto=format&fit=crop'),
    ('22222222-2222-2222-2222-222222222206', '11111111-1111-1111-1111-111111111102', 'RC 200', 'Supersport', '199', '25', 31, 160, 'https://images.unsplash.com/photo-1609630856623-63b782c5f11e?q=80&w=2056&auto=format&fit=crop'),
    ('22222222-2222-2222-2222-222222222207', '11111111-1111-1111-1111-111111111102', 'Adventure 390', 'Adventure', '373', '43', 28, 177, 'https://images.unsplash.com/photo-1609630856623-63b782c5f11e?q=80&w=2056&auto=format&fit=crop'),
    -- Bajaj
    ('22222222-2222-2222-2222-222222222208', '11111111-1111-1111-1111-111111111103', 'Dominar 400', 'Power Cruiser', '373', '40', 27, 193, 'https://images.unsplash.com/photo-1558981806-ec527fa84c3d?q=80&w=2070&auto=format&fit=crop'),
    ('22222222-2222-2222-2222-222222222209', '11111111-1111-1111-1111-111111111103', 'Pulsar NS200', 'Street', '199', '24.5', 35, 156, 'https://images.unsplash.com/photo-1625834317364-3e19865668dc?q=80&w=1965&auto=format&fit=crop'),
    -- Yamaha
    ('22222222-2222-2222-2222-222222222210', '11111111-1111-1111-1111-111111111104', 'R15 V4', 'Supersport', '155', '18.4', 40, 142, 'https://images.unsplash.com/photo-1587575494201-11fe74d90d38?q=80&w=2070&auto=format&fit=crop'),
    ('22222222-2222-2222-2222-222222222211', '11111111-1111-1111-1111-111111111104', 'MT-15', 'Street', '155', '18.4', 45, 139, 'https://images.unsplash.com/photo-1605701250441-2bfa95839417?q=80&w=2072&auto=format&fit=crop'),
    -- Harley-Davidson
    ('22222222-2222-2222-2222-222222222212', '11111111-1111-1111-1111-111111111105', 'X440', 'Roadster', '440', '27', 35, 190, 'https://images.unsplash.com/photo-1558980394-a3099ed53abc?q=80&w=2070&auto=format&fit=crop'),
    ('22222222-2222-2222-2222-222222222213', '11111111-1111-1111-1111-111111111105', 'Iron 883', 'Cruiser', '883', '50', 18, 256, 'https://images.unsplash.com/photo-1558980664-8302838c008c?q=80&w=2070&auto=format&fit=crop'),
    -- Triumph
    ('22222222-2222-2222-2222-222222222214', '11111111-1111-1111-1111-111111111106', 'Speed 400', 'Roadster', '398', '40', 29, 176, 'https://images.unsplash.com/photo-1695229862215-015849929239?q=80&w=2070&auto=format&fit=crop'),
    ('22222222-2222-2222-2222-222222222215', '11111111-1111-1111-1111-111111111106', 'Tiger 900', 'Adventure', '888', '94', 19, 201, 'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?q=80&w=2070&auto=format&fit=crop'),
    -- BMW Motorrad
    ('22222222-2222-2222-2222-222222222216', '11111111-1111-1111-1111-111111111107', 'G 310 R', 'Roadster', '313', '34', 30, 164, 'https://images.unsplash.com/photo-1591637333184-19aa84b3e01f?q=80&w=1974&auto=format&fit=crop'),
    ('22222222-2222-2222-2222-222222222217', '11111111-1111-1111-1111-111111111107', 'GS 1250', 'Adventure Tourer', '1254', '136', 15, 249, 'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?q=80&w=2070&auto=format&fit=crop'),
    -- Kawasaki
    ('22222222-2222-2222-2222-222222222218', '11111111-1111-1111-1111-111111111108', 'Ninja 300', 'Sport', '296', '39', 26, 179, 'https://images.unsplash.com/photo-1605701250441-2bfa95839417?q=80&w=2072&auto=format&fit=crop'),
    ('22222222-2222-2222-2222-222222222219', '11111111-1111-1111-1111-111111111108', 'Z900', 'Naked Sport', '948', '125', 17, 212, 'https://images.unsplash.com/photo-1568772585407-9361f9bf3a87?q=80&w=2070&auto=format&fit=crop')
ON CONFLICT DO NOTHING;

-- Insert Parts (Modifications)
INSERT INTO parts (id, key, name, price, category, part_type, image, link) VALUES
    -- Performance Mods
    ('33333333-3333-3333-3333-333333333301', 'exhaust_retro', 'Red Rooster Performance Exhaust', 18500, 'Performance', 'mod', 'https://images.unsplash.com/photo-1563720959-1985f94a8618?q=80&w=2070&auto=format&fit=crop', 'https://redroosterperformance.com/'),
    ('33333333-3333-3333-3333-333333333302', 'exhaust_adv', 'High-Flow Adventure Exhaust', 21000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=ADV+Exhaust', 'https://bandidospitstop.com/collections/exhausts'),
    ('33333333-3333-3333-3333-333333333303', 'exhaust_twin', 'AEW Twin Exhausts', 28000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Twin+Exhaust', 'https://aew-exhausts.com/'),
    ('33333333-3333-3333-3333-333333333304', 'exhaust_stubby', 'Stubby SS Exhaust', 16500, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Stubby+Exhaust', 'https://www.barrelexhaust.com/'),
    ('33333333-3333-3333-3333-333333333305', 'exhaust_sport', 'Arrow Slip-on', 32000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Arrow+Exhaust', 'https://www.arrow.it/en'),
    ('33333333-3333-3333-3333-333333333306', 'exhaust_carbon', 'Carbon Fibre Racing Exhaust', 14000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Carbon+Exhaust', 'https://www.akrapovic.com/en'),
    ('33333333-3333-3333-3333-333333333307', 'exhaust_underbelly', 'Underbelly Full System', 18000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Underbelly+Exhaust', 'https://leovince.com/en-in'),
    ('33333333-3333-3333-3333-333333333308', 'exhaust_bass', 'Deep Bass Cruiser Exhaust', 19500, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Bass+Exhaust', 'https://www.indimotard.com/'),
    ('33333333-3333-3333-3333-333333333309', 'exhaust_high', 'High-Mount Rally Exhaust', 24000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Rally+Exhaust', 'https://artofmotorcycles.co/'),
    ('33333333-3333-3333-3333-333333333310', 'vance_hines_exhaust', 'Vance & Hines Shortshots', 65000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=V&H+Shortshots', 'https://vanceandhines.com/'),
    ('33333333-3333-3333-3333-333333333311', 'akrapovic_slipon', 'Akrapovic Carbon Slip-on', 45000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Akrapovic', 'https://www.akrapovic.com/'),
    ('33333333-3333-3333-3333-333333333312', 'yoshimura_exhaust', 'Yoshimura R-77 Slip-on', 55000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Yoshimura', 'https://www.yoshimura-rd.com/'),
    ('33333333-3333-3333-3333-333333333313', 'sc_project_exhaust', 'SC Project CRT', 62000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=SC+Project', 'https://www.sc-project.com/'),
    ('33333333-3333-3333-3333-333333333314', 'arrow_exhaust', 'Arrow Maxi Race-Tech', 75000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Arrow+ADV', 'https://www.arrow.it/en'),
    ('33333333-3333-3333-3333-333333333315', 'hp_exhaust', 'BMW HP Sports Silencer', 95000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=HP+Exhaust', 'https://www.bmw-motorrad.in/en/service/accessories.html'),
    ('33333333-3333-3333-3333-333333333316', 'air_filter_perf', 'K&N Air Filter', 5500, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Air+Filter', 'https://www.knfilters.com/'),
    ('33333333-3333-3333-3333-333333333317', 'air_intake_skull', 'Skull Air Cleaner Kit', 28000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Skull+Intake', 'https://www.harley-davidson.com/in/en/shop/c/motorcycle-service-parts'),
    ('33333333-3333-3333-3333-333333333318', 'ecu_tune', 'Powertronic Piggyback ECU', 18000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=ECU+Tune', 'https://www.powertronicecu.com/'),
    ('33333333-3333-3333-3333-333333333319', 'quickshifter', 'EasyShift Quickshifter', 12000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Quickshifter', 'https://www.healtech-electronics.com/'),
    -- Comfort Mods
    ('33333333-3333-3333-3333-333333333320', 'seat_touring', 'Touring Comfort Seat', 4500, 'Comfort', 'mod', 'https://placehold.co/400x300/222/orange?text=Touring+Seat', 'https://saharasubscushion.com/'),
    ('33333333-3333-3333-3333-333333333321', 'seat_ribbed', 'Ribbed Scrambler Seat', 3800, 'Comfort', 'mod', 'https://placehold.co/400x300/222/orange?text=Ribbed+Seat', 'https://tripmachinecompany.com/'),
    ('33333333-3333-3333-3333-333333333322', 'cowl_seat', 'Cafe Racer Seat Cowl', 5200, 'Aesthetics', 'mod', 'https://placehold.co/400x300/222/orange?text=Seat+Cowl', 'https://www.bikenbiker.com/'),
    ('33333333-3333-3333-3333-333333333323', 'rally_seat', 'High Rally Seat', 35000, 'Comfort', 'mod', 'https://placehold.co/400x300/222/orange?text=Rally+Seat', 'https://www.seatconcepts.com/'),
    ('33333333-3333-3333-3333-333333333324', 'handlebar_wide', 'Wide Tracker Handlebar', 2200, 'Comfort', 'mod', 'https://placehold.co/400x300/222/orange?text=Wide+Bars', 'https://www.renthal.com/'),
    ('33333333-3333-3333-3333-333333333325', 'handlebar_risers', 'Inch Risers', 1800, 'Comfort', 'mod', 'https://placehold.co/400x300/222/orange?text=Risers', 'https://roxspeedfx.com/'),
    ('33333333-3333-3333-3333-333333333326', 'clipons', 'Adjustable Clip-ons', 6500, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Clip-ons', 'https://www.woodcraft-cfm.com/'),
    ('33333333-3333-3333-3333-333333333327', 'ape_hangers', '12-Inch Ape Hangers', 15000, 'Aesthetics', 'mod', 'https://placehold.co/400x300/222/orange?text=Ape+Hangers', 'https://www.burlybrand.com/'),
    ('33333333-3333-3333-3333-333333333328', 'levers_adjustable', 'CNC Adjustable Levers', 3500, 'Comfort', 'mod', 'https://placehold.co/400x300/222/orange?text=CNC+Levers', 'https://asvinventions.com/'),
    ('33333333-3333-3333-3333-333333333329', 'footpegs_rally', 'Wide Rally Footpegs', 3500, 'Comfort', 'mod', 'https://placehold.co/400x300/222/orange?text=Rally+Pegs', 'https://sw-motech.com/en/'),
    -- Aesthetics Mods
    ('33333333-3333-3333-3333-333333333330', 'mirrors_bar', 'CNC Bar End Mirrors', 3800, 'Aesthetics', 'mod', 'https://placehold.co/400x300/222/orange?text=Bar+End+Mirrors', 'https://www.rhinoto.com/'),
    ('33333333-3333-3333-3333-333333333331', 'tail_tidy', 'Fender Eliminator Kit', 2500, 'Aesthetics', 'mod', 'https://placehold.co/400x300/222/orange?text=Tail+Tidy', 'https://evotech-performance.com/'),
    ('33333333-3333-3333-3333-333333333332', 'winglets', 'Aerodynamic Winglets', 1500, 'Aesthetics', 'mod', 'https://placehold.co/400x300/222/orange?text=Winglets', 'https://puig.tv/en'),
    ('33333333-3333-3333-3333-333333333333', 'flyscreen_tinted', 'Smoked Flyscreen', 2100, 'Aesthetics', 'mod', 'https://placehold.co/400x300/222/orange?text=Flyscreen', 'https://dartflyscreens.com/'),
    ('33333333-3333-3333-3333-333333333334', 'bubble_visor', 'Double Bubble Visor', 3200, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Racing+Visor', 'https://www.zero-gravity-racing.com/'),
    ('33333333-3333-3333-3333-333333333335', 'touring_screen', 'Tall Touring Visor', 4200, 'Comfort', 'mod', 'https://placehold.co/400x300/222/orange?text=Tall+Visor', 'https://www.givi.it/'),
    ('33333333-3333-3333-3333-333333333336', 'indicators_led', 'Sequential LED Indicators', 1800, 'Aesthetics', 'mod', 'https://placehold.co/400x300/222/orange?text=LED+Signals', 'https://kellermann-online.com/'),
    ('33333333-3333-3333-3333-333333333337', 'aux_lights', 'MadDog Aux Lights (Pair)', 9500, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Aux+Lights', 'https://www.maddog.co.in/'),
    ('33333333-3333-3333-3333-333333333338', 'headlight_mod', 'LED Projector Headlight', 6500, 'Aesthetics', 'mod', 'https://placehold.co/400x300/222/orange?text=LED+Headlight', 'https://www.cyclopsadventuresports.com/'),
    ('33333333-3333-3333-3333-333333333339', 'decals_neon', 'Neon Rim Tapes & Decals', 800, 'Aesthetics', 'mod', 'https://placehold.co/400x300/222/orange?text=Decals', 'https://www.rimblades.com/'),
    ('33333333-3333-3333-3333-333333333340', 'alloy_wheels', 'Machined Alloy Wheels', 12000, 'Aesthetics', 'mod', 'https://placehold.co/400x300/222/orange?text=Alloys', 'https://www.ozracing.com/'),
    ('33333333-3333-3333-3333-333333333341', 'gps_mount', 'GPS/Navigation Mount', 4500, 'Comfort', 'mod', 'https://placehold.co/400x300/222/orange?text=GPS+Mount', 'https://www.rammount.com/'),
    ('33333333-3333-3333-3333-333333333342', 'radiator_guard', 'Honeycomb Radiator Guard', 2200, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Rad+Guard', 'https://evotech-performance.com/'),
    ('33333333-3333-3333-3333-333333333343', 'heel_guards', 'Heel Guards Set', 1800, 'Comfort', 'mod', 'https://placehold.co/400x300/222/orange?text=Heel+Guards', 'https://evotech-performance.com/'),
    ('33333333-3333-3333-3333-333333333344', 'crash_cage', 'Stunt Crash Cage', 12000, 'Performance', 'mod', 'https://placehold.co/400x300/222/orange?text=Crash+Cage', 'https://impaktechusa.com/')
ON CONFLICT (key) DO NOTHING;

-- Insert Accessories
INSERT INTO parts (id, key, name, price, category, part_type, image, link) VALUES
    ('44444444-4444-4444-4444-444444444401', 'crash_guard', 'Airfly Crash Guard', 4200, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Crash+Guard', 'https://www.royalenfield.com/in/en/gma/'),
    ('44444444-4444-4444-4444-444444444402', 'saddle_bags', 'Leather Saddle Bags (Pair)', 6000, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Saddle+Bags', 'https://viaterragear.com/'),
    ('44444444-4444-4444-4444-444444444403', 'windshield_tall', 'Touring Windshield', 3500, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Windshield', 'https://www.nationalcycle.com/'),
    ('44444444-4444-4444-4444-444444444404', 'grill_set', 'Full Grill Set (Lights)', 1400, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Grill+Set', 'https://sansclassicparts.com/'),
    ('44444444-4444-4444-4444-444444444405', 'panniers_alum', 'Aluminum Panniers (35L)', 28000, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Alu+Panniers', 'https://www.givi.it/'),
    ('44444444-4444-4444-4444-444444444406', 'topbox', '45L Top Box with Plate', 12000, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Top+Box', 'https://shadusa.com/'),
    ('44444444-4444-4444-4444-444444444407', 'jerry_can', '5L Fuel Jerry Can', 2500, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Jerry+Can', 'https://rotopax.com/'),
    ('44444444-4444-4444-4444-444444444408', 'tank_bag', 'Magnetic Tank Bag', 3200, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Tank+Bag', 'https://rinox.in/'),
    ('44444444-4444-4444-4444-444444444409', 'headlight_guard', 'Headlight Grill/Guard', 1200, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Lamp+Guard', 'https://www.srcadventure.com/'),
    ('44444444-4444-4444-4444-444444444410', 'flyscreen', 'Short Flyscreen', 1800, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Flyscreen', 'https://dartflyscreens.com/'),
    ('44444444-4444-4444-4444-444444444411', 'sump_guard', 'Metal Sump Guard', 3100, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Sump+Guard', 'https://zananamotorcycles.com/'),
    ('44444444-4444-4444-4444-444444444412', 'tank_pad', 'Tank Pad Protector', 800, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Tank+Pad', 'https://www.keiti.com/'),
    ('44444444-4444-4444-4444-444444444413', 'engine_case_covers', 'Engine Case Protectors', 8000, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Case+Covers', 'https://gbracing.eu/'),
    ('44444444-4444-4444-4444-444444444414', 'crash_bungs', 'Frame Sliders', 4500, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Sliders', 'https://www.rg-racing.com/'),
    ('44444444-4444-4444-4444-444444444415', 'tank_grips', 'Tank Grip Pads', 1500, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Tank+Grips', 'https://eazi-grip.com/'),
    ('44444444-4444-4444-4444-444444444416', 'lever_protectors', 'Racing Lever Guards', 3500, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Lever+Guards', 'https://www.rizoma.com/'),
    ('44444444-4444-4444-4444-444444444417', 'backrest', 'Pillion Backrest', 1500, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Backrest', 'https://advtribe.in/'),
    ('44444444-4444-4444-4444-444444444418', 'mobile_holder', 'Vibration Dampening Mount', 3500, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Phone+Mount', 'https://www.bobogears.com/'),
    ('44444444-4444-4444-4444-444444444419', 'stand_spools', 'Paddock Stand Spools', 900, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Spools', 'https://www.pit-bull.com/'),
    ('44444444-4444-4444-4444-444444444420', 'seat_cowl', 'Sport Seat Cowl', 2500, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Seat+Cowl', 'https://www.bikenbiker.com/'),
    ('44444444-4444-4444-4444-444444444421', 'canvas_bags', 'Canvas Throw-over Bags', 4500, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Canvas+Bags', 'https://tripmachinecompany.com/'),
    ('44444444-4444-4444-4444-444444444422', 'swingarm_bag', 'Solo Swingarm Bag', 3200, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Swingarm+Bag', 'https://www.vikingbags.com/'),
    ('44444444-4444-4444-4444-444444444423', 'forward_controls', 'Forward Control Kit', 28000, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Fwd+Controls', 'https://tcbros.com/'),
    ('44444444-4444-4444-4444-444444444424', 'leather_grips', 'Leather Handlebar Wraps', 1200, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Leather+Wraps', 'https://tripmachinecompany.com/'),
    ('44444444-4444-4444-4444-444444444425', 'panniers_expedition', 'Expedition Panniers', 85000, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Expedition+Panniers', 'https://sw-motech.com/en/'),
    ('44444444-4444-4444-4444-444444444426', 'center_stand', 'Main Center Stand', 8500, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Center+Stand', 'https://sw-motech.com/'),
    ('44444444-4444-4444-4444-444444444427', 'vario_panniers', 'Vario Expandable Panniers', 110000, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Vario+Panniers', 'https://www.bmw-motorrad.in/'),
    ('44444444-4444-4444-4444-444444444428', 'nav_mount', 'Navigator Cradle', 12000, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Nav+Cradle', 'https://www.garmin.co.in/'),
    ('44444444-4444-4444-4444-444444444429', 'heated_grips', 'Heated Grips', 15000, NULL, 'accessory', 'https://placehold.co/400x300/222/white?text=Heated+Grips', 'https://oxfordproducts.com/')
ON CONFLICT (key) DO NOTHING;

-- Insert Gear
INSERT INTO gear (id, name, price, type, icon, link) VALUES
    ('55555555-5555-5555-5555-555555555501', 'Full Face Helmet', 4500, 'Essential', 'fa-helmet-safety', 'https://axorhelmets.com/'),
    ('55555555-5555-5555-5555-555555555502', 'Riding Jacket (Mesh)', 6500, 'City/Touring', 'fa-shirt', 'https://rynoxgears.com/'),
    ('55555555-5555-5555-5555-555555555503', 'Knuckle Gloves', 2200, 'Essential', 'fa-hand-fist', 'https://viaterragear.com/'),
    ('55555555-5555-5555-5555-555555555504', 'Riding Boots', 8000, 'Touring', 'fa-shoe-prints', 'https://orazo.in/'),
    ('55555555-5555-5555-5555-555555555505', 'Knee Guards', 3000, 'Safety', 'fa-shield-halved', 'https://www.rynoxgears.com/collections/knee-guards')
ON CONFLICT DO NOTHING;

-- Insert Bike Parts Relationships (Classic 350)
INSERT INTO bike_parts (bike_id, part_id, part_type) VALUES
    ('22222222-2222-2222-2222-222222222201', '33333333-3333-3333-3333-333333333301', 'mod'), -- exhaust_retro
    ('22222222-2222-2222-2222-222222222201', '33333333-3333-3333-3333-333333333320', 'mod'), -- seat_touring
    ('22222222-2222-2222-2222-222222222201', '33333333-3333-3333-3333-333333333324', 'mod'), -- handlebar_wide
    ('22222222-2222-2222-2222-222222222201', '33333333-3333-3333-3333-333333333330', 'mod'), -- mirrors_bar
    ('22222222-2222-2222-2222-222222222201', '33333333-3333-3333-3333-333333333340', 'mod'), -- alloy_wheels
    ('22222222-2222-2222-2222-222222222201', '44444444-4444-4444-4444-444444444401', 'accessory'), -- crash_guard
    ('22222222-2222-2222-2222-222222222201', '44444444-4444-4444-4444-444444444402', 'accessory'), -- saddle_bags
    ('22222222-2222-2222-2222-222222222201', '44444444-4444-4444-4444-444444444403', 'accessory'), -- windshield_tall
    ('22222222-2222-2222-2222-222222222201', '44444444-4444-4444-4444-444444444404', 'accessory') -- grill_set
ON CONFLICT DO NOTHING;

-- Insert Bike Parts Relationships (Himalayan 450)
INSERT INTO bike_parts (bike_id, part_id, part_type) VALUES
    ('22222222-2222-2222-2222-222222222202', '33333333-3333-3333-3333-333333333337', 'mod'), -- aux_lights
    ('22222222-2222-2222-2222-222222222202', '33333333-3333-3333-3333-333333333302', 'mod'), -- exhaust_adv
    ('22222222-2222-2222-2222-222222222202', '33333333-3333-3333-3333-333333333325', 'mod'), -- handlebar_risers
    ('22222222-2222-2222-2222-222222222202', '33333333-3333-3333-3333-333333333329', 'mod'), -- footpegs_rally
    ('22222222-2222-2222-2222-222222222202', '33333333-3333-3333-3333-333333333341', 'mod'), -- gps_mount
    ('22222222-2222-2222-2222-222222222202', '33333333-3333-3333-3333-333333333342', 'mod'), -- radiator_guard
    ('22222222-2222-2222-2222-222222222202', '44444444-4444-4444-4444-444444444405', 'accessory'), -- panniers_alum
    ('22222222-2222-2222-2222-222222222202', '44444444-4444-4444-4444-444444444406', 'accessory'), -- topbox
    ('22222222-2222-2222-2222-222222222202', '44444444-4444-4444-4444-444444444407', 'accessory'), -- jerry_can
    ('22222222-2222-2222-2222-222222222202', '44444444-4444-4444-4444-444444444408', 'accessory'), -- tank_bag
    ('22222222-2222-2222-2222-222222222202', '44444444-4444-4444-4444-444444444409', 'accessory') -- headlight_guard
ON CONFLICT DO NOTHING;

-- Insert Bike Parts Relationships (Continental GT 650)
INSERT INTO bike_parts (bike_id, part_id, part_type) VALUES
    ('22222222-2222-2222-2222-222222222203', '33333333-3333-3333-3333-333333333303', 'mod'), -- exhaust_twin
    ('22222222-2222-2222-2222-222222222203', '33333333-3333-3333-3333-333333333322', 'mod'), -- cowl_seat
    ('22222222-2222-2222-2222-222222222203', '33333333-3333-3333-3333-333333333326', 'mod'), -- clipons
    ('22222222-2222-2222-2222-222222222203', '33333333-3333-3333-3333-333333333330', 'mod'), -- mirrors_bar
    ('22222222-2222-2222-2222-222222222203', '33333333-3333-3333-3333-333333333333', 'mod'), -- flyscreen_tinted
    ('22222222-2222-2222-2222-222222222203', '33333333-3333-3333-3333-333333333343', 'mod'), -- heel_guards
    ('22222222-2222-2222-2222-222222222203', '44444444-4444-4444-4444-444444444410', 'accessory'), -- flyscreen
    ('22222222-2222-2222-2222-222222222203', '44444444-4444-4444-4444-444444444411', 'accessory'), -- sump_guard
    ('22222222-2222-2222-2222-222222222203', '44444444-4444-4444-4444-444444444412', 'accessory'), -- tank_pad
    ('22222222-2222-2222-2222-222222222203', '44444444-4444-4444-4444-444444444413', 'accessory') -- engine_case_covers
ON CONFLICT DO NOTHING;

-- Insert Bike Parts Relationships (Duke 390)
INSERT INTO bike_parts (bike_id, part_id, part_type) VALUES
    ('22222222-2222-2222-2222-222222222205', '33333333-3333-3333-3333-333333333318', 'mod'), -- ecu_tune
    ('22222222-2222-2222-2222-222222222205', '33333333-3333-3333-3333-333333333305', 'mod'), -- exhaust_sport
    ('22222222-2222-2222-2222-222222222205', '33333333-3333-3333-3333-333333333316', 'mod'), -- air_filter_perf
    ('22222222-2222-2222-2222-222222222205', '33333333-3333-3333-3333-333333333331', 'mod'), -- tail_tidy
    ('22222222-2222-2222-2222-222222222205', '33333333-3333-3333-3333-333333333328', 'mod'), -- levers_adjustable
    ('22222222-2222-2222-2222-222222222205', '33333333-3333-3333-3333-333333333319', 'mod'), -- quickshifter
    ('22222222-2222-2222-2222-222222222205', '44444444-4444-4444-4444-444444444414', 'accessory'), -- crash_bungs
    ('22222222-2222-2222-2222-222222222205', '44444444-4444-4444-4444-444444444415', 'accessory'), -- tank_grips
    ('22222222-2222-2222-2222-222222222205', '44444444-4444-4444-4444-444444444416', 'accessory') -- lever_protectors
ON CONFLICT DO NOTHING;

-- Insert Bike Parts Relationships (R15 V4)
INSERT INTO bike_parts (bike_id, part_id, part_type) VALUES
    ('22222222-2222-2222-2222-222222222210', '33333333-3333-3333-3333-333333333319', 'mod'), -- quickshifter
    ('22222222-2222-2222-2222-222222222210', '33333333-3333-3333-3333-333333333332', 'mod'), -- winglets
    ('22222222-2222-2222-2222-222222222210', '33333333-3333-3333-3333-333333333306', 'mod'), -- exhaust_carbon
    ('22222222-2222-2222-2222-222222222210', '33333333-3333-3333-3333-333333333334', 'mod'), -- bubble_visor
    ('22222222-2222-2222-2222-222222222210', '33333333-3333-3333-3333-333333333331', 'mod'), -- tail_tidy
    ('22222222-2222-2222-2222-222222222210', '44444444-4444-4444-4444-444444444416', 'accessory'), -- lever_protectors
    ('22222222-2222-2222-2222-222222222210', '44444444-4444-4444-4444-444444444412', 'accessory'), -- tank_pad
    ('22222222-2222-2222-2222-222222222210', '44444444-4444-4444-4444-444444444419', 'accessory') -- stand_spools
ON CONFLICT DO NOTHING;

-- Insert Bike Parts Relationships (MT-15)
INSERT INTO bike_parts (bike_id, part_id, part_type) VALUES
    ('22222222-2222-2222-2222-222222222211', '33333333-3333-3333-3333-333333333344', 'mod'), -- crash_cage
    ('22222222-2222-2222-2222-222222222211', '33333333-3333-3333-3333-333333333338', 'mod'), -- headlight_mod
    ('22222222-2222-2222-2222-222222222211', '33333333-3333-3333-3333-333333333305', 'mod'), -- exhaust_sport
    ('22222222-2222-2222-2222-222222222211', '33333333-3333-3333-3333-333333333328', 'mod'), -- levers_adjustable
    ('22222222-2222-2222-2222-222222222211', '44444444-4444-4444-4444-444444444420', 'accessory'), -- seat_cowl
    ('22222222-2222-2222-2222-222222222211', '44444444-4444-4444-4444-444444444418', 'accessory') -- mobile_holder
ON CONFLICT DO NOTHING;

-- Insert Bike Parts Relationships (Iron 883)
INSERT INTO bike_parts (bike_id, part_id, part_type) VALUES
    ('22222222-2222-2222-2222-222222222213', '33333333-3333-3333-3333-333333333310', 'mod'), -- vance_hines_exhaust
    ('22222222-2222-2222-2222-222222222213', '33333333-3333-3333-3333-333333333317', 'mod'), -- air_intake_skull
    ('22222222-2222-2222-2222-222222222213', '33333333-3333-3333-3333-333333333327', 'mod'), -- ape_hangers
    ('22222222-2222-2222-2222-222222222213', '33333333-3333-3333-3333-333333333320', 'mod'), -- seat_touring
    ('22222222-2222-2222-2222-222222222213', '44444444-4444-4444-4444-444444444422', 'accessory'), -- swingarm_bag
    ('22222222-2222-2222-2222-222222222213', '44444444-4444-4444-4444-444444444423', 'accessory'), -- forward_controls
    ('22222222-2222-2222-2222-222222222213', '44444444-4444-4444-4444-444444444424', 'accessory') -- leather_grips
ON CONFLICT DO NOTHING;

-- Insert Bike Parts Relationships (GS 1250)
INSERT INTO bike_parts (bike_id, part_id, part_type) VALUES
    ('22222222-2222-2222-2222-222222222217', '33333333-3333-3333-3333-333333333315', 'mod'), -- hp_exhaust
    ('22222222-2222-2222-2222-222222222217', '33333333-3333-3333-3333-333333333323', 'mod'), -- rally_seat
    ('22222222-2222-2222-2222-222222222217', '33333333-3333-3333-3333-333333333337', 'mod'), -- aux_lights
    ('22222222-2222-2222-2222-222222222217', '33333333-3333-3333-3333-333333333341', 'mod'), -- gps_mount
    ('22222222-2222-2222-2222-222222222217', '44444444-4444-4444-4444-444444444427', 'accessory'), -- vario_panniers
    ('22222222-2222-2222-2222-222222222217', '44444444-4444-4444-4444-444444444428', 'accessory'), -- nav_mount
    ('22222222-2222-2222-2222-222222222217', '44444444-4444-4444-4444-444444444409', 'accessory'), -- headlight_guard
    ('22222222-2222-2222-2222-222222222217', '44444444-4444-4444-4444-444444444401', 'accessory') -- crash_guard
ON CONFLICT DO NOTHING;

-- Insert Bike Parts Relationships (Z900)
INSERT INTO bike_parts (bike_id, part_id, part_type) VALUES
    ('22222222-2222-2222-2222-222222222219', '33333333-3333-3333-3333-333333333313', 'mod'), -- sc_project_exhaust
    ('22222222-2222-2222-2222-222222222219', '33333333-3333-3333-3333-333333333331', 'mod'), -- tail_tidy
    ('22222222-2222-2222-2222-222222222219', '33333333-3333-3333-3333-333333333342', 'mod'), -- radiator_guard
    ('22222222-2222-2222-2222-222222222219', '44444444-4444-4444-4444-444444444416', 'accessory'), -- lever_protectors
    ('22222222-2222-2222-2222-222222222219', '44444444-4444-4444-4444-444444444413', 'accessory'), -- engine_case_covers
    ('22222222-2222-2222-2222-222222222219', '44444444-4444-4444-4444-444444444414', 'accessory') -- crash_bungs
ON CONFLICT DO NOTHING;
