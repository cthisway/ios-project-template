

XCODE_PROJECT=EliTemplate.xcodeproj
SCHEME=EliTemplateApp

# Build 用 generic（不需實體裝置）
BUILD_DESTINATION=generic/platform=iOS Simulator

# Test 要具體裝置；自動抓第一台可用 iPhone 的 id
TEST_DEVICE_ID := $(shell xcrun simctl list devices available | awk -F'[()]' '/iPhone/ {print $$2; exit}')
TEST_DESTINATION=platform=iOS Simulator,id=$(TEST_DEVICE_ID)

ifeq ($(strip $(TEST_DEVICE_ID)),)
  TEST_DESTINATION=platform=iOS Simulator,name=iPhone 15
endif

setup:
	which xcodegen >/dev/null 2>&1 || brew install xcodegen
	which swiftlint >/dev/null 2>&1 || brew install swiftlint
	which swiftformat >/dev/null 2>&1 || brew install swiftformat
	which xcpretty >/dev/null 2>&1 || gem install xcpretty

generate:
	xcodegen generate --spec project.yml

build:
	@set -o pipefail; xcodebuild -project $(XCODE_PROJECT) -scheme $(SCHEME) -destination "$(BUILD_DESTINATION)" build | xcpretty; exit $${PIPESTATUS[0]}

test:
	@set -o pipefail; xcodebuild -project $(XCODE_PROJECT) -scheme $(SCHEME) -destination "$(TEST_DESTINATION)" test | xcpretty; exit $${PIPESTATUS[0]}

lint:
	swiftlint

format:
	swiftformat .

ci: lint build test

