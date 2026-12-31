#if Generator
    import OpenAPI_Interface_Command
#endif

@main enum Entry {
}

#if Generator
    extension Entry {
        static func main() async throws(OpenAPI.Generator.Command.Error) {
            guard Array(CommandLine.arguments.dropFirst()) == ["generate"] else { await OpenAPI.Generator.Command.main() }
            var command = OpenAPI.Generator.Command.Generate()
            command.places = .init(description: "Tests/Fixtures/checkout_orders_v2.json")
            try await command.run()
        }
    }
#else
    extension Entry {
        static func main() {
            print("Run with --traits Generator.")
        }
    }
#endif
