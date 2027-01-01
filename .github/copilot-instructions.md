# Copilot Instructions for KoDokuWiki

## Build, Test, and Lint
- **Run all tests**: `cucumber`
- **Run specific test**: `cucumber features/hello_world.feature`
- **Build**: This is a KoReader plugin; there is no formal build step. The plugin is composed of Lua scripts that are read directly by the KoReader application.

## High-Level Architecture
The project follows a modular structure to separate concerns of the DokuWiki interaction:
- **Client Layer (`dokuwiki_client.lua`)**: Handles the low-level JSONRPC communication with the DokuWiki API.
- **Management Layer (`dokuwiki_manager.lua`)**: Manages the high-level logic, including:
    - Wiki source registration (multiple separate sources).
    - Caching of wiki pages upon fetch.
    - Re-caching logic for online status.
- **UI Layer (`dokuwiki_browser.lua`)**: Manages the user interface and navigation within the wiki.
- **Metadata (`_meta.lua`)**: Defines the plugin's identity (name, description, icons) for KoReader integration.

## Key Conventions
- **Language**: Plugin logic is written in Lua.
- **Testing**: Tests are written in Gherkin (Cucumber) and implemented in Ruby.
- **Modularity**: Keep API interaction logic separate from UI and state management logic.
- **Task Tracking**: Use `TODO.md` to track development progress and feature implementation.
- **Metadata**: Always ensure `_meta.lua` is updated when changing plugin-wide information.
