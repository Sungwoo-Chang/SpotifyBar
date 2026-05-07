# SpotifyBar

macOS 메뉴바에 Spotify 현재 재생곡을 실시간으로 표시하는 경량 앱입니다.

```
♫ Artist - Track Title
```

## 설치

### Homebrew (tap)

```bash
brew tap YOUR_GITHUB_USERNAME/spotifybar
brew install --cask spotifybar
```

### 수동 설치

[Releases](../../releases)에서 `SpotifyBar.zip`을 다운로드 후 압축 해제 → `/Applications`으로 이동.

처음 실행 시 보안 경고가 뜨면:

```bash
xattr -cr /Applications/SpotifyBar.app
```

## 직접 빌드

```bash
git clone https://github.com/YOUR_GITHUB_USERNAME/SpotifyBar
cd SpotifyBar
make install
```

## Homebrew tap 설정 (배포자용)

1. `homebrew-spotifybar` GitHub 저장소 생성
2. `Casks/spotifybar.rb` 작성:

```ruby
cask "spotifybar" do
  version "1.0.0"
  sha256 "REPLACE_WITH_SHA256_OF_ZIP"

  url "https://github.com/YOUR_GITHUB_USERNAME/SpotifyBar/releases/download/v#{version}/SpotifyBar.zip"
  name "SpotifyBar"
  desc "Spotify now-playing in the macOS menu bar"
  homepage "https://github.com/YOUR_GITHUB_USERNAME/SpotifyBar"

  app "SpotifyBar.app"
end
```

SHA256은 다음으로 확인:
```bash
shasum -a 256 SpotifyBar.zip
```

## 요구사항

- macOS 13+
- Spotify 데스크탑 앱
