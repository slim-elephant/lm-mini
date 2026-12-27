# Changelog

All notable changes to LM Mini will be documented in this file.

## [1.11.2] - 2026-12-26

- Esperanto voice (beta) for reading replies aloud: Settings → Voice. No Esperanto voice exists yet, so this borrows a Slovak voice and reads the text by Esperanto rules. The download is about 34 MB
- Expanding the tool bar under the message field now says "This model doesn't support tool use" when tools are on but the chosen model can't call them
- Scrolling while a reply is being written now keeps the text where you put it, instead of it sliding up with every new line. Following resumes when you return to the latest words or send again
- Fixes Copy on a selected part of a reply copying a much larger part of the message, starting earlier in the reply
- The status above a reply no longer repeats "Processing prompt", "Using tools" and "Searching" for every search the model makes; each shows once, with the current step last
- More of the app follows the chosen language: the server rows and several descriptions on the Settings page, the greeting and the starter cards on an empty chat were English in every language

## [1.11.1] - 2026-12-19

- New interface languages: Danish and Esperanto (Settings → Language). Both are first translations and are being proofread
- Fixes the Live Activity staying on screen after stopping a reply from an on-device model
- Fixes the tool buttons (Pro Search, Sandbox and others) missing in a chat with an on-device model when the server used before it had a model without tools
- Show Runtime Info now shows speed, token count and time to first token for on-device models
- Long chats with on-device models now drop the oldest turns instead of the reply failing, and a stopped model no longer shows a meaningless error code
- Group chats with on-device participants no longer reset the chat session on every message
- Ollama models that can't think no longer fail with "does not support thinking" when Think is on
- DeepSeek web search and other tools no longer fail with "reasoning_content must be passed back", including when Think is off or DeepSeek was added as a custom server
- Fixes the status above a reply filling up with repeated "Thinking" and "Writing response" lines on Unsloth and similar servers
- Fixes a crash ("Invalid argument(s): 80.0") when web-search source icons had little room, as in portrait on iPhone
- Links that failed to open with "Error while launching" now open in the browser instead
- Choosing a character picture that iOS cannot load now shows a message instead of an error report
- When the image address points at LM Studio instead of ComfyUI, the app now says so
- A harmless text-selection glitch during streaming no longer asks you to report an error

**Connecting to a computer**

- Fixes an address typed without "http://" (for example 192.168.1.20) never connecting from the first setup screens
- When a computer can't be reached, the app now says why in plain words and what to do, instead of showing a technical error. On a phone it also offers to use a model on the phone instead
- The first setup no longer suggests "localhost" as the computer's address on a phone
- Fixes "Connecting…" staying on screen with no way to close it when a second message appeared while the app was checking the server. It now has a Cancel button
- Fixes the model list loading forever when something at the address accepts the connection but never answers
- Searching the network stays smooth on networks where every address answers (some office and guest Wi‑Fi)

## [1.11.0] - 2026-12-12

**Task mode**

- Task mode: give the model a whole job instead of one question. Turn on the Task chip next to the message box (tools must be on) and it writes a plan, then works through it step by step while you watch
- Task mode browses the web in a floating window you can resize or take over yourself, for example to sign in
- Task mode hands back finished files: a spreadsheet (.xlsx) or a PDF document, shown in the chat as a card you can open or share
- Photos now work with on-device vision models (Ministral 3, LFM 2.5 VL, Qwen 3.5, Gemma 4 E4B); see 1.10.17 for the full list of fixes
- The app opens faster: home-screen widget setup and first-launch sign-in no longer hold back the first screen
- Sending a photo no longer freezes the screen while the picture is being resized
- Fixes a crash when attaching a very large file

## [1.10.17] - 2026-12-12

**Photos with on-device models**

