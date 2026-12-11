import FaceRecognitionKit
import UIKit

// Shift start check. Engine calls run on the worker queue, so the callback comes back there too.
enum Check {
    static let license = "PUT_YOUR_KEY_HERE" // don't commit this

    static func start(_ done: @escaping (Int) -> Void) {
        FaceEngine.shared.start(license: license, onDone: done)
    }

    static func compare(_ a: UIImage, _ b: UIImage, _ done: @escaping (Float?) -> Void) {
        FaceEngine.shared.worker.async {
            let x = CameraFrameUtils.enginePreparedImage(a)
            let y = CameraFrameUtils.enginePreparedImage(b)
            guard let fx = FaceDetector.detect(x).first,
                  let fy = FaceDetector.detect(y).first,
                  let tx = FaceDetector.template(x, face: fx),
                  let ty = FaceDetector.template(y, face: fy) else {
                done(nil)
                return
            }
            done(FaceDetector.similarity(tx, ty))
        }
    }
}
