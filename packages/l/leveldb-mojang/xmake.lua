package("leveldb-mojang")
    set_homepage("https://github.com/LiteLDev/leveldb-mojang")
    set_description("LevelDB is a fast key-value storage library written at Google that provides an ordered mapping from string keys to string values.")
    set_license("BSD-3-Clause")

    add_urls("https://github.com/LiteLDev/leveldb-mojang.git", {submodules = false})

    add_versions("25.5.6", "64d5539708b0298f537f7b5ccf6a0890fd78419f")

    add_deps("cmake")
    add_deps("snappy")
    if is_plat("linux", "bsd") then
        add_syslinks("pthread")
    end

    on_install(function (package)
        if package:config("shared") then
            package:add("defines", "LEVELDB_SHARED_LIBRARY")
        end

        local configs = {"-DLEVELDB_BUILD_TESTS=OFF", "-DLEVELDB_BUILD_BENCHMARKS=OFF"}
        table.insert(configs, "-DCMAKE_BUILD_TYPE=" .. (package:is_debug() and "Debug" or "Release"))
        table.insert(configs, "-DBUILD_SHARED_LIBS=" .. (package:config("shared") and "ON" or "OFF"))
        import("package.tools.cmake").install(package, configs)
    end)

    on_test(function (package)
        assert(package:check_cxxsnippets({test = [[
            void test() {
                leveldb::DB* db;
                leveldb::Options options;
                options.create_if_missing = true;
                leveldb::Status status = leveldb::DB::Open(options, "./test", &db);
            }
        ]]}, {configs = {languages = package:is_plat("windows") and "c++14" or "c++11"}, includes = "leveldb-mojang/db.h"}))
    end)
