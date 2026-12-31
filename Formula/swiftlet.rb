class Swiftlet < Formula
  desc "Run large Qwen MoE models on Apple Silicon by streaming experts from SSD"
  homepage "https://github.com/leonickson1/Swiftlet"
  url "https://github.com/leonickson1/Swiftlet/releases/download/v0.2.0/swiftlet-v0.2.0-macos-arm64.tar.gz"
  sha256 "a5b7410c1588e3c541433f979ede4e73b144686577d8b2a7f07f13c2a7fbdd4f"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :arm64
  # The prebuilt binaries link libswiftCompatibilitySpan.dylib, which macOS
  # ships from macOS 26 on. Lower this once a release bundles the dylib.
  depends_on macos: :tahoe

  def install
    # The binaries load their resource bundles (Metal kernels, tokenizer
    # configs) from the folder they run from, so keep the release layout
    # together in libexec and put wrapper scripts on the PATH.
    libexec.install Dir["*"]
    %w[swiftlet swiftlet-repack swiftlet-server].each do |tool|
      bin.write_exec_script libexec/tool
    end
  end

  def caveats
    <<~EOS
      Download a model container (the 4-bit Qwen3.6-35B is 18 GB):
        swiftlet-repack --from-url https://pub-c0cfece2dbc340dbb2cd9d94310a7d68.r2.dev/qwen3.6-35b-qpack \\
          --output ~/models/qwen3.6-35b.qpack

      Then chat:
        swiftlet chat ~/models/qwen3.6-35b.qpack "What is the capital of Spain?"
    EOS
  end

  test do
    assert_match "usage", shell_output("#{bin}/swiftlet --help")
    # An explicit --help exits 0 since 0.2.0.
    assert_match "usage", shell_output("#{bin}/swiftlet-server --help")
    assert_match version.to_s, shell_output("#{bin}/swiftlet --version")
  end
end
