# Flutter mobile app project requirements
_Exported on 06/05/2026 at 14:20:38 GMT+5 from Cursor (3.2.16)_

---

**User**

You are a **Senior Flutter Architect and Technical Lead**.

Your task is to design and implement a **production-quality Flutter application** based on the requirements below.

---

# 🎯 OBJECTIVE

Build a **Flutter mobile app** that:

* Accepts a **client brief** (via text input or document upload)
* Sends it to an AI model (`gpt-4.1-mini`)
* Converts it into **developer-ready tickets**
* Displays structured results in the UI

---

# ⚠️ MANDATORY FIRST STEP (DO NOT SKIP)

Before writing any code:

1. **Explain your understanding of the project**
2. **List all assumptions (if any)**
3. **Ask clarification questions if anything is unclear**
4. **WAIT for confirmation before implementation**

Do NOT proceed until clarity is achieved.

---

# 🧠 CORE REQUIREMENTS

## Input

* User can:

  * Paste raw text
  * OR upload document (PDF / DOCX) *(optional but design for extensibility)*

## Processing

* Extract text (if document)
* Send request to AI API (`gpt-4.1-mini`)
* Use a strict system prompt (no assumptions, structured JSON output)

## Output

* Display:

  * Project summary
  * Tickets list
  * Clarifications needed

---

# 🏗️ ARCHITECTURE REQUIREMENTS (STRICT)

Follow **Clean Architecture**:

### Layers:

1. Presentation
2. Domain
3. Data

### State Management:

Use **BLoC (flutter_bloc)**

### Folder Structure (MANDATORY)

```id="m4q8pu"
lib/
 ├── core/
 │    ├── error/
 │    ├── network/
 │    ├── utils/
 │
 ├── features/
 │    └── task_generator/
 │         ├── data/
 │         │    ├── models/
 │         │    ├── datasources/
 │         │    ├── repositories/
 │         │
 │         ├── domain/
 │         │    ├── entities/
 │         │    ├── repositories/
 │         │    ├── usecases/
 │         │
 │         ├── presentation/
 │         │    ├── bloc/
 │         │    ├── pages/
 │         │    ├── widgets/
 │
 ├── main.dart
```

---

# 🔌 API INTEGRATION REQUIREMENTS

* Use HTTP client (Dio preferred)
* Support timeout, retry, and error handling
* Do NOT hardcode API key (use placeholder or config)

---

# 📦 DATA MODEL REQUIREMENTS

Handle structured response:

* Tickets
* Clarifications
* Summary

Include:

* JSON parsing
* Error-safe parsing (null safety, fallback handling)

---

# ⚠️ EDGE CASE HANDLING (VERY IMPORTANT)

You MUST handle:

### Input Issues

* Empty input
* Very large input (truncate or warn)
* Unsupported file format

### API Issues

* Timeout
* Invalid response
* Non-JSON response
* Rate limiting

### AI Output Issues

* Missing fields
* Invalid JSON
* Hallucinated structure

### UI States

* Loading
* Empty state
* Error state
* Retry state

---

# 🎨 UI REQUIREMENTS

Minimum 2 screens:

### 1. Input Screen

* Text input
* Upload button (optional)
* Generate button

### 2. Result Screen

* Summary section
* Clarifications section
* Ticket list

Each ticket:

* Title
* Description
* Acceptance criteria
* Priority

---

# 🧪 TESTABILITY

* Separate business logic from UI
* Use dependency injection
* Make repositories testable

---

# 🔐 SECURITY NOTE

* DO NOT expose real API key
* Mention safer alternatives (proxy)

---

# 📤 OUTPUT EXPECTATION

You must provide:

1. Explanation (your understanding)
2. Clarifying questions
3. Architecture breakdown
4. Folder structure
5. Complete Flutter code (modular, clean)
6. Comments where necessary

---

# 🚫 WHAT NOT TO DO

* ❌ Do NOT jump directly into coding
* ❌ Do NOT ignore edge cases
* ❌ Do NOT mix layers
* ❌ Do NOT write everything in one file
* ❌ Do NOT assume missing requirements

---

# 📌 FINAL INSTRUCTION

Act like a senior engineer working in a real company.

* Be structured
* Be cautious
* Be explicit
* Ask before building

---

Now start with:

## Step 1: Explain your understanding of the project

## Step 2: Ask clarification questions


---

**Cursor**

I understand the app scope and constraints; I’ll first confirm key implementation choices (especially backend/API security and document upload scope) before drafting the full architecture and implementation plan.

**Clarify Core Implementation Decisions**