- Fixes photos sent to an on-device vision model (Ministral 3, LFM 2.5 VL, Qwen 3.5 4B and larger, Gemma 4 E4B) failing every time with "Failed to format input: Failed to tokenize prompt"
- Fixes every later message in a chat coming back as "(no output — the model returned nothing)" after a photo was sent without any text
- Stopping a reply while the model is still loading no longer leaves "(no output — the model returned nothing)" in the chat
- When the on-device engine fails, the chat says what went wrong in plain words instead of showing the engine's own error as if the model had written it
- A photo message now shows "Reading picture" once the model is loaded, instead of staying on "Loading model"
- Fixes a model disappearing from On-Device Models when its download was interrupted by the app being closed
- Android: photos are read far faster by Ministral 3 and Qwen 3.5. These models now use a vision file made for phones (downloaded automatically the first time a photo is sent) and get a smaller picture
- Android: a vision model that fits the phone for text but not together with its vision file now answers text messages instead of being refused, and says so clearly when a photo is sent

## [1.10.16] - 2026-12-09

**Task mode and Android stability**

- Added Task mode: turn on the Task chip next to the message box (tools must be on) and the model plans the job and works through it step by step
- Task mode can browse the web in a floating window you can watch, resize or take over yourself, for example to sign in. It stays on public sites and never opens addresses on your home network
- Task mode can hand back a spreadsheet (.xlsx) or a PDF document, shown in the chat as a card you can open or share
- Voice and speech models left incomplete by an interrupted download are detected and you are asked to download them again, instead of the app closing
- Voice input no longer waits forever when its speech engine fails to start
- The first setup screens stay responsive while the Wi-Fi network is searched for LM Studio and image servers, and the theme page scrolls from anywhere
- Android: fixes a crash when an on-device chat was reopened after the app had been swiped away
- Android: the News and Stats home screen widgets no longer crash the app
- Android: fixes a crash starting a model download on Android 7
- Android: voice input no longer crashes on phones that hide their speech service from apps
- Android: converting long audio files no longer runs out of memory
- On-device voice and speech models are not started on 32-bit phones; the phone's own voice is used

## [1.10.15] - 2026-11-30

**Table, DeepSeek and output limit fixes**

- Fixes tables showing as rows of pipes when a model writes the line under the header wrong
- Fixes DeepSeek failing with "reasoning_content must be passed back" after a web search or other tool call
- Fixes "Number must be greater than or equal to 1" when Max Output Tokens is 0. Zero now means no limit

## [1.10.14] - 2026-11-28

**Characters in chat: expressions, outfits and scenes**

- Added expressions in chat: a character's face and pose change with the mood of each reply. Import a SillyTavern sprite set (images or a zip), or generate a full set from one picture with your own ComfyUI or AUTOMATIC1111 server (Pro)
- Added character cards: import a SillyTavern character card (PNG, JSON or CHARX) as a persona, then add expressions right away
- Added outfits (Pro): dress the same character in new clothes, described in words or copied from a picture of the clothing, with a preview first. The character can change outfits when the story calls for it, automatically or after asking you
- Added scenes: a picture behind a character's chats, chosen from your photos or generated (Pro)
- Added: show a vision model its character's own look, so it knows what it is wearing
- Added sprite size and position settings, and expressions are made in the background with progress, a queue and a stop button
- Added Reorder personas on the home screen
- Added Find on network for ComfyUI and AUTOMATIC1111 servers, with clearer messages when an address is wrong or the server can't be reached
- Added a warning in Model Parameters when Max Output Tokens doesn't fit in the model's context, and a Reload button when LM Studio has the model loaded with a different context
- Fixes Pro Search and Code Sandbox failures showing as "not enough output tokens". The message now says what went wrong
- Improved: phone and Mac sync personas faster, sending only the ones that changed
- Android: LM Mini no longer requires Wi-Fi hardware, so it can be installed on more tablets and devices

## [1.10.12] - 2026-11-20

**Storage, steadier voice audio, clearer errors**

- Added Storage in Settings (Pro): see how much space chats, models, images and files use, free up leftovers in one tap, or pick exactly what to delete
- Fixes deleted chats leaving their messages on the device
- Improved audio in voice chat and read aloud: the app no longer re-configures audio on every turn, which could move the sound from AirPods or headphones to the phone speaker
- Fixes "Context ran out" on long LM Studio chats that still had room. The message now shows the context LM Studio really has loaded, and can reload the model with your setting
- Fixes the server address you typed being replaced by one found on your network, and adds Save anyway for a server that is off right now
- Fixes a model downloaded in the background on Android not showing up when you reopen the app
- Improved: embedding models are hidden from the chat model list
- Improved: clearer messages when a server is not the type you picked, when a model asks for a tool it does not have, and when your server is still busy with the previous message
- Improved: long chats open faster on Apple Watch
- LM Mini Home: forwards every ComfyUI and A1111 request from Comfy Mini, with a switch for installing nodes and models from your phone

