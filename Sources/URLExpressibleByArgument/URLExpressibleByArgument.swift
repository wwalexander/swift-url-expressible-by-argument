import ArgumentParser
import Foundation

extension URL: @retroactive ExpressibleByArgument {
    public init(argument: String) {
        self.init(filePath: argument)
    }
}
