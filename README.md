# Papyrus Homebrew tap

This cask is a placeholder and cannot install Papyrus until a release is published.

## Publish a release

1. Prepare `papyrus.app` for distribution. Sign it with a Developer ID certificate and submit it to Apple for notarization.
2. Package the app in a ZIP named `papyrus-VERSION.zip`, with `papyrus.app` at the ZIP root.
3. Create a GitHub release in this repository tagged `vVERSION` and upload the ZIP.
4. In `Casks/papyrus.rb`, replace `0.0.0` with the release version and replace the zero checksum with the output of:

   ```sh
   shasum -a 256 papyrus-VERSION.zip
   ```

5. Check that the URL and app name match the uploaded archive. Add an architecture restriction if the release does not support both Apple silicon and Intel Macs.
6. Commit and push the updated cask.

The app currently targets macOS 26.6 or later. The cask checks for macOS Tahoe (26) or later, but does not enforce the 26.6 minor version.

Once the release and cask are ready, install with:

```sh
brew install --cask yassinmziya/tap/papyrus
```