## [1.10.11] - 2026-11-14

**Keep thinking in context**

- Added Keep thinking in context in Model Parameters for LM Studio: turn it off so the thinking from earlier replies isn't sent back with every message, which saves context with models that re-read old thinking

## [1.10.10] - 2026-11-05

**MLX folder import, Pro pricing and unlock fixes**

- Fixes importing an MLX model folder, which failed for every folder outside the app
- Changed: importing your own model (GGUF or MLX) is free for one model
- Fixes Pro staying locked after buying until you restarted the app
- Improved every upgrade dialog shows the same lowest price, the yearly plan per month, in your local currency
- Fixes the monthly price showing in US dollars outside the US
- Fixes the usage popup showing a different time in its title and its card
- Fixes Take photo in the attach menu sometimes crashing
- Improved Chinese translation, thanks to illava

## [1.10.8] - 2026-10-28

**About you, image prompt styles, LM Studio and Unsloth fixes**

- Added About you in Settings: your name and a few words about yourself, sent with every chat so you don't have to introduce yourself (free)
- Added: choose how the AI writes image prompts for each image server (ComfyUI, A1111, on-device), for example natural sentences for Flux or Krea
- Improved the support dialog shows what Pro adds and its lowest monthly price, with Lifetime still offered
- Fixes LM Studio chats failing with "not found" on servers without the new chat API; LM Mini now falls back automatically
- Fixes Unsloth loading or downloading Q4_K_M instead of the quant you picked, including models in LM Studio's folder

## [1.10.7] - 2026-10-26

**Home share: direct Wi-Fi, choose your Mac's model, smoother sync**

- Added a direct Wi-Fi connection between your phone and Mac on the same network: faster, encrypted, and works without internet, with the relay as a fallback
- Added: pick any model downloaded on your Mac from your phone, and your Mac switches to it
- Added Keep Mac awake while sharing and Open LM Mini at login on the Mac
- Added a Get a model button on the Mac sharing screen when no model is downloaded
- Improved chat sync between your phone and Mac: only changes are sent, pictures and memories come along, edits and deletions sync, and deleted personas and memories stay deleted
- Improved big models on your Mac get time to load, and your phone shows when your Mac is still loading
- Improved shared Mac models use a 16K context (8K on 8 GB Macs)
- Improved your phone suggests updating LM Mini on your Mac when it's out of date
- Improved Remote Access now says how your connection is protected
- Improved messages when your Mac's pairing changed and you need to scan the new QR code
- Changed glass effects are off by default on new installs; turn them on in Appearance
- Fixes chats with your Mac's models failing when Tool Use is off, in group chats and in Arena
- Fixes your phone showing no model right after pairing with your Mac
- Fixes your Mac showing Ready with no model to share
- Fixes long replies through the relay being cut off as if they were finished
- Fixes the Mac stopping another app that used the same port

## [1.10.5] - 2026-10-24

**Reliability: chats, sync and on-device thinking**

- Improved on-device thinking models like Qwen 3.5: their thinking now goes in the collapsed thoughts section, and you can turn Think off
- Improved iCloud sync: only chats that changed are uploaded, so it's much lighter on your phone
- Fixes the chat list and the open chat getting stuck loading until you restart the app
- Fixes deleted chats and empty New Chats coming back with iCloud sync
- Fixes the chat still moving while a reply is written when "Follow new replies" is off
- Fixes large models failing to load over Remote Access with server error 524
- Fixes the Persona Generator and the News widget using LM Studio instead of Ollama, cloud providers or Apple Intelligence
- Fixes image generation failing on Automatic1111 after loading a ComfyUI workflow
- Fixes Ollama replies that stall mid-way being lost; the text already written is kept, with the reason
- Fixes Pro Search showing "temporarily unavailable" when LM Studio blocks per-request MCPs; you now see which setting to turn on
- Fixes servers that aren't LM Studio showing "Endpoint not found"; you now see how to add them instead

