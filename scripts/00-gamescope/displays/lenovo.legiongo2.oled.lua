local legiongo2_oled_colorimetry_spec = {
    r = { x = 0.6835, y = 0.3154 },
    g = { x = 0.2402, y = 0.7138 },
    b = { x = 0.1396, y = 0.0439 },
    w = { x = 0.3134, y = 0.3291 }
}

local legiongo2_oled_colorimetry_measured = {
    r = { x = 0.684082, y = 0.314941 },
    g = { x = 0.239990, y = 0.714111 },
    b = { x = 0.139893, y = 0.043945 },
    w = { x = 0.312988, y = 0.329102 }
}

gamescope.config.known_displays.legiongo2_oled = {
    pretty_name = "Lenovo Legion Go 2 OLED",
    hdr = {
        -- Setup some fallbacks for undocking with HDR, meant
        -- for the internal panel. It supports HDR.
        supported = true,
        force_enabled = true,
        eotf = gamescope.eotf.pq,
        max_content_light_level = 1100,
        max_frame_average_luminance = 475,
        min_content_light_level = 0.001
    },
    
    dynamic_refresh_rates = {
        30, 31, 32, 33, 34, 35, 36, 37
        38, 39, 40, 41, 42, 43, 44, 45, 46, 47,
        48, 49, 50, 51, 52, 53, 54, 55, 56, 57,
        58, 59, 60, 61, 62, 63, 64, 65, 66, 67,
        68, 69, 70, 71, 72, 73, 74, 75, 76, 77,
        78, 79, 80, 81, 82, 83, 84, 85, 86, 87,
        88, 89, 90, 91, 92, 93, 94, 95, 96, 97,
        98, 99, 100, 101, 102, 103, 104, 105, 106, 107,
        108, 109, 110, 111, 112, 113, 114, 115, 116, 117,
        118, 119, 120, 121, 122, 123, 124, 125, 126, 127,
        128, 129, 130, 131, 132, 133, 134, 135, 136, 137,
        138, 139, 140, 141, 142, 143, 144
    },
    
    -- Use measured colorimetry instead.
    --colorimetry = legiongo2_oled_colorimetry_spec,
    colorimetry = legiongo2_oled_colorimetry_measured
    -- Detailed Timing Descriptors:
    -- DTD 1:  1920x1200  144.000 Hz   16:10   190.080 kHz 380.160000 MHz (190 mm x 119 mm)
    --   Modeline "1920x1200_144.00" 380.160  1920 1968 2000 2080  1200 1254 1260 1264  -HSync -VSync
    -- DTD 2:  1920x1200   60.001 Hz   8:5    75.841 kHz 157.750 MHz (172 mm x 107 mm)
    --   Modeline "1920x1200_60.00" 157.750  1920 1968 2000 2080  1200 1254 1260 1264  -HSync -VSync
    dynamic_modegen = function(base_mode, refresh)
        debug("Generating mode "..refresh.."Hz for Legion Go 2 OLED")
        local mode = base_mode

        -- These are only tuned for 1920x1200.
        gamescope.modegen.set_resolution(mode, 1920, 1200)

        -- hfp, hsync, hbp
        gamescope.modegen.set_h_timings(mode, 32, 8, 40)

        gamescope.modegen.set_v_timings(mode, 56, 8, 56)

        mode.clock = gamescope.modegen.calc_max_clock(mode, refresh)

        gamescope.modegen.adjust_front_porch(mode, vfp)
        mode.vrefresh = gamescope.modegen.calc_vrefresh(mode)

        --debug(inspect(mode))
        return mode
    end,

    
    matches = function(display)
        local oled_types = {
            { vendor = "SDC", model = "AMS881KB01-0", product = 0x4301 },
        }

        for index,value in ipairs(oled_types) do
            if value.vendor == display.vendor and value.model == display.model and value.product == display.product then
                debug("[legiongo2_oled] Matched vendor: "..display.vendor.." model: "..display.model.." product: "..display.product)
                return 5000
            end
        end

        return -1
    end
}
debug("Registered Lenovo Legion Go 2 OLED as a known display")