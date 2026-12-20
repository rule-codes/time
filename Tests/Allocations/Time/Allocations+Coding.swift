#if (os(macOS) || os(Linux)) && !DEBUG
    extension Allocations {
        struct Sink: Encoder, SingleValueEncodingContainer, UnkeyedEncodingContainer {
            struct Keyed<Key: CodingKey>: KeyedEncodingContainerProtocol {
                var codingPath: [any CodingKey] { [] }
                mutating func encodeNil(forKey _: Key) {}
                mutating func encode<T: Encodable>(_: T, forKey _: Key) {}
                mutating func nestedContainer<Nested: CodingKey>(
                    keyedBy _: Nested.Type,
                    forKey _: Key
                ) -> KeyedEncodingContainer<Nested> {
                    KeyedEncodingContainer(Keyed<Nested>())
                }
                mutating func nestedUnkeyedContainer(forKey _: Key) -> any UnkeyedEncodingContainer { Sink() }
                mutating func superEncoder() -> any Encoder { Sink() }
                mutating func superEncoder(forKey _: Key) -> any Encoder { Sink() }
            }

            var codingPath: [any CodingKey] { [] }
            var userInfo: [CodingUserInfoKey: Any] { [:] }
            var count: Swift.Int { 0 }

            func container<Key: CodingKey>(keyedBy _: Key.Type) -> KeyedEncodingContainer<Key> {
                KeyedEncodingContainer(Keyed<Key>())
            }
            func unkeyedContainer() -> any UnkeyedEncodingContainer { self }
            func singleValueContainer() -> any SingleValueEncodingContainer { self }

            mutating func encodeNil() {}
            mutating func encode(_: Swift.Bool) {}
            mutating func encode(_: Swift.String) {}
            mutating func encode(_: Swift.Double) {}
            mutating func encode(_: Swift.Float) {}
            mutating func encode(_: Swift.Int) {}
            mutating func encode(_: Swift.Int8) {}
            mutating func encode(_: Swift.Int16) {}
            mutating func encode(_: Swift.Int32) {}
            mutating func encode(_: Swift.Int64) {}
            mutating func encode(_: Swift.UInt) {}
            mutating func encode(_: Swift.UInt8) {}
            mutating func encode(_: Swift.UInt16) {}
            mutating func encode(_: Swift.UInt32) {}
            mutating func encode(_: Swift.UInt64) {}
            mutating func encode<T: Encodable>(_: T) {}
            mutating func nestedContainer<Nested: CodingKey>(keyedBy _: Nested.Type) -> KeyedEncodingContainer<Nested> {
                KeyedEncodingContainer(Keyed<Nested>())
            }
            mutating func nestedUnkeyedContainer() -> any UnkeyedEncodingContainer { self }
            mutating func superEncoder() -> any Encoder { self }
        }

        struct Source: Decoder, SingleValueDecodingContainer {
            enum Refusal: Swift.Error { case unsupported }

            struct Keyed<Key: CodingKey>: KeyedDecodingContainerProtocol {
                var codingPath: [any CodingKey] { [] }
                var allKeys: [Key] { [] }
                func contains(_: Key) -> Swift.Bool { true }
                func decodeNil(forKey _: Key) -> Swift.Bool { false }
                func decode<T: Decodable>(_: T.Type, forKey _: Key) throws -> T { try Source().decode(T.self) }
                func nestedContainer<Nested: CodingKey>(
                    keyedBy _: Nested.Type,
                    forKey _: Key
                ) -> KeyedDecodingContainer<Nested> {
                    KeyedDecodingContainer(Keyed<Nested>())
                }
                func nestedUnkeyedContainer(forKey _: Key) throws(Refusal) -> any UnkeyedDecodingContainer {
                    throw .unsupported
                }
                func superDecoder() -> any Decoder { Source() }
                func superDecoder(forKey _: Key) -> any Decoder { Source() }
            }

            var codingPath: [any CodingKey] { [] }
            var userInfo: [CodingUserInfoKey: Any] { [:] }

            func container<Key: CodingKey>(keyedBy _: Key.Type) -> KeyedDecodingContainer<Key> {
                KeyedDecodingContainer(Keyed<Key>())
            }
            func unkeyedContainer() throws(Refusal) -> any UnkeyedDecodingContainer { throw .unsupported }
            func singleValueContainer() -> any SingleValueDecodingContainer { self }

            func decodeNil() -> Swift.Bool { false }
            func decode(_: Swift.Bool.Type) -> Swift.Bool { true }
            func decode(_: Swift.String.Type) -> Swift.String { "1" }
            func decode(_: Swift.Double.Type) -> Swift.Double { 1 }
            func decode(_: Swift.Float.Type) -> Swift.Float { 1 }
            func decode(_: Swift.Int.Type) -> Swift.Int { 1 }
            func decode(_: Swift.Int8.Type) -> Swift.Int8 { 1 }
            func decode(_: Swift.Int16.Type) -> Swift.Int16 { 1 }
            func decode(_: Swift.Int32.Type) -> Swift.Int32 { 1 }
            func decode(_: Swift.Int64.Type) -> Swift.Int64 { 1 }
            func decode(_: Swift.UInt.Type) -> Swift.UInt { 1 }
            func decode(_: Swift.UInt8.Type) -> Swift.UInt8 { 1 }
            func decode(_: Swift.UInt16.Type) -> Swift.UInt16 { 1 }
            func decode(_: Swift.UInt32.Type) -> Swift.UInt32 { 1 }
            func decode(_: Swift.UInt64.Type) -> Swift.UInt64 { 1 }
            func decode<T: Decodable>(_: T.Type) throws -> T { try T(from: self) }
        }
    }
#endif
