# PNDA RSPS - Old School RuneScape Private Server

A complete development environment for running your own Old School RuneScape Private Server (RSPS) that you and your family can play on locally.

## 📋 Table of Contents

- [Prerequisites](#prerequisites)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Obtaining Server Base (Kronos)](#obtaining-server-base-kronos)
- [Obtaining Cache Files](#obtaining-cache-files)
- [Setup Instructions](#setup-instructions)
- [Running the Server](#running-the-server)
- [Running the Client](#running-the-client)
- [Configuration](#configuration)
- [Playing with Family on Local Network](#playing-with-family-on-local-network)
- [Troubleshooting](#troubleshooting)
- [Resources](#resources)

## Prerequisites

Before you begin, ensure you have the following installed:

1. **Java Development Kit (JDK) 11 or higher**
   - Download from [Oracle JDK](https://www.oracle.com/java/technologies/javase-downloads.html) or [OpenJDK](https://openjdk.org/install/)
   - Verify installation: `java -version`

2. **Apache Maven 3.6+**
   - Download from [Maven Download](https://maven.apache.org/download.cgi)
   - Verify installation: `mvn -version`

3. **IntelliJ IDEA (Recommended)**
   - Download from [IntelliJ IDEA](https://www.jetbrains.com/idea/download/)
   - Community Edition is free and sufficient

4. **Git** (for cloning repositories)
   - Download from [Git](https://git-scm.com/downloads)

## Project Structure

```
pnda-rsps/
├── server/                 # Server project
│   ├── src/
│   │   └── main/
│   │       ├── java/       # Server source code
│   │       └── resources/  # Server configuration files
│   ├── pom.xml            # Maven build configuration
│   ├── run.bat            # Server startup script
│   └── logs/              # Server log files
├── client/                 # Client project
│   ├── src/
│   │   └── main/
│   │       ├── java/       # Client source code
│   │       └── resources/  # Client configuration files
│   ├── pom.xml            # Maven build configuration
│   └── run.bat            # Client startup script
├── cache/                  # OSRS cache files directory
├── README.md              # This file
└── RESOURCES.md           # Development resources directory
```

## Getting Started

### Step 1: Clone or Download This Project

If you haven't already, ensure you have this project structure set up. The directory structure should already be created.

### Step 2: Obtain Server Base (Kronos)

You'll need to download a server base to get the actual server code. We recommend **Kronos 184** as it's a stable, well-documented OSRS server base.

#### Option A: Download from rsps.dev Releases

1. Visit [rsps.dev Releases](https://www.rsps.dev/releases)
2. Look for "Kronos 184" or similar OSRS server releases
3. Download the server source code
4. Extract the contents to a temporary folder

#### Option B: Search on Rune-Server Forums

1. Visit [Rune-Server Forums](https://www.rune-server.org/)
2. Search for "Kronos 184" or "OSRS server base"
3. Download from a trusted source
4. Extract the contents

#### Option C: Use Near-Reality Source (Alternative)

If you prefer a more modern revision with recent content:

1. Visit [Near-Reality Source Release](https://runesuite.io/topic/10113-near-realitycom-sourceclientmore-latest-218-revision-dt2-toa-09092024-friendly-for-end-users-now/)
2. Download the source code
3. Extract the contents

#### After Downloading:

1. Copy the server source code files to `server/src/main/java/`
2. Copy any server configuration files to `server/src/main/resources/`
3. Update the `server/pom.xml` if the base uses different dependencies
4. Update the main class path in `server/pom.xml` if needed

### Step 3: Obtain Cache Files

RSPS servers require OSRS cache files to run. Here's how to get them:

#### Option A: OpenRS2 Archive (Recommended)

1. Visit [OpenRS2 Archive](https://archive.openrs2.org/)
2. Navigate to the cache section
3. Download cache files for revision 184 (or your chosen revision)
4. Extract the cache files to the `cache/` directory

#### Option B: Extract from Official OSRS Client

1. Download the official OSRS client
2. Locate the cache directory (usually in `%USERPROFILE%\.runelite\cache` or similar)
3. Copy the cache files to the `cache/` directory

#### Option C: Download Pre-packaged Cache

Some RSPS releases include cache files. Check if your downloaded server base includes cache files.

**Important:** Ensure the cache revision matches your server revision (e.g., revision 184).

### Step 4: Configure Server

1. Open `server/src/main/resources/server.properties`
2. Verify the settings:
   - `server.host=127.0.0.1` (localhost)
   - `server.port=43594` (standard RSPS port)
   - `cache.path=../cache` (relative path to cache directory)

### Step 5: Configure Client

1. Open `client/src/main/resources/client.properties`
2. Verify the settings:
   - `server.host=127.0.0.1` (localhost)
   - `server.port=43594` (must match server port)
   - `cache.path=../cache` (relative path to cache directory)

## Setup Instructions

### Using IntelliJ IDEA

1. **Open IntelliJ IDEA**
2. **File → Open** → Select the `pnda-rsps` folder
3. **Import Maven Projects** when prompted
4. Wait for Maven to download dependencies
5. **File → Project Structure** → Ensure SDK is set to Java 11+

### Using Command Line

1. Open a terminal/command prompt in the project root
2. Navigate to the server directory: `cd server`
3. Build the server: `mvn clean package`
4. Navigate to the client directory: `cd ../client`
5. Build the client: `mvn clean package`

## Running the Server

### Method 1: Using run.bat (Windows)

1. Navigate to the `server/` directory
2. Double-click `run.bat`
3. The server will compile and start automatically

### Method 2: Using Command Line

```bash
cd server
mvn clean package
java -Xmx512m -Xms256m -jar target/pnda-rsps-server-1.0.0.jar
```

### Method 3: Using IntelliJ IDEA

1. Open the server project in IntelliJ
2. Find the main server class (usually `Server.java` or `Launcher.java`)
3. Right-click → **Run 'Server'**

**Expected Output:**
```
Server starting on 127.0.0.1:43594
Server is ready for connections!
```

## Running the Client

### Method 1: Using run.bat (Windows)

1. Ensure the server is running first
2. Navigate to the `client/` directory
3. Double-click `run.bat`
4. The client will compile and launch

### Method 2: Using Command Line

```bash
cd client
mvn clean package
java -Xmx512m -Xms256m -jar target/pnda-rsps-client-1.0.0.jar
```

### Method 3: Using IntelliJ IDEA

1. Open the client project in IntelliJ
2. Find the main client class (usually `Client.java` or `Launcher.java`)
3. Right-click → **Run 'Client'**

## Configuration

### Server Configuration (`server/src/main/resources/server.properties`)

Key settings you may want to modify:

- `server.host` - Server IP address (use `127.0.0.1` for localhost)
- `server.port` - Server port (default: `43594`)
- `experience.rate` - Experience multiplier (default: `1.0`)
- `loot.rate` - Drop rate multiplier (default: `1.0`)
- `cache.path` - Path to cache directory

### Client Configuration (`client/src/main/resources/client.properties`)

Key settings:

- `server.host` - Server IP to connect to
- `server.port` - Server port (must match server)
- `cache.path` - Path to cache directory
- `window.width` / `window.height` - Client window size

## Playing with Family on Local Network

To allow other computers on your local network to connect:

### Step 1: Find Your Local IP Address

**Windows:**
1. Open Command Prompt
2. Type: `ipconfig`
3. Look for "IPv4 Address" (e.g., `192.168.1.100`)

**Mac/Linux:**
1. Open Terminal
2. Type: `ifconfig` or `ip addr`
3. Look for your local IP address

### Step 2: Update Server Configuration

1. Open `server/src/main/resources/server.properties`
2. Change `server.host` from `127.0.0.1` to `0.0.0.0` (listens on all interfaces)
   OR keep it as `127.0.0.1` if you only want localhost access

### Step 3: Update Client Configuration on Other Computers

On each computer that will connect:

1. Copy the client folder to that computer
2. Open `client/src/main/resources/client.properties`
3. Change `server.host` to your server's local IP (e.g., `192.168.1.100`)
4. Ensure `server.port` matches the server port (`43594`)

### Step 4: Configure Firewall

**Windows Firewall:**
1. Open Windows Defender Firewall
2. Click "Allow an app through firewall"
3. Add Java or allow port `43594`

**Router Configuration (Optional):**
If you want to play from outside your home network, you'll need to set up port forwarding on your router for port `43594`.

## Troubleshooting

### Server Won't Start

- **Check Java Installation:** Run `java -version` to verify Java is installed
- **Check Port Availability:** Ensure port `43594` is not in use by another application
- **Check Cache Path:** Verify cache files are in the `cache/` directory
- **Check Logs:** Review `server/logs/server.log` for error messages

### Client Won't Connect

- **Verify Server is Running:** Check that the server started successfully
- **Check IP/Port:** Ensure client configuration matches server settings
- **Check Firewall:** Ensure firewall allows Java connections
- **Check Network:** For LAN play, ensure all devices are on the same network

### Maven Build Errors

- **Check Maven Installation:** Run `mvn -version` to verify
- **Check Internet Connection:** Maven needs to download dependencies
- **Clear Maven Cache:** Delete `~/.m2/repository` and rebuild

### Cache Issues

- **Verify Cache Revision:** Ensure cache revision matches server revision
- **Check Cache Path:** Verify `cache.path` in configuration files
- **Re-download Cache:** Try downloading cache files again

## Resources

For additional help and resources, see [RESOURCES.md](RESOURCES.md) which includes:

- Protocol documentation
- Game mechanics references
- Development tools
- Community forums
- Server sources and releases

### Quick Links

- **Protocol Documentation:** [317 Protocol Wiki](https://rsps.fandom.com/wiki/317_Protocol)
- **OSRS Mechanics:** [osrs-docs.com](https://osrs-docs.com/)
- **RSPS Resources:** [rsps.dev](https://www.rsps.dev/)
- **Community Forums:** [Rune-Server](https://www.rune-server.org/)
- **Server Releases:** [rsps.dev Releases](https://www.rsps.dev/releases)

## Legal Notice

Operating an RSPS without Jagex's consent may constitute copyright infringement. This project is for educational and personal use only. Use responsibly and respect intellectual property rights.

## Support

If you encounter issues:

1. Check the [Troubleshooting](#troubleshooting) section
2. Review server/client logs
3. Consult [RESOURCES.md](RESOURCES.md) for additional resources
4. Seek help on RSPS community forums

---

**Happy Gaming!** 🎮

*Last Updated: 2024*

