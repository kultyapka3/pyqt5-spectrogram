# Spectrogram Visualizer

A real-time audio spectrogram and waveform visualizer built with Python, using ModernGL for GPU-accelerated rendering 
and PyQt5 for the GUI. The app supports both microphone input and audio file playback, displaying a live spectrogram 
with frequency and time axes, alongside a waveform view.

![Spectrogram Screenshot](screenshots/spec.jpg "Spectrogram")

---

## Features

- **Real-time Spectrogram**: GPU-accelerated rendering using ModernGL and `inferno` colormap.
- **Waveform Display**: Visualizes the raw audio signal in real time.
- **Dual Input Support**:
  - Microphone input (default)
  - Audio file playback (via `librosa`, supports MP3, WAV, etc.)
- **Interactive UI**:
  - Time axis ticks (every 0.05s and 1s)
  - Frequency axis markers (every 2000 Hz)
  - Labeled axes with dynamic text rendering using FreeType
- **Clean OpenGL Rendering**: Custom shaders for efficient 2D rendering.
- **Configurable Parameters**: Sample rate, window size, hop size, etc., defined in `config.py`.

---

## Technologies Used

- **Python 3.12.7**
- **Graphics**: `moderngl` + `PyQt5` (QOpenGLWidget)
- **Audio I/O**: `pyaudio`, `librosa`, `audioread`
- **Signal Processing**: `numpy`, `scipy` (via `librosa`)
- **Text Rendering**: `freetype-py`
- **Colormap**: `matplotlib` (`inferno`)
- **Windowing**: Hanning window applied before STFT

---

## Project Structure

```
spectrogram/
    ├───app/                # App's files
    │   ├───main.py         # Entry point
    │   ├───config.py       # Configuration constants
    │   ├───rect.py         # Simple colored rectangles
    │   ├───source.py       # Audio input (file/mic)
    │   ├───spec.py         # Spectrogram renderer (STFT + GPU texture)
    │   ├───text.py         # Text rendering with FreeType
    │   ├───ticks.py        # Axis tick marks
    │   ├───utils.py        # Logger
    │   ├───wave.py         # Waveform renderer
    │   └───window.py       # OpenGL window (PyQt5 + ModernGL)
    ├───audio/              # Sample audio files
    ├───fonts/              # Font files (e.g., Rubik-Regular.ttf)
    ├───requirements.txt    # Python dependencies
    └───Makefile            # Convenience commands
```

---

## Change Audio Source

In main.py, you can switch between microphone and file input:

```python
# Use microphone (default)
self.source = Microphone()

# Or use a file (uncomment and provide path)
# self.source = File('audio/bepop.wav')
```

Supported formats: WAV, MP3, FLAC, etc. (via librosa).

---

## Requirements

Install dependencies via pip:

```bash
pip install -r requirements.txt
```

Some packages (like pyaudio) may require system-level dependencies. On Windows, you can usually install via pip. 
On Linux/macOS, consider:

```bash
sudo apt-get install python3-pyaudio  # Debian/Ubuntu
brew install portaudio && pip install pyaudio  # macOS
```

---

## Usage

1. Run the Main Application:

```bash
make main
```

This runs app/main.py with microphone input by default.

2. Run Other Modes
   - Test Window Rendering:

   ```bash
   make window
   ```
   
   - Test Audio Source:

   ```bash
   make source
   ```

---

## Configuration

Edit config.py to adjust:

```python
WINDOW_WIDTH    = 1280
WINDOW_HEIGHT   = 920
WINDOW_SIZE     = 2048          # FFT window size
HOP_SIZE        = 188           # Step between windows
SAMPLE_RATE     = 22050         # Resampled audio rate
BUFFER_SIZE     = 1024          # Audio buffer chunk size
```

---

## Acknowledgments

- ModernGL – for fast OpenGL rendering in Python.
- Librosa – for audio loading and STFT.
- FreeType – for high-quality text rendering.
- PyQt5 – for window management.
