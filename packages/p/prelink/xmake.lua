package("prelink")

    if is_plat("windows") and is_arch("x64") then
       set_urls("https://github.com/LiteLDev/prelink-release/releases/download/$(version)/prelink-$(version)-windows-x64.zip")
       add_versions("v0.1.0", "8b457519f75ccbcc0c71be11ffa439e441510d57ab7753e08e5d786b3d087948")
       add_versions("v0.2.0", "9d5a5e156e1c6a00d840f8ccb11c4d6b8c0f19c777d154e797cf9e1ab323dcf9")
       add_versions("v0.3.0", "661a54f74a31711925fdac09d7b1cd1e39693a523de13f518fc81b864938349a")
       add_versions("v0.4.1", "79c313c8036a08d09d22d072bced4cedc641cff3775997472df07ea793133d68")
       add_versions("v0.5.0", "fa50e6a1cdf617815e99ca26be8984a787495e952cda76d818990bec1831b479")
       add_versions("v0.6.0", "23ba1f157bd11ac95080bf40b5e16f2b8771df67cfd77a501c6faa817762df44")
       add_versions("v0.7.0", "0539aa66764a6dafc00398e186aa524b0f69a2f524b39e4832c22bd83b9697f6")
       add_versions("v0.7.1", "186a6539b0602e386554acc66422b2daf4a587ae514ccf73fb4238df86a134f1")
       add_versions("v0.8.4", "134fa0dd0a9f82b8e65dc91aa84519d68b1f1e0f4c3f7cf2842b5b404c3f20eb")
       add_versions("v0.8.5", "189974b8c672e44dfca6d9e218281789d881eb6388c9989f97a57f4d2ceb272c")
       add_versions("v0.8.6", "56c01d9e50bcdfb74ffc27550b45644fa18c564f6dc816f2fceafb17e87ab71b")
       add_versions("v0.8.7", "edae05f8bef1fa9c83cfb748c6ce0b734a635dcf8d9dd6ed6336d2207600d73b")
       add_versions("v0.8.8", "046811a5d1f8bdd0c1e74afdd3e0a2d778df03568c06c835424b2c821896e39c")
    end

    on_install(function (package)
        -- xmake will move the first outer folder if only one exists
        -- so we have to handle bin folder manually
        os.cp("*", package:installdir("bin"))
        local path = package:getenv("PATH")
        for _, v in pairs(path) do
            if v == package:installdir("bin") then
                return
            end
        end
        package:addenv("PATH", "bin")
    end)
