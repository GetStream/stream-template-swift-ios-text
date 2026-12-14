# swift-ios-text

The `swift-ios-text` template of the Stream CLI: a SwiftUI app for a Stream
Agents text agent.

    getstream init --template swift-ios-text

The CLI downloads the `main` branch of this repository and writes its files into
the project. Files and directories marked `export-ignore` in `.gitattributes`
are not part of the template.

## Template format

Every path, and the content of each file that ends in `.tmpl`, is a Go
template. The `.tmpl` suffix is removed. Other files are copied as they are.

Values: `.Name` (the name of the project directory) and `.Agent` (the name of
the project's agent, or `my-agent`).

Functions: `pascal`, `camel`, `snake`, `kebab`, `lower`, `upper`, and
`swiftModule` (`pascal`, made a valid name for a Swift module).

## Render the template locally

    git archive HEAD | tar -x -C /tmp/template
    getstream init --template swift-ios-text --template-dir /tmp/template
