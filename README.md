# iOS example: shift start check

Makes sure the right worker starts a shift on a shared device. I put this together in Swift for iOS.

Worker captures at the tablet, match runs against the roster photo, and the shift starts.

Face matching is done by the FaceOnLive engine. This project only wires it up.

## How to run it

1. Make a new iOS app in Xcode and copy the Swift files in.
2. Add `facerecognitionsdk.framework` to the target as Embed & Sign.
3. Fill in the license in `Check.swift` and run on an iPhone.

## Files

- `Check.swift`

## Gotchas

The engine calls are slow enough that they should never run on the main queue.

Feel free to copy any of this into your own project.
