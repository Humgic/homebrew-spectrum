# Homebrew · Musical Spectrum

[Formula](Formula/spectrum.rb) · [Analyzer source](https://github.com/Humgic/musical-spectrum) · [中文使用说明](https://github.com/Humgic/musical-spectrum/blob/main/README.md) · [Benchmarks](https://github.com/Humgic/musical-spectrum/blob/main/docs/performance.md)

This tap installs **Musical Spectrum**, a C++ command-line tool that turns audio into pitch-labelled PNG spectrograms. The two commands `msa` and `spectrum_analyzer` run the same program.

[![Musical Spectrum rendering of three reference pitches, a sequence of notes and a rising sweep.](https://raw.githubusercontent.com/Humgic/musical-spectrum/main/docs/octaves.png)](https://github.com/Humgic/musical-spectrum/blob/main/examples/octaves.py)

## Install the current analyzer

Use the fully qualified formula name to select this tap. The corrected FFT and PNG pipeline is on the **HEAD** channel.

```sh
brew tap humgic/spectrum
brew install --HEAD humgic/spectrum/spectrum
msa --version
msa --help
```

| Channel | Source | What to expect |
| --- | --- | --- |
| `--HEAD` | [main](https://github.com/Humgic/musical-spectrum/tree/main) | Real-input FFT, libpng output, pitch labels and the optional fast PNG mode. |
| Default | [v3.0.0](https://github.com/Humgic/musical-spectrum/tree/v3.0.0) | Historical OpenCV build. This version predates the FFT repair and can produce empty spectra. |

## Render a phrase

Replace `take.wav` with an audio file on your machine. This example selects five seconds starting at 1.5 seconds, then writes a PNG spanning four octaves.

```sh
msa take.wav phrase.png -b 1.5 -d 5 -l C3 -u C7
```

For an input with known pitches, use the [eight-second example](https://github.com/Humgic/musical-spectrum/blob/main/README.en.md). To check the installation, run `brew info humgic/spectrum/spectrum` and `brew test humgic/spectrum/spectrum`. The HEAD test runs the analyzer on a WAV fixture and checks the PNG signature.

## 中文速览

这个仓库负责 Homebrew 安装，算法、示例音频生成脚本和性能测试在[主项目](https://github.com/Humgic/musical-spectrum)。请使用上面的 `--HEAD` 命令安装修复后的版本。默认通道仍固定在 v3.0.0，早于频谱计算修复。安装后可用 `msa` 或 `spectrum_analyzer`，两者调用同一程序。
