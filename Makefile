APP     := SpotifyBar
BUNDLE  := $(APP).app
BINARY  := .build/release/$(APP)

.PHONY: build install clean

build:
	swift build -c release
	@rm -rf $(BUNDLE)
	@mkdir -p $(BUNDLE)/Contents/MacOS
	@cp $(BINARY) $(BUNDLE)/Contents/MacOS/
	@cp Resources/Info.plist $(BUNDLE)/Contents/
	@echo "→ $(BUNDLE) 빌드 완료"

install: build
	@rm -rf /Applications/$(BUNDLE)
	@cp -r $(BUNDLE) /Applications/
	@echo "→ /Applications/$(BUNDLE) 설치 완료"

clean:
	rm -rf .build $(BUNDLE)
