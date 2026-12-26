# CUE2CHD — fórmula Homebrew para o tap próprio (devv-gabriel/tap).
# Colocar em Formula/cue2chd.rb do repositório homebrew-tap.
# Compila do código-fonte da release, conferindo o SHA-256.
class Cue2chd < Formula
  desc "Conversor CUE/BIN para CHD e ISO em Rust, zero dependências"
  homepage "https://devv-gabriel.github.io/CUE2CHD/"
  url "https://github.com/devv-gabriel/CUE2CHD/releases/download/v1.4.1/cue2chd-1.4.1-codigo-fonte.zip"
  version "1.4.1"
  sha256 "5ded174270c336951c54b60063137836fae2b197afb6b93101db0a0cbb0d1613"
  license "GPL-3.0-only"

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "--locked"
    bin.install "target/release/cue2chd"
  end

  def caveats
    <<~EOS
      Sem argumentos, o cue2chd abre a GUI nativa (Cocoa/AppKit);
      com comandos, é a CLI completa: cue2chd ajuda
      ISO não guarda áudio: para disco completo com trilhas de
      áudio, converta para CHD.
    EOS
  end

  test do
    assert_match "CUE2CHD 1.4.1", shell_output("#{bin}/cue2chd versao")
  end
end
