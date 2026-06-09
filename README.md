# Neura AI Chatbot

Neura is a Flutter-based AI assistant app with a FastAPI backend. The app supports conversational answers, web-search grounding, source ranking, streamed chatbot responses over WebSockets, and image generation through the Vyro image API.

## Features

- Flutter frontend for mobile, desktop, and web targets
- FastAPI backend with REST and WebSocket chat endpoints
- Tavily-powered web search
- Source extraction with Trafilatura
- Semantic source ranking with Sentence Transformers
- Gemini-powered answer generation
- Vyro image generation from text prompts
- Markdown rendering for AI responses

## Tech Stack

- Frontend: Flutter, Dart
- Backend: FastAPI, Python
- AI: Google Gemini, Sentence Transformers
- Search: Tavily
- Image generation: Vyro
- Realtime transport: WebSocket

## Project Structure

```text
Neura-AI-chatbot/
  lib/                  Flutter application source
  server/               FastAPI backend
  web/                  Flutter web assets
  android/              Android runner
  ios/                  iOS runner
  linux/                Linux runner
  macos/                macOS runner
  windows/              Windows runner
  test/                 Flutter tests
```

## Requirements

- Flutter SDK 3.8.1 or newer compatible version
- Dart SDK compatible with the Flutter SDK
- Python 3.10 or newer
- Tavily API key
- Google Gemini API key
- Vyro image API key, if using image generation

## Environment Variables

Create a backend environment file at `server/.env`:

```env
TAVILY_API_KEY=your_tavily_api_key
GEMINI_API_KEY=your_gemini_api_key
```

Create a Flutter environment file at the project root, `Neura-AI-chatbot/.env`:

```env
VYRO_IMAGE_API_KEY=your_vyro_image_api_key
```

The Flutter app loads `.env` as an asset, so keep the file at the project root unless you also update `pubspec.yaml`.

## Backend Setup

From the project root:

```bash
cd server
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

On macOS or Linux, activate the virtual environment with:

```bash
source .venv/bin/activate
```

The backend exposes:

- `POST /chat` for non-streaming chat responses
- `WS /ws/chat` for streamed chat responses

## Flutter Setup

From the project root:

```bash
flutter pub get
flutter run
```

For Flutter web:

```bash
flutter run -d chrome
```

## Backend URL

The WebSocket URL is currently configured in `lib/services/chat_web.dart`:

```dart
WebSocket(Uri.parse("ws://10.135.51.56:8000/ws/chat"));
```

Update this value to match the machine running the FastAPI server. For local desktop or web development, this is usually:

```dart
WebSocket(Uri.parse("ws://localhost:8000/ws/chat"));
```

For an Android emulator, use:

```dart
WebSocket(Uri.parse("ws://10.0.2.2:8000/ws/chat"));
```

## Testing

Run Flutter tests with:

```bash
flutter test
```

The backend does not currently include an automated test suite.

## Notes

- The backend downloads the `all-miniLM-L6-v2` Sentence Transformers model on first use.
- Search quality depends on Tavily results and extracted page content.
- Do not commit real API keys or `.env` files to version control.
