# Musical Spectrum for Homebrew

[Formula](Formula/spectrum.rb) · [Source](https://github.com/Humgic/musical-spectrum) · [中文使用说明](https://github.com/Humgic/musical-spectrum/blob/main/README.md) · [Benchmarks](https://github.com/Humgic/musical-spectrum/blob/main/docs/performance.md)

Musical Spectrum renders pitch-labelled PNG spectrograms from audio files. This tap installs [version 3.2.0](https://github.com/Humgic/musical-spectrum/releases/tag/v3.2.0) by default. The commands `msa` and `spectrum_analyzer` run the same program.

[![Three A notes, an FM arpeggio and an exponential sweep plotted by Musical Spectrum.](https://raw.githubusercontent.com/Humgic/musical-spectrum/v3.2.0/docs/octaves.png)](https://github.com/Humgic/musical-spectrum/blob/v3.2.0/examples/octaves.py)

## Install and test

```sh
brew tap humgic/spectrum
brew install humgic/spectrum/spectrum
msa --version
brew test humgic/spectrum/spectrum
```

If Homebrew requests trust, review the [formula](Formula/spectrum.rb) and run `brew trust --formula humgic/spectrum/spectrum` before installing.

The formula builds the [versioned source package](https://github.com/Humgic/musical-spectrum/releases/download/v3.2.0/musical-spectrum-3.2.0.tar.gz) and verifies its [SHA-256 checksum](https://github.com/Humgic/musical-spectrum/releases/download/v3.2.0/SHA256SUMS). The installation test synthesizes a 440 Hz tone and verifies the PNG signature and dimensions.

For a development build, use `brew install --HEAD humgic/spectrum/spectrum` on a fresh installation.

## Render a known signal

```sh
curl -fLO https://github.com/Humgic/musical-spectrum/releases/download/v3.2.0/octaves.wav
msa octaves.wav octaves.png -l C2 -u C9 -s 160 -n 8192
```

For a stereo recording, use `msa take.wav right.png --channel 2 -b 1.5 -d 5` to inspect five seconds of the right channel. See the [CLI guide](https://github.com/Humgic/musical-spectrum/blob/v3.2.0/README.en.md) for frequency bounds, directory mode and FFT settings.

## 中文速览

上面的命令安装稳定版。如果 Homebrew 提示需要信任第三方配方，核对配方后可运行 `brew trust --formula humgic/spectrum/spectrum`，再执行安装命令。程序按块读取音频，可选择声道，也可按音名限定频率范围。示例音频由[公开脚本](https://github.com/Humgic/musical-spectrum/blob/v3.2.0/examples/octaves.py)合成，前三个音分别是 A3、A4 和 A5。运行 `brew test humgic/spectrum/spectrum` 可以检查已安装的程序能否生成频谱图。