## [1.10.4] - 2026-10-20

**Apple Intelligence & the 2026 models**

- Added Apple Intelligence: chat with the model built into your iPhone, iPad or Mac, with no download (iOS 26 / macOS 26 on supported devices)
- Added the 2026 on-device models: Qwen 3.5, Gemma 4, Bonsai (1-bit), LFM 2.5, MiniCPM 5, Ministral 3, SmolLM 3 and Granite 4, grouped by family with one "Best quality" pick for your device
- Improved setup: use Apple Intelligence, download a model, or connect your computer. Servers found on your Wi-Fi now show right on the card
- Added a chat style choice during setup: full width or bubbles
- Added LM Mini now asks your name in your first chat and remembers it
- Added Arena is now free: race models on your own prompts, compare answers side by side, and keep a history of your races
- Added group chats in folders
- Added Apple Intelligence as a group chat participant
- Improved Apple Intelligence replies start faster in longer chats
- Improved voice chat: tap the mic button to stop recording
- Improved the home screen with a clearer Chat button and a New Persona tile
- Improved models you downloaded before stay available under Older models
- Fixes PDF export failing on Cyrillic, Greek and emoji, and long messages overlapping across pages
- Fixes Export All Chats garbling non-English text and overwriting chats with the same title
- Fixes Obsidian exports with invalid frontmatter, and hidden reasoning tags showing in exports
- Fixes LM Studio failing with "failed to parse grammar" when structured output and web search are both on
- Fixes long tool and MCP replies from LM Studio ending early
- Fixes group chats answering with only your main model when it runs on this device
- Fixes LM Mini Home participants being rejected in group chat setup
- Fixes No folder not taking a chat out of its folder
- Fixes Google sign-in on Android

## [1.10.3] - 2026-10-14

**Shortcuts MCP tools, Keychain & connection fixes**

- Added your LM Studio MCP tools, like web search, to Siri and Shortcuts
- Added Turn off Remote Access to the "Can't reach your Mac" message
- Improved API keys, tokens and server headers are now kept in the Keychain / Keystore instead of plain settings
- Improved German and Russian voices are now labelled as Piper voices
- Fixes servers on your local network being blocked on mobile data even when a VPN could reach them; the Wi-Fi notice now only appears when the server really can't be reached, and can be closed for the session
- Fixes OpenAI-compatible providers like Groq failing with "property 'chat_template_kwargs' is unsupported"
- Fixes Stop not stopping the reply on your computer over Remote Access and USB, which made your next message wait behind it
- Fixes USB replies arriving all at once instead of streaming
- Fixes emoji and non-English text showing broken characters over Remote Access, and LM Mini Home
- Fixes Remote Access no longer checking your computer after a failed reconnect; models now reload when it's back
- Fixes Ollama, oMLX, Jan or Unsloth pointing at a dead relay after you turn Remote Access off or unpair
- Fixes a cleared API key still being sent
- Fixes Add Server ignoring the headers you entered, so servers behind Cloudflare Access couldn't be added
- Fixes server addresses ending in /v1 failing, and public addresses without http:// or https:// defaulting to unencrypted http
- Fixes the model you pick not being the one sent to Ollama, oMLX, Jan, Unsloth and cloud providers
- Fixes switching servers carrying over the wrong model, such as a GPT model being sent to Mistral
- Fixes a locked Pro server showing as active while chat used a different server
- Fixes Siri and Shortcuts using an old server or model after you change settings
- Fixes group chat sending LM Studio participants to your cloud provider
- Fixes Ollama group chat participants failing over Remote Access
- Fixes your LM Studio custom headers and Cloudflare Access secret reaching Unsloth servers and cloud chats
- Fixes LM Mini Home retrying the relay every second when its session was refused

## [1.10.2] - 2026-10-11

**Remote Access switch & clearer connection errors**

