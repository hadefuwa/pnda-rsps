# Changelog

All notable changes to the PNDA RSPS project.

## [1.0.0] - 2024

### Added

#### Project Structure
- Created root project directory structure with `server/`, `client/`, and `cache/` directories
- Set up Maven project structure for both server and client components
- Created standard Maven directory layout (`src/main/java`, `src/main/resources`)

#### Build Configuration
- Added Maven `pom.xml` for server project with dependencies:
  - Netty (network communication)
  - Gson (JSON parsing)
  - SLF4J/Logback (logging)
  - MySQL Connector (database support)
  - HikariCP (connection pooling)
  - Apache Commons (utilities)
- Added Maven `pom.xml` for client project with dependencies:
  - Netty (network communication)
  - Gson (JSON parsing)
- Configured Maven compiler plugin for Java 11
- Configured Maven shade plugin for creating executable JARs

#### Configuration Files
- Created `server.properties` with localhost settings:
  - Server host/port configuration (127.0.0.1:43594)
  - World settings
  - Game settings (experience rates, loot rates)
  - Cache path configuration
  - Database settings (commented out)
  - Logging configuration
- Created `client.properties` with connection settings:
  - Server connection (127.0.0.1:43594)
  - Client display settings
  - Cache path configuration
- Created `logback.xml` for server logging configuration

#### Scripts
- Added `server/run.bat` - Windows batch script for compiling and running server
- Added `client/run.bat` - Windows batch script for compiling and running client
- Scripts include Java version checking and error handling

#### Documentation
- Created `README.md` with comprehensive setup guide:
  - Prerequisites and installation instructions
  - Project structure overview
  - Step-by-step setup instructions
  - Instructions for obtaining Kronos server base
  - Instructions for obtaining OSRS cache files
  - Configuration guides
  - Running server and client instructions
  - LAN play setup for family
  - Troubleshooting section
  - Resource links
- Created `RESOURCES.md` - Development resources directory:
  - Protocol documentation links
  - Game mechanics documentation
  - Development resources and tools
  - Community forums
  - Server sources and releases
  - Quick reference by task
- Created `CHANGELOG.md` - This file

#### Directories
- Created `server/logs/` directory for server log files
- Created `cache/` directory for OSRS cache files

### Technical Details
- Java version: 11
- Maven build system
- Standard RSPS port: 43594
- Default server host: 127.0.0.1 (localhost)
- Cache path: relative path to `../cache`

### Notes
- Project structure is ready for server and client source code integration
- Configuration files are pre-configured for local development
- All dependencies are defined and ready to download via Maven
- Documentation includes links to external resources for obtaining server bases and cache files

