import Dependencies

/// Declares a dependency value as a computed property with immutable backing storage.
///
/// The `@Dependency` property wrapper generates mutable `var` backing storage,
/// which breaks strict `Sendable` conformance on the enclosing type. This macro
/// expands to a `let` binding plus a computed getter — making it safe for `Sendable` types.
///
/// ```swift
/// @DependencyValue(\.logger)
/// private var logger: LoggerAdapter
/// ```
///
/// Expands to:
///
/// ```swift
/// private let _logger = Dependency(\.logger)
/// private var logger: LoggerAdapter {
///     get { _logger.wrappedValue }
/// }
/// ```
@attached(peer, names: prefixed(`_`))
@attached(accessor)
public macro DependencyValue<Value>(
    _ keyPath: KeyPath<DependencyValues, Value>
) = #externalMacro(module: "MacrosPlugin", type: "DependencyValueMacro")