- Added a Remote Access on/off switch
- Added Tap to retry on messages that didn't send
- Added a mobile data notice when your server only works on Wi-Fi
- Improved connection errors
- Improved memories
- Fixes Pro Search answering without searching when image generation is on
- Fixes on-device models crashing when the app goes to the background
- Fixes Kokoro voice crashes, and blocks a voice pack that keeps failing to load
- Fixes on-device models and voice crashing on older Android phones
- Fixes Switch provider opening the model list instead of your providers
- Fixes a failed send leaving the chat stuck on sending
- Fixes your LM Studio custom headers and Cloudflare Access secret being sent to cloud providers and image servers

## [1.9.13] - 2026-10-01

**Apple Watch & Shortcuts**

- Introducing the Apple Watch app for LM Mini
- Fixes Unsloth showing all models as loaded
- Fixes being unable to scroll the Unsloth model list
- Fixes Shortcuts failing over http, so Ask can speak the answer without opening the app
- Fixes Gemma 3 on-device models failing to load
- Fixes Feature Requests failing to load before sign-in finished

## [1.9.12] - 2026-09-28

**Unsloth context, ComfyUI workflows & clearer limits**

- Added Context Length for Unsloth — the Model Parameters slider loads the model at that size, and asks before reloading if it is already loaded at another size
- Added Load settings from a ComfyUI workflow, and a name so the next image is saved into that list
- Added Resize images for physical batch — shrinks a photo when it would be too big for a local model and crash the server
- Fixes the context bar sitting far below LM Studio — a finished reply uses LM Studio’s own token count, including thinking
- Fixes high thinking using up the whole reply — Mini tries again with low thinking, and tells you that you can raise max tokens to keep high thinking
- Fixes an unknown MCP looking like an app bug — Mini says the server rejected that tool, and does not offer Send to support unless it is Pro Search or Code Sandbox
- Fixes a camera photo disappearing when you come back to the chat
- Fixes “Loading model” showing again after the reply has already moved on
- Fixes ComfyUI graphs, including Z-Image, losing the prompt or ignoring the graph’s own sampler
- Fixes Connect / Share with phone sending image generation to the chat server instead of AUTOMATIC1111 or ComfyUI
- Fixes the app closing on the splash screen on older iPhones, such as the iPhone 8

## [1.9.10] - 2026-09-21

**Full-width chat, gallery & crash fixes**

- Added Unsloth Desktop as a free local OpenAI-compatible provider
- Added Generated images gallery in the chat ⋯ menu
- Added website-icon pile for web search sources (tap to expand, tap again for results)
- Added support tickets can attach the error log
- Full-width replies is now the default — your messages stay in a bubble, assistant text uses the whole row
- Improved the chat ⋯ menu (glass) and the streaming status shimmer
- Hides embedding models from Model Section
- Fixes attaching a file from Drive / Recents failing with an unknown path
- Fixes image generation crashing when the server isn't AUTOMATIC1111 (`Null` is not a `List`)
- Fixes two New Chat taps creating the same conversation id
- Fixes memory extraction still running after you stop a reply
- Fixes the Voice API-key sheet fighting the keyboard

## [1.9.8] - 2026-09-17

**Siri answers, Home personas & clearer host errors**

- Added Siri Ask / Summarize / Translate / Search / News that speak Mini’s reply (iOS 16.4+; stays in Siri on newer iOS)
- Added Sync personas when Home chat sync is on — pick which personas copy between phone and Mac, including photos and memories
- Added Full-width replies in Appearance — your messages stay in a bubble, assistant text uses the whole row
- Added Compress image and resend when LM Studio stops because an attached photo is huge
- Fixes Face ID / Touch ID unlocking then bouncing straight back to the lock screen
- Fixes Share with phone on Home dropping after you close the laptop lid and not reconnecting until you refresh
- Fixes Home sync replacing an existing chat title, and leftover image-prompt text showing in titles
- Fixes LM Studio / llama.cpp stopping mid-reply looking like a Mini crash — now says the model server stopped, and points at context / max tokens
- Fixes a sent chat that never reached LM Studio (proxy or tunnel) looking like a Mini bug
- Fixes Kokoro English voice generating silence

## [1.9.5] - 2026-09-15

**Face ID lock, image gen setup & clearer errors**

