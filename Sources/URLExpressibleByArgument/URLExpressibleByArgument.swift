import ArgumentParser
import Foundation

// TODO: Remove this comment
extension URL: @retroactive ExpressibleByArgument {
    public init(argument: String) {
        self.init(filePath: argument)
    }
}
