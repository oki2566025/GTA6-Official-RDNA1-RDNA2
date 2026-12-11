    {
        "id":  "custom1",
        "name":  "RX 5700 XT FIX",
        "gitUrl":  "",
        "dependencies":  [
                             {
                                 "name":  "Git",
                                 "wingetId":  "Git.Git",
                                 "check":  "command:git"
                             },
                             {
                                 "name":  "Visual Studio Build Tools (C++)",
                                 "wingetId":  "Microsoft.VisualStudio.2022.BuildTools",
                                 "check":  "vsbuildtools",
                                 "wingetOverride":  "--wait --passive --norestart --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
                             },
                             {
                                 "name":  "Rust (rustup)",
                                 "wingetId":  "Rustlang.Rustup",
                                 "check":  "command:rustup"
                             }
                         ],
            "buildCommands": [
                "rustup toolchain install stable-x86_64-pc-windows-msvc --profile minimal",
                "cargo +stable-x86_64-pc-windows-msvc build --release --workspace"
            ],
            "exe": "target\\release\\larp.exe",
            "launchArgs": "run \"C:\\Grand Theft Auto VI\\game\\game_scarlett_master.exe\" --execute --console series-s --stream-budget 2500",
            "notes": "Custom GitHub Repository",
            "recommended": {
                        }
    },