- Added Face ID, Touch ID, and fingerprint unlock for App Lock
- Added PIN recovery — sign in and we can email a verification link if you forget the PIN
- Added Cancel on Hugging Face / LM Studio model downloads
- Added a prompt to reload the model when you change context length
- Added a prompt to update image generation when you change the chat server address (and the other way around)
- Fixes chat stalling or coming back empty while a model is downloading
- Fixes Live Activities not coming back after you open the app
- Fixes the chat ⋮ menu crashing
- Fixes a missing LM Studio MCP (like Playwright) showing up as a Pro Search outage
- Fixes image generation when ComfyUI or AUTOMATIC1111 isn't running — Mini now says it can't reach them
- Fixes ComfyUI when there's no checkpoint, or the graph needs your exported workflow
- Fixes Share with phone / Can't reach your Mac looking like a crash instead of setup help
- Fixes tools finishing with no reply when max tokens is too low — now says to increase it

## [1.9.1] - 2026-09-11

**Low battery, voice playback & Android scroll**

- Added Low battery mode in Appearance — no glass, plain text while the reply streams, Home/iCloud sync after the message finishes
- Fixes Android chat not following streaming replies (stayed on the start of the bubble until the model finished)
- Fixes voice mode leaving the mic open after send so Kokoro could not play (iOS CannotInterruptOthers)
- If the selected model is missing (HTTP 404), shows a banner to pick another model
- Fixes iOS showing a Local Network permission warning when LM Studio just wasn't serving
- Fixes app crashing when the PC drops off the network while loading models
- Fixes chat fonts failing to download — they now come with the app

## [1.9.0] - 2026-09-08

**App Lock, JAN AI & Persona Voices**

- Added App Lock (Pro) — set a 4 or 6 digit PIN and choose how long the app can stay closed before asking again
- Added JAN AI as a local provider
- Added Ability to assign Kokoro, ElevenLabs or Grok voices to Personas from one dropdown
- Improved composer tools bar — icons when collapsed, chips when expanded
- Improved Persona setup — tap Preferred Model to change it, edit avatar from the pencil
- Fixes tools being sent to models that don't support them
- Fixes Ollama regenerate going to the wrong backend
- Fixes App Lock toggle not updating after setting a PIN
- Fixes Pro tags showing for users who already have Pro
- Fixes mixed icon styles in Settings

## [1.8.20] - 2026-08-20

**LM Mini Home, sync & model params**

- Added Ability to connect with LM Mini Home
- Added Real-time sync to LM Mini iOS and macOS
- Added background model downloads and progress notification
- Added Rolling Conversation in Model Params
- Added Compact Conversation when Context is 90%
- Added toggle to disable Glass Effect
- Added Model Specific Parameters
- Added ability to save Models Parameters to Personas
- Fixes Apple Pencil Support
- Fixes Reasoning Tokens generation even when reasoning is off
- Fixes videos generation using ComfyUI
- Fixes long conversation keeps resending whole history
- Fixes Reasoning not appearing for Llama-server
- Fixes Title failing to generate for a chat
- Fixes llama-server reasoning model detection
- Fixes UI Bugs

## [1.8.12] - 2026-08-09

**Tools, SearXNG & ComfyUI LoRAs**

- Fixes MCP tools appearing on wrong bubble
- Fixes SearXNG silently failing
- Added Loras Support for ComfyUI
- Fixes Group chat scenario not being registered
- Fixes Regeneration Icon not appearing

## [1.8.10] - 2026-08-01

**Scroll to bottom, Gemma reasoning & context fixes**

- Fixes Keyboard not closing after sending a message
- Fixes Reasoning toggle not appearing for some models
- Fixes scroll getting stuck when reopening old chats
- Fixes Group chat not able to find certain models
- Added Scroll to bottom on chats
- Added ability to work with Gemma thought process
- Fixes model loading progress bar
- Fixes chat history not being sent in full for context
- Fixes invalid calculation of context tokens

## [1.8.8] - 2026-07-29

- Fixes context window conflicts with LM Studio
- Fixes Reasoning mode not appearing for some models
- Fixes Voice chat Reloading model

## [1.8.6] - 2026-07-27

- Fixes new Persona Screen loading loop
- Added Chinese app language
- Fixes Long errors blocking the screen

