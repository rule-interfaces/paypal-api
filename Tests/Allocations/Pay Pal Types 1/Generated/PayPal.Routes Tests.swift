#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Pay_Pal_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("PayPal.Indirect.init(_:)", expected: 1) { Benchmark.consume(PayPal.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("PayPal.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try PayPal.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = PayPal.Indirect<Swift.Int64>.coder
                let value = PayPal.Indirect<Swift.Int64>(1)
                var buffer = PayPal.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("PayPal.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