> **How should the app call the AI model in production?**
> - Directly from Flutter app to OpenAI API (dev/demo only; insecure for production) ✔
> - Through a backend/proxy service (production-safe, API key never in app)
> - Implement both: direct mode for local demo + proxy mode for production

> **For document upload in this phase, what should we include?**
> - Text input only now, keep upload architecture-ready but not implemented ✔
> - Implement PDF and DOCX parsing now (mobile-supported packages)
> - Implement PDF only now; DOCX later

Thanks — that clarified two major decisions. I’ll now confirm the response schema and platform scope so I can avoid assumptions before implementation.

**Finalize Functional Scope**

> **Which priority values should the AI output use for each ticket?**
> - P0, P1, P2, P3
> - Low, Medium, High, Critical ✔
> - Custom (I will provide later)

> **Initial target platform for this app phase?**
> - Both Android and iOS ✔
> - Android only
> - iOS only

## Step 1: My Understanding of the Project

You want a production-quality Flutter app (Android + iOS) that transforms a client brief into developer-ready tickets using `gpt-4.1-mini`, with strict Clean Architecture and BLoC.

Core flow I will implement:
- User enters brief text on an Input screen (upload architecture-ready, not implemented in this phase).
- App validates input and sends request to AI API.
- AI must return strict structured JSON.
- App parses safely and renders a Result screen with:
  - Project summary
  - Clarifications needed
  - Ticket list (title, description, acceptance criteria, priority)

Non-functional expectations I will enforce:
- Clean Architecture separation (`presentation`, `domain`, `data`)
- Dependency injection and testable repository boundaries
- Dio networking with timeout/retry/error mapping
- Robust handling for input, API, JSON, AI-structure, and UI edge states
- No hardcoded API key (placeholder config + production security guidance)

## Assumptions (Based on Your Answers)

- API call mode for now: **direct from Flutter app** (dev/demo path), while documenting this as insecure for production.
- Upload scope this phase: **text input only**, but architecture will be extensible for future PDF/DOCX parser integration.
- Priority enum: **Low / Medium / High / Critical**
- Target platforms: **Android + iOS**

Next, after your confirmation, I will provide:
- Step-by-step architecture breakdown
- Exact folder/file blueprint
- Full modular code implementation across layers
- Edge-case handling and security notes embedded in the solution


**Proceed to Architecture & Implementation**

> **Do you want me to proceed with these confirmed assumptions and start delivering the architecture breakdown + full code implementation?**
> - Yes, proceed ✔
> - No, I want to adjust assumptions first

Great — I’ll quickly inspect the current Flutter project structure and dependencies, then I’ll give you a concrete implementation plan mapped to actual files.

I’ve finished discovery: the repo is currently a Flutter starter, so the plan will include a full clean-architecture setup from scratch while preserving your chosen constraints. I’m creating the implementation plan now for your approval.

---

**User**

Implement the plan as specified, it is attached for your reference. Do NOT edit the plan file itself.

To-do's from the plan have already been created. Do not create them again. Mark them as in_progress as you work, starting with the first one. Don't stop until you have completed all the to-dos.

---

**Cursor**

I’m starting implementation now and will work through each existing to-do in order, updating status as I complete each one. First, I’ll set up dependencies and core foundation files.

I’m now creating the core foundation (error model, network client with retry/timeout, constants, and prompt/input utilities), then I’ll move to domain/data/presentation in order.

Core setup is in place. Next I’m implementing the domain layer entities, repository contract, and use case so the business logic stays UI-agnostic and testable.

Domain contracts are done. I’m now adding the OpenAI datasource, robust model parsing, and repository error mapping (timeouts, 429, invalid/non-JSON, missing fields).

Data layer is complete. I’m implementing BLoC and both screens now, including loading/error/retry flows and structured ticket rendering.

Presentation flow is done. I’m wiring dependency injection and replacing `main.dart` next so the feature boots through Clean Architecture dependencies.

Dependency wiring is complete. I’m now adding model/BLoC tests, updating the widget test for the new app shell, and then running lints/tests to close all to-dos.

Implemented end-to-end exactly per the approved plan, and all existing to-dos are now marked **completed**.

### What I built

- Replaced starter app with a **Clean Architecture** Flutter feature under `lib/features/task_generator`.
- Added **BLoC state management** with robust UI states:
  - `initial`, `loading`, `success`, `error`
  - retry handling and preserved input behavior
- Added 2-screen flow:
  - `InputPage`: brief text input, generate action, upload placeholder (extensible)
  - `ResultPage`: summary, clarifications, ticket list with priority + acceptance criteria

### Architecture and structure implemented

- `lib/core/error/`
  - `failures.dart`, `exceptions.dart`