## [1.8.5] - 2026-07-27

**Settings Refresh & Beginner Mode**

- Improved Settings interface — clearer desktop-class layout on Mac and iPad
- Improved Providers management — easier server and model setup
- Easy mode for beginners — simpler defaults when Advanced Mode is off
- Fixed missing quantization labels in Model Management

## [1.5.0] - 2026-04-26

### New Features

- **USB Mode (beta, iOS only, free)**: Connect your iPhone to your Mac with a USB cable and run LM Studio without Wi-Fi.
  - Available on every iPhone — no Pro subscription required.
  - Lives inside Settings → API Token → USB Mode (toggle revealed when you expand the API token row).
  - Pairs with **LM Mini Connect 1.4.0+** on the Mac, which uses Apple's `usbmuxd` daemon to detect the iPhone over the cable.
  - Mutually exclusive with Remote Access; the relay pauses while USB Mode is on.
  - Friendly "Waiting for Mac" dialog replaces the generic server-not-configured popup when the Mac peer hasn't attached yet.

## [1.0.3] - 2025-12-26

### New Features

- **Chat-Level Settings Overrides**: Override global settings on a per-chat basis
  - Override model, system prompt, temperature, max tokens, top-p, top-k, min-p, and repeat penalty
  - Visual indicator shows which settings are overridden in each chat
  - Settings icon in chat app bar changes color when overrides are active
  - Easy toggle switches to enable/disable individual overrides
  - "Reset All" button to quickly clear all overrides
- **Chat Export System**: Export individual conversations or all chats
  - Export single chats as PDF or TXT from the chat screen menu
  - Export all conversations as a ZIP file from settings
  - Native share dialog integration for easy file sharing
  - Automatic filtering of tool call messages from exports
  - Professional PDF formatting with markdown rendering, images, and attachments
- Markdown and rich text rendering in messages with syntax highlighting for code blocks
- Tool use support: Models can now call functions like web search and get current time
- SearXNG integration for enhanced web search with privacy-focused metasearch
- Test connection button for SearXNG configuration with detailed status feedback
- Comprehensive SearXNG setup guide with Docker installation instructions
- Option to hide user and assistant avatars in chat interface
- Search results count slider (2-10 results) for tool-based web searches

### Improvements

- Fixed chat auto-scrolling during message streaming and when loading conversations
- Tool call results now display as interactive badges on assistant messages
- Models now support text-based tool calling when API format is unavailable
- Search chain: Pro Search (hosted), or self-hosted SearXNG
- Stop button now properly cancels ongoing message generation
- Better handling of orphaned tool results when iteration limits are reached

### UI/UX Enhancements

- Tool badges show clickable icons with "Tool" and "Result" labels
- Improved settings organization with Tool Calling and Data sections
- Added visual feedback for connection testing with color-coded status messages
- Collapsible tool details dialog with copy functionality
- Export progress indicators with conversation count
- Success/error feedback for all export operations

---

## [1.0.2] - 2025-12-08

- Redesigned app icon with larger, more readable "LM" and "MINI" text
- Added Vision badge (purple) for vision-capable models in model selection
- Added Tools badge (orange) for models that support function calling
- Fixed folder view preference not persisting on app restart
- Added background overlay opacity slider for chat backgrounds (0-100% darkness)
- Added streaming thinking indicator that shows model's reasoning process in real-time
- Thinking content now displayed in collapsible section after message completion
- Improved semantic search UI with bottom sheet results and scroll-to-message navigation
- Message highlighting when navigating to search results
- Switched from legacy v0 to v1 embeddings endpoint
- Removed deprecated v0 API parameters (frequencyPenalty, presencePenalty)

---

## [1.0.1] - 2025-12-03

### 🎉 Major Features

#### Stateful Chat System
- **Token-Efficient Conversations**: New streaming chat system uses LM Studio's v1 API with stateful sessions
- **Real-Time Progress**: See exactly what's happening with live status indicators:
  - Model loading progress (0-100%)
  - Prompt processing stages
  - Chain-of-thought reasoning display
  - Token generation streaming
