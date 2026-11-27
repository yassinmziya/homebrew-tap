# Papyrus releases

The Papyrus cask is a placeholder and cannot install the app until a release is published.

## Publish a release

1. Prepare `papyrus.app` for distribution. Sign it with a Developer ID certificate and submit it to Apple for notarization.
2. Package the app in a ZIP named `papyrus-VERSION.zip`, with `papyrus.app` at the ZIP root.
3. Create a GitHub release in this repository tagged `papyrus-vVERSION` and upload the ZIP.
4. In `Casks/papyrus.rb`, replace `0.0.0` with the release version and replace the zero checksum with the output of:

   ```sh
   shasum -a 256 papyrus-VERSION.zip
   ```

5. Check that the URL and app name match the uploaded archive. Add an architecture restriction if the release does not support both Apple silicon and Intel Macs.
6. Commit and push the updated cask.

A Git tag is a named marker for a commit. GitHub associates each release with a tag. Use an app-specific name so different apps can each have a version 1.0.0 without sharing a tag. For example, Papyrus 1.0.0 uses the tag `papyrus-v1.0.0` and the asset `papyrus-1.0.0.zip`. The cask uses its version to construct that release URL.

The app currently targets macOS 26.6 or later. The cask checks for macOS Tahoe (26) or later, but does not enforce the 26.6 minor version.

Once the release and cask are ready, install with:

```sh
brew install --cask yassinmziya/tap/papyrus
```