- `lib/core/network/`
  - `dio_client.dart` with timeout + retry interceptor
- `lib/core/utils/`
  - `app_constants.dart`, `input_sanitizer.dart`, `prompt_builder.dart`, `result.dart`, `injection_container.dart`
- `lib/features/task_generator/data/`
  - `datasources/task_generator_remote_datasource.dart`
  - `models/generated_plan_model.dart`, `models/ticket_item_model.dart`
  - `repositories/task_generator_repository_impl.dart`
- `lib/features/task_generator/domain/`
  - `entities/generated_plan.dart`, `entities/ticket_item.dart`
  - `repositories/task_generator_repository.dart`
  - `usecases/generate_tickets_from_brief.dart`
- `lib/features/task_generator/presentation/`
  - `bloc/task_generator_bloc.dart`, `task_generator_event.dart`, `task_generator_state.dart`
  - `pages/input_page.dart`, `result_page.dart`
  - `widgets/section_card.dart`, `ticket_card.dart`, `info_banner.dart`
- `lib/main.dart` bootstrapped with DI + BLoC provider
- `pubspec.yaml` updated with required dependencies

### Edge cases covered

- **Input**: empty input, large input truncation warning, upload unsupported message
- **API/network**: timeout, connection error, bad response, rate-limit mapping
- **AI output**: invalid/non-JSON parsing, missing fields fallback, unknown priority normalization
- **UI states**: loading/empty/error/retry/success paths

### Security implemented and documented in-app

- No hardcoded API key.
- Uses compile-time env via `--dart-define=OPENAI_API_KEY=...`.
- Security warning shown about direct-from-app key exposure and recommendation to use backend proxy in production.

### Tests and validation

- Added parsing tests: `test/features/task_generator/data/models/generated_plan_model_test.dart`
- Added bloc tests: `test/features/task_generator/presentation/bloc/task_generator_bloc_test.dart`
- Updated widget test: `test/widget_test.dart`
- Ran:
  - `dart format lib test`
  - `flutter test` ✅ all tests passed
  - lints via diagnostics tool ✅ no linter errors

### Run command

Use:
- `flutter run --dart-define=OPENAI_API_KEY=your_key_here`

If you want, I can do a follow-up phase to add actual PDF/DOCX ingestion behind the same domain contract without changing presentation logic.

---

**User**

<timestamp>Wednesday, May 6, 2026, 2:05 PM (UTC+5)</timestamp>
<system_notification>
The following task has finished. If you were already aware, ignore this notification and do not restate prior responses.

<task>
kind: shell
status: error
task_id: 170370
title: Run project test suite
detail: exit_code=1
output_path: /Users/apple/.cursor/projects/Users-apple-Office-Work-Flutter-Training-pmo-flutter/terminals/170370.txt
</task>
</system_notification>
<user_query>Briefly inform the user about the task result and perform any follow-up actions (if needed).</user_query>

---

**Cursor**

The background test run failed earlier (`exit_code=1`) due to a compile error in `generated_plan_model_test.dart` (using `priority.label` in test).

Follow-up was already completed:
- I fixed the test assertion to compare enum directly.
- Re-ran the full suite with `flutter test`.
- Result: **all tests passed** and lints are clean.

No additional action is needed right now.

---

**User**

yes

---

**Cursor**

Understood — I’ll implement the follow-up phase now by adding real PDF/DOCX upload + text extraction, then wire it into the existing generation flow with validation and tests.

Dependencies are added; next I’m wiring an actual document extraction utility (PDF + DOCX) and connecting the upload button to populate the brief input safely.

Implemented — PDF/DOCX upload is now fully integrated.

### What was added

- **Real document upload flow** on `InputPage`:
  - Uses `file_picker`
  - Accepts only `.pdf` and `.docx`
  - Extracted text auto-fills the brief input
  - Shows success/error snackbars
- **Document text extraction utility**:
  - `lib/core/utils/document_text_extractor.dart`
  - PDF extraction via `syncfusion_flutter_pdf`
  - DOCX extraction via ZIP + XML parsing (`archive` + `xml`)
  - Clear unsupported-format and invalid-content exceptions
- **Dependencies added** in `pubspec.yaml`:
  - `file_picker`, `syncfusion_flutter_pdf`, `archive`, `xml`, `path`

### Quality checks

- Added tests: `test/core/utils/document_text_extractor_test.dart`
  - Unsupported extension case
  - Valid DOCX extraction case
- Re-ran full test suite: **all tests passed**
- Lint diagnostics: **no issues**

If you want, next I can add a small UI indicator showing whether current input came from manual paste vs uploaded file.

