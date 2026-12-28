public import JSON

extension PayPal {
    // TRACKING: rule-codes/toolchain-issues#148. Swift 6.4.x crashes on a generic enum with an indirect case in a consumed input.
    public struct Indirect<Value: Hashable & Sendable & JSON.Coded>: Hashable, Sendable, JSON.Coded {
        private var storage: [Value]

        public init(_ value: Value) { storage = [value] }
    }
}

extension PayPal.Indirect {
    public var value: Value {
        get { storage[0] }
        set { storage[0] = newValue }
    }
}

extension PayPal.Indirect {
    public struct Codec: JSON.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var coder: Codec { Codec() }
}

extension PayPal.Indirect.Codec {
    public typealias Input = JSON.Span.Stream
    public typealias Output = PayPal.Indirect<Value>
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> PayPal.Indirect<Value> { .init(try Value.coder.parse(&input)) }

    public func serialize(_ output: borrowing PayPal.Indirect<Value>, into buffer: inout [UInt8]) throws(JSON.Error) {
        try Value.coder.serialize(output.value, into: &buffer)
    }
}
