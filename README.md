# Notification UI

Stacked corner notices and important banners with animated lifetime bars.

## Usage

LocalScript: `local notices = require(script.Parent.Notifications).new(game.Players.LocalPlayer:WaitForChild("PlayerGui"), false)`; call `notices:Push("Saved successfully", 3, "Good")` or `notices:Push("Round starting", 4, "Info", true)`. Call Destroy on teardown.

## Scope

Generic UI recreation of the original stack/card pattern. Fixed card height; long text truncates. No original textures, fonts or remote events.

## Studio checks

Push multiple notices, important banners, long text and reduced-motion mode; destroy during animation; inspect phone layout.

## Source

Adapted from The Last Shift: `src/client/UI/NotificationUI.lua`. Standalone extraction/refactoring and examples prepared with AI assistance. Review before publishing; no license assigned. Studio runtime validation is pending.