- **Smart Context Management**: Only sends new messages, not entire conversation history
- **Event-Driven UX**: Beautiful progress indicators show model loading, thinking, and writing stages

#### Vision Model Support
- **Multi-Modal Conversations**: Chat with vision-capable models using images
- **Image Attachment**: Pick images from gallery or camera
- **Base64 Encoding**: Automatic image optimization for API compatibility
- **Visual Feedback**: Images display above messages in chat bubbles

#### Chat Organization
- **Folder Management**: Organize conversations into custom folders
- **Drag & Drop**: Move chats between folders with intuitive gestures
- **Color Coding**: Assign colors to folders for quick visual identification
- **Nested Structure**: Keep your conversations organized and accessible

#### Per-Chat Customization
- **Custom Backgrounds**: Set unique backgrounds for each conversation
- **Avatar Personalization**: Custom user and assistant avatars per chat
- **Color Themes**: Customize bubble and text colors for each conversation
  - User bubble color
  - User text color
  - Assistant bubble color
  - Assistant text color
- **Visual Identity**: Each chat can have its own look and feel

### 🔧 New Features

#### Model Management
- **Hugging Face Integration**: Download models directly from Hugging Face
- **Quantization Selection**: Choose from available quantizations (Q4, Q8, etc.)
- **Download Progress**: Live tracking with FAB (Floating Action Button)
- **Smart Loading**: Configure context length, flash attention, and other advanced options when loading models

#### Advanced Settings
- **Generation Parameters** (v1 API):
  - Temperature (0.0-1.0)
  - Top P, Top K, Min P
  - Repeat Penalty (replaces frequency/presence penalty)
  - Max Output Tokens
  - Reasoning mode (off/low/medium/high/on)
  - System prompt support
- **Model Load Configuration**:
  - Custom context length override
  - Eval batch size
  - Flash attention toggle
  - Number of experts (for MoE models)
  - KV cache GPU offloading

#### Semantic Search
- **Embedding Models**: Use embedding models for intelligent message search
- **Context-Aware**: Find relevant messages based on meaning, not just keywords
- **Fast Retrieval**: Quickly locate important information in long conversations

#### Performance Stats
- **Detailed Metrics** (when "Show Runtime Info" is enabled):
  - Tokens per second
  - Input/output token counts
  - Reasoning token usage
  - Time to first token
  - Total generation time
- **Visual Display**: Stats appear as color-coded chips below messages

### 🎨 UI/UX Improvements

#### Settings Revamp
- **Organized Sections**: Clear categorization of settings
  - Server configuration
  - Model management
  - Generation parameters
  - Appearance options
  - Advanced features
  - Legal information
- **Connection Help**: Comprehensive troubleshooting dialog for server connection issues
- **Version Info**: App name and version displayed at bottom of settings

#### Enhanced Chat Interface
- **Streaming Status Bar**: Live updates showing:
  - "Loading model..." with progress
  - "Processing prompt..." with percentage
  - "Thinking..." with reasoning preview
  - "Writing response..." during generation
- **Message Statistics**: Optional nerdy stats display
- **Improved Bubbles**: Better text rendering with custom colors
- **Thinking Tags**: Support for `<think>` and `<thinking>` tags in responses

### 🐛 Bug Fixes
- Fixed connection test showing "Connected" on failure
- Improved error handling with proper exception rethrowing
- Corrected quantization display (Q8_0 vs Q8)
- Fixed temperature slider range for v1 API (0.0-1.0)

### 🔄 API Updates
- **LM Studio v1 API Support**:
  - `/api/v1/chat` for stateful conversations
  - `/api/v1/models/load` for advanced model loading
  - Server-Sent Events (SSE) for real-time streaming
  - Comprehensive event types (18 different events)
- **Backward Compatibility**: Legacy v0 API still supported as fallback

### 📚 Documentation
- Added connection troubleshooting guide
- Model management instructions
- Feature guide for new capabilities
- Marketing materials for App Store
- Build instructions for developers

---

## [1.0.0] - Initial Release

### Core Features
- Local LLM chat interface
- LM Studio integration
- Basic conversation management
- Message persistence with SQLite
- Dark/light theme support
- Model selection
- Basic generation parameters

