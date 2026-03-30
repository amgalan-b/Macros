import SwiftSyntax
import SwiftSyntaxMacros

public struct DependencyValueMacro {
}

extension DependencyValueMacro: PeerMacro {

    public static func expansion(
        of node: AttributeSyntax,
        providingPeersOf declaration: some DeclSyntaxProtocol,
        in context: some MacroExpansionContext,
    ) throws -> [DeclSyntax] {
        guard let varDecl = declaration.as(VariableDeclSyntax.self),
              let binding = varDecl.bindings.first,
              let identifier = binding.pattern.as(IdentifierPatternSyntax.self),
              let arguments = node.arguments?.as(LabeledExprListSyntax.self),
              let keyPathExpr = arguments.first?.expression
        else {
            return []
        }

        let name = identifier.identifier.text

        return [
            "private let _\(raw: name) = Dependency(\(keyPathExpr))",
        ]
    }
}

extension DependencyValueMacro: AccessorMacro {

    public static func expansion(
        of node: AttributeSyntax,
        providingAccessorsOf declaration: some DeclSyntaxProtocol,
        in context: some MacroExpansionContext,
    ) throws -> [AccessorDeclSyntax] {
        guard let varDecl = declaration.as(VariableDeclSyntax.self),
              let binding = varDecl.bindings.first,
              let identifier = binding.pattern.as(IdentifierPatternSyntax.self)
        else {
            return []
        }

        let name = identifier.identifier.text

        return [
            "get { _\(raw: name).wrappedValue }",
        ]
    }
}
