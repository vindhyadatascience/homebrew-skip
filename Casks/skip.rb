# Vindhya Data Science build of the Skip CLI (skiptools/skip cask structure, macOS only).
# The binary is built from the skipstone/ folder of https://github.com/vindhyadatascience/skip
# (release "#{version}"; Apache-2.0 with the Runtime Library Exception, as upstream). It replaces the
# skiptools/skip cask: uninstall that first (`brew uninstall --cask skip`).
cask "skip" do
  version "1.9.26-vds.1"
  sha256 "0fcc88c3afd92d21b608f1431fdcf50554f997d8afcbb5374fe7adab1fc1dfee"

  url "https://github.com/vindhyadatascience/skip/releases/download/#{version}/skip-macos.zip"
  name "Skip (VDS build)"
  desc "Tool for creating and building universal swift apps (Vindhya Data Science build)"
  homepage "https://github.com/vindhyadatascience/skip"

  depends_on formula: "swiftly"
  depends_on formula: "openjdk"
  depends_on formula: "gradle"
  depends_on cask: "android-commandlinetools"

  binary "skip.artifactbundle/bin/skip"

  postflight_steps do
    # awaiting https://github.com/swiftlang/swiftly/pull/503
    run "opt/swiftly/bin/swiftly",
        base:           :homebrew_prefix,
        args:           ["init", "--assume-yes", "--no-modify-profile", "--skip-install"],
        # swiftly init creates ~/.swiftly, ~/.swiftly/bin and the toolchains
        # dir; declare ~/Library/Developer so it can create Toolchains inside
        # it even when the Developer dir does not exist yet
        writable_paths: [".swiftly", "Library/Developer"],
        writable_base:  :home
    run "skip.artifactbundle/bin/skip",
        base: :staged_path,
        args: ["welcome", "--first-run"]
  end
end
