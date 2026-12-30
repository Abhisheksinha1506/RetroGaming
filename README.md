# Retro Game Compilations
A curated collection of classic retro game compilations featuring emulated titles with modern launcher interfaces.

![retro-game-compilations Architecture](docs/architecture.svg)

<details>
<summary>Technical Architecture &amp; Audit Flowchart (Mermaid)</summary>

```mermaid
flowchart TB
    subgraph Entry["1. Entry & Interface (VBScript/Batchfile)"]
        UI["Root Entry"]
    end
    subgraph Core["2. Audited Code Modules"]
        Logic["Sonic The Hedgehog, Sonic Delta Reloded, James Pond Deadliest Ca"]
    end
    subgraph Data["3. State, Assets & Integrations"]
        Store["Local Runtime"]
        Audit["[AUDIT] No automated test suite detected"]
    end
    UI -->|"Invokes / Events"| Logic
    Logic -->|"Reads / Writes"| Store
    Logic -.->|"Audit Finding"| Audit
```

</details>

## 🎮 Collection Overview

This repository contains three distinct retro gaming projects, each designed to preserve and enhance classic gaming experiences through modern emulation technology:

- **Sonic The Hedgehog** - NES bootleg edition with custom packaging
- **Sonic Delta Reloaded** - Enhanced ROM hack with improved features  
- **James Pond Deadliest Catch Collection** - Complete series compilation

---

## 📦 Projects

### 1. Sonic The Hedgehog (NES Edition)
**Type**: NES Bootleg Game Wrapper  
**Emulator**: Mesen  
**Developer**: Hummer Team/Somari Team (Original), Violet (Wrapper)

#### Features
- Complete NES bootleg version of Sonic the Hedgehog
- Custom box art and packaging
- VBS2EXE compiled launcher for easy execution
- Preserved authentic bootleg gaming experience

#### Files
- `Sonic the Hedgehog NES.exe` - Main launcher
- `Sonic the Hedgehog NES Box Art.png` - Custom box art
- `code/` - Source code and assets
- `Credits.txt` - Attribution information

---

### 2. Sonic Delta Reloaded  
**Type**: ROM Hack Launcher  
**Emulator**: Kega Fusion  
**ROM Hack**: Esrael Neto  
**Interface**: ClickTeam Fusion

#### Features
- Enhanced Sonic ROM hack with new levels and mechanics
- AI-generated interface artwork
- ClickTeam Fusion-based launcher system
- Full Sega Genesis emulation support

#### Files
- `Sonic Delta Reloaded Origins.exe` - Main launcher
- `code/` - Source code and project files
- `Credits.txt` - Attribution and credits

---

### 3. James Pond Deadliest Catch Collection
**Type**: Multi-Game Compilation  
**Emulator**: Kega Fusion  
**Interface**: ClickTeam Fusion 2.5+  
**Games**: 4 Complete James Pond Titles

#### Included Games
1. **James Pond** - Original underwater adventure
2. **James Pond 2** - Codename: RoboCod  
3. **James Pond 3** - Operation Starfish
4. **James Pond Fits** - Puzzle spinoff

#### Features
- Unified launcher with game selection interface
- Custom background music and sound effects
- Sega-style game selection background
- Individual batch files for each game
- Video codec support for enhanced media

#### Files
- `James Pond Deadliest Catch Collection.exe` - Main launcher
- `Fusion.exe` - Kega Fusion emulator
- `Fusion.ini` - Emulator configuration
- `pond*.bat` - Individual game launchers
- `pondgames/` - Game ROMs and assets
- `Video Codec/` - Media support files
- `History.txt` - Detailed project history
- `Readme.txt` - Kega Fusion manual

---

## 🛠️ Technical Specifications

### Emulation Technology
- **Kega Fusion**: Primary emulator for Sega Genesis/MegaDrive titles
  - High-accuracy emulation
  - Support for Sega CD, 32X, and Master System
  - Advanced video and audio options
  - Netplay capabilities
- **Mesen**: NES emulator for Sonic bootleg
  - Cycle-accurate emulation
  - Extensive debugging features
  - High-quality video processing

### Development Tools
- **ClickTeam Fusion**: Modern launcher interfaces
- **VBS2EXE**: Script compilation for Windows executables
- **Custom Batch Scripts**: Game-specific launchers

### System Requirements
- Windows OS (recommended)
- DirectX 7.0 or higher
- Modern graphics card for optimal performance
- 16-bit or 32-bit color depth

---

## 🚀 Quick Start

1. **Navigate to your desired game folder**
2. **Run the main executable**:
   - `Sonic the Hedgehog NES.exe` for Sonic NES
   - `Sonic Delta Reloaded Origins.exe` for Sonic Delta
   - `James Pond Deadliest Catch Collection.exe` for James Pond collection
3. **Use the launcher interface** to select and play games
4. **Configure emulator settings** through the provided options

### Individual Game Launch (James Pond)
For direct access to specific James Pond games:
```batch
pond1.bat    # James Pond 1
pond2.bat    # James Pond 2  
pond3.bat    # James Pond 3
pondfitt.bat # James Pond Fits
```

---

## 🎯 Key Features

### Unified Experience
- Modern launcher interfaces for classic games
- Consistent user experience across all titles
- Easy game selection and configuration

### Preservation Focus
- Authentic emulation of original hardware
- Preservation of rare bootleg and hack versions
- Documentation of gaming history

### Enhanced Functionality
- Custom artwork and packaging
- Background music and sound effects
- Video codec support for media content
- Netplay capabilities (where supported)

---

## 📚 Documentation

- **Kega Fusion Manual**: `James Pond Deadliest Catch Collection/Readme.txt`
- **Project History**: `James Pond Deadliest Catch Collection/History.txt`
- **Credits**: Individual `Credits.txt` files in each project folder

---

## 🤝 Credits

### Sonic The Hedgehog (NES)
- **Original Game**: SEGA
- **Bootleg**: Hummer Team/Somari Team
- **Patch**: Terwilf
- **Wrapper Code**: Violet
- **Box Art**: Violet (with Sonic Improvement Hack assets)

### Sonic Delta Reloaded
- **ROM Hack**: Esrael Neto
- **Original Games**: SEGA/Sonic Team
- **App Code**: Violet
- **Interface Art**: AI-generated

### James Pond Collection
- **Games**: Electronic Arts (EA)
- **Main Program**: ClickTeam Fusion 2.5+
- **Emulator**: Kega Fusion
- **Logo Design**: HeW00
- **Code & Additional Art**: Violet
- **Button/Keyboard Art**: Plants vs Zombies (EA/PopCap), Toem A Photo Adventure
- **Art Rips**: Saadexe (PVZ), bdeggers (TAPA)

---

## 🔧 Configuration

### Emulator Settings
Configuration files are provided for optimal performance:
- `Fusion.ini` - Kega Fusion settings
- Individual game configurations through launcher interfaces

### Video Options
- Multiple resolution modes
- Aspect ratio preservation
- Full-screen and windowed modes
- VSync support

### Audio Options  
- High-quality sound emulation
- Multiple sample rates
- Sound filtering options
- Audio logging capabilities

---

## 📄 License

This collection maintains respect for original intellectual property while providing preservation and access to classic gaming experiences. All original games remain the property of their respective copyright holders.

---

## 🐛 Support

For technical issues:
1. Check individual game documentation
2. Verify emulator configuration
3. Ensure system requirements are met
4. Consult Kega Fusion manual for advanced troubleshooting

---

**Last Updated**: 2025  
**Collection Curator**: Violet  
**Preservation Focus**: Classic Gaming History & Modern Accessibility
