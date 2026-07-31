# Caregiver Health Companion — Product Goal

## 1. Product vision

Build a small, dependable, offline-first mobile application that helps a caregiver manage one patient's daily health routine without relying on memory, paper notes, an internet connection, or a complicated medical platform.

The first version is designed around one real routine:

- Record blood pressure readings.
- Record blood glucose readings.
- Confirm whether each morning and night medication was taken.
- Maintain a clear list of all current medicines.
- Track eye-drop administrations and schedule the next reminder relative to the last confirmed administration.
- Review a trustworthy history of everything recorded.
- Export the history to CSV for sharing or long-term storage.

The app should feel calm, modern, minimal, and fast. The most important information must be visible immediately. Common actions should take one or two taps, and the app must remain useful without an account, mobile data, Wi-Fi, or a server.

This is a caregiving record and reminder tool. It must not diagnose conditions, recommend treatment, change prescriptions, decide whether a missed dose should be taken, or classify readings as medically safe or dangerous unless clinician-provided instructions are deliberately configured in a future version.

---

## 2. Definition of success

The app reaches its initial goal when the caregiver can use it every day to answer these questions confidently:

1. What needs to be done next?
2. Were the morning and night medicines taken?
3. When were the eye drops last given, and when are they next due?
4. Were blood pressure and blood glucose recorded today?
5. What medicines is the patient currently taking?
6. What happened on a particular day?
7. Can the recorded history be shared in a readable file?

The app is successful only if the answers remain available offline and recorded actions are not silently lost, duplicated, or marked as completed without confirmation.

---

## 3. Target user and use context

### Primary user

A family caregiver responsible for tracking one patient's routine at home.

### Secondary user

Another trusted family member who may temporarily perform a task and needs to understand the current state quickly.

### Typical conditions

- The user may be busy, tired, or interrupted.
- The phone may be offline for long periods.
- Notifications may be dismissed accidentally.
- A reading may be entered incorrectly and need correction.
- The same app may be opened many times per day for very short sessions.
- The user needs large, obvious actions rather than dense medical dashboards.

---

## 4. Core product principles

### 4.1 Offline first

All essential features must work without internet access. The local database is the source of truth. No account or cloud connection is required for the MVP.

### 4.2 Confirmed actions only

A notification dismissal, an opened screen, or the passage of time must never count as a completed health task. Medication and eye-drop events are completed only through an explicit user action.

### 4.3 Fast daily use

The dashboard should make the next action obvious. Recording a normal event should require no unnecessary navigation or typing.

### 4.4 Clear history

Every health event must retain a date and time. Corrections must update the visible record without creating confusing duplicates.

### 4.5 Calm interface

The design should reduce anxiety rather than resemble an alarm console. Urgency is communicated with restrained colour, clear wording, and priority—not flashing elements or constant warnings.

### 4.6 No medical guesswork

The app records facts and follows schedules entered by the caregiver. It does not infer dosages, interpret symptoms, or advise what to do after a missed dose.

### 4.7 Privacy by default

Health records stay on the device unless the user intentionally exports them. The app should not include analytics or advertising SDKs that transmit health-related activity.

---

## 5. Information architecture

The primary navigation contains four destinations:

1. **Today** — current status and next actions.
2. **History** — chronological records, filters, and trends.
3. **Medicines** — current and discontinued medicines and their schedules.
4. **Settings** — patient details, reminder behaviour, privacy, backup, and export.

The Today screen is the default destination whenever the app opens. A persistent bottom navigation bar should be used on phones, with clear icon-and-label pairs. Important actions should never depend on interpreting an icon alone.

---

## 6. Module 1 — Onboarding and patient setup

### Goal

Get the app ready for daily use without creating an account or forcing a lengthy configuration process.

### Required information

- Patient display name or preferred label.
- Blood glucose unit: `mmol/L` or `mg/dL`.
- Preferred time format: device default, 12-hour, or 24-hour.
- Morning medication time.
- Night medication time.
- Whether eye-drop reminders are enabled.
- Eye-drop interval, initially defaulted to two hours but explicitly confirmed by the user.
- Whether reminders should continue overnight.

### UX requirements

- Present setup as three or four short steps.
- Explain why each permission is needed before requesting it.
- Allow non-essential fields to be skipped.
- Show a final routine summary before saving.
- Make all setup values editable later.
- Do not ask for diagnosis or unnecessary identity information.

### Acceptance criteria

- Setup can be completed entirely offline.
- The app cannot enable reminders without first confirming the schedule.
- The selected glucose unit is used consistently in forms, history, charts, and exports.
- The user can exit and resume onboarding without losing completed steps.

---

## 7. Module 2 — Today dashboard

### Goal

Provide one calm, glanceable screen showing what is complete, what is due, and what should happen next.

### Dashboard structure

#### Header

- Greeting or neutral date heading.
- Full current date.
- Small settings or notification-status access point.

#### Next task card

Shows the highest-priority pending task, such as:

- Eye drops due now.
- Blood glucose not yet recorded.
- Morning medicines due.
- Night medicines due later.

The card contains one clear primary action appropriate to that task.

#### Today checklist

Displays:

- Morning medicine status.
- Blood pressure status and latest reading.
- Blood glucose status and latest reading.
- Night medicine status.
- Eye-drop status, last administration, and next due time.

#### Quick record action

A visible `Record` button opens a short action sheet for blood pressure, blood glucose, eye drops, and medication events.

### Task states

- **Completed** — explicitly recorded by the user.
- **Due soon** — within a configurable reminder window.
- **Due now** — scheduled time has arrived.
- **Overdue** — scheduled time passed without a completion or skip record.
- **Not due** — scheduled for later.
- **Skipped** — deliberately marked as skipped.
- **Not scheduled** — feature or schedule is inactive.

### Prioritisation rules

1. Overdue recurring care tasks.
2. Tasks currently due.
3. Tasks due soon.
4. Incomplete daily measurements.
5. Next future task.

The UI should not use medical severity language when prioritising. Priority represents the configured routine, not clinical urgency.

### UX requirements

- The next primary action must be visible without scrolling on common phone sizes.
- Completed items collapse visually but remain readable.
- Do not require navigating into History to see today's latest values.
- Tapping a completed task opens its record details and correction options.
- Avoid confirmation dialogs for ordinary navigation, but require confirmation before deleting a record.

### Acceptance criteria

- Dashboard state is calculated from saved records and schedules, not temporary UI memory.
- Closing and reopening the app shows the same state.
- Moving into a new calendar day generates a new daily view without deleting the previous day.
- A task is never displayed as completed unless a corresponding event exists.

---

## 8. Module 3 — Blood pressure recording

### Goal

Record blood pressure quickly, accurately, and with enough context to review later.

### Data captured

- Systolic value, required.
- Diastolic value, required.
- Pulse, optional.
- Measurement date and time, defaulting to now.
- Notes, optional.
- Created timestamp.
- Last edited timestamp, when applicable.

### Recording flow

1. User taps `Record blood pressure`.
2. A focused numeric form appears.
3. The keyboard advances from systolic to diastolic to pulse.
4. The user reviews the measurement time and taps `Save reading`.
5. The app saves locally and returns to the updated dashboard.

### Validation

- Accept only numeric input in valid storage ranges.
- Do not convert an unusual but possible reading into medical advice.
- If a value appears likely to be a typing mistake, ask the user to verify it without labelling it medically dangerous.
- Systolic and diastolic values must not be silently swapped or corrected.
- Prevent multiple submissions caused by repeated tapping.

### History behaviour

- Show the reading as `systolic/diastolic` with pulse separately.
- Allow edit, add note, or delete.
- A deletion requires confirmation.
- Edited records show an unobtrusive `Edited` label in details.

### Acceptance criteria

- A valid reading can be recorded in under 15 seconds.
- Every saved reading appears immediately on Today and in History.
- Time can be backdated when entering a previously taken reading.
- Invalid input never creates a partial record.

---

## 9. Module 4 — Blood glucose recording

### Goal

Record blood glucose with the correct unit and useful meal context.

### Data captured

- Glucose value, required.
- Unit, inherited from patient settings but stored with the record.
- Context: before breakfast, after breakfast, before lunch, after lunch, before dinner, after dinner, bedtime, fasting, or other.
- Measurement date and time, defaulting to now.
- Notes, optional.
- Created timestamp.
- Last edited timestamp, when applicable.

### UX requirements

- Display the selected unit beside the input at all times.
- Use a decimal-capable numeric keyboard when the chosen unit requires it.
- Make common contexts selectable as chips rather than typed text.
- Remember the most recently used context only as a suggestion, never as an automatically saved assumption.
- Make unit changes deliberate and explain that existing records retain their original unit.

### Validation

- Ensure the value is numeric and suitable for the selected unit's storage format.
- Warn about an implausible typing value, but allow the user to verify and save rather than making a medical judgement.
- Never silently convert historic records after the display unit changes.

### Acceptance criteria

- A glucose reading can be saved entirely offline.
- History and CSV export always include the unit and context.
- Existing readings remain unambiguous if the preferred unit changes later.

---

## 10. Module 5 — Medicine directory

### Goal

Maintain one reliable list of what the patient is currently taking and preserve the history of medicines that have been stopped.

### Medicine fields

- Medicine name, required.
- Strength, such as `5 mg`, optional but recommended.
- Form, such as tablet, capsule, liquid, or eye drop, optional.
- Instructions exactly as provided, optional.
- Schedule: morning, night, both, selected days, or custom times.
- Start date, optional.
- End date, optional.
- Prescriber or purpose note, optional.
- Additional notes, optional.
- Active or discontinued status.
- Created and updated timestamps.

### Medicine list

- Separate `Current` and `Discontinued` sections.
- Show medicine name, strength, and schedule in the list.
- Search by medicine name.
- Sort current medicines by schedule and then name.
- Do not permanently delete a medicine that already has logs; discontinue it instead.

### Add and edit flow

- Use plain labels and a single-column form.
- Allow a medicine to be saved without a reminder schedule.
- Show a summary such as `Every morning at 08:00` before confirmation.
- Editing a schedule affects future expected events, not historical logs.
- Changing a medicine name must not rewrite exported historical snapshots silently.

### Acceptance criteria

- Current medicines are available offline at all times.
- Discontinuing a medicine stops future checklist items and reminders.
- Historical medication events remain readable after discontinuation or editing.
- Duplicate names are allowed when strengths differ, but the UI warns about likely accidental duplicates.

---

## 11. Module 6 — Morning and night medication checklist

### Goal

Track each scheduled medicine individually while making routine completion quick.

### Checklist behaviour

For each scheduled period, show all expected medicines with:

- Medicine name.
- Strength.
- Short instruction, when present.
- Current status.
- Scheduled time.

Each medicine supports:

- `Taken now`.
- `Taken earlier`, with editable time.
- `Skipped`.
- `Undo` or correction.

A `Mark remaining as taken` action is available for convenience, but it must show exactly which medicines will be affected before saving.

### Status rules

- A medication is `Taken` only after explicit confirmation.
- A dismissed notification does not change the status.
- `Skipped` is a distinct event, not the same as incomplete or overdue.
- A missed/overdue dose remains visible until the user records taken, skipped, or leaves it unresolved.
- The app does not tell the user whether to take a late or missed dose.

### Event snapshot

Each medication log stores a snapshot of the medicine name, strength, and instruction as they existed when the event was recorded. This preserves readable history even after the medicine directory changes.

### Acceptance criteria

- Individual and bulk actions create one event per medicine.
- Repeated tapping cannot create duplicate taken events for the same scheduled occurrence.
- The user can correct an accidentally recorded status.
- Morning and night completion summaries reflect every expected medicine, not merely whether one medicine was recorded.

---

## 12. Module 7 — Eye-drop interval timer

### Goal

Provide a dependable recurring reminder calculated from the last confirmed administration.

### Main display

- Eye-drop name or label.
- Last given date and time.
- Next due date and time.
- Remaining time or overdue duration.
- Large `Drops given now` button.
- Secondary `Record another time` action.

### Timer behaviour

When `Drops given now` is confirmed:

1. Save an administration event with the current time.
2. Calculate the next due time from that saved administration time plus the configured interval.
3. Cancel the previous pending notification for that occurrence.
4. Schedule the next notification.
5. Refresh the dashboard and countdown.

When an earlier time is recorded, the next due time is recalculated from the selected time.

### Notification actions

- `Given now` — records the event and schedules the next reminder.
- `Remind in 10 minutes` — creates a temporary snooze without recording administration.
- `Open app` — opens the eye-drop screen without changing status.

### Schedule configuration

- Interval length in hours and minutes.
- Reminder enabled or disabled.
- Continue overnight or pause during a defined sleep window.
- Optional early warning, such as 10 minutes before due.
- Reminder sound and vibration settings, subject to operating-system support.

### Reliability rules

- The database event is the source of truth; the visible countdown must be derived from timestamps.
- Do not maintain the countdown by decrementing a value in storage.
- If the device clock or timezone changes, recalculate the displayed due time from stored timestamps and timezone-aware scheduling rules.
- Reschedule the next notification after device reboot and app update where the platform allows it.
- If exact alarm permission is unavailable, explain that delivery may be delayed and link to the relevant system setting.
- Never record an administration because the reminder was dismissed or expired.
- If two reminders accidentally exist, recording once must cancel all obsolete pending reminders for that eye-drop schedule.

### Acceptance criteria

- Recording an administration immediately updates the next due time.
- Closing or force-stopping the app does not erase the saved schedule.
- Reopening the app rebuilds the timer correctly from saved timestamps.
- Snoozing does not alter the true last-given time.
- The history contains every confirmed administration and correction.

---

## 13. Module 8 — History and trends

### Goal

Make past activity easy to verify without presenting the app as a diagnostic system.

### History views

#### Timeline

A reverse-chronological list grouped by day, containing:

- Blood pressure readings.
- Blood glucose readings.
- Medication taken or skipped events.
- Eye-drop administration events.

#### Filtered history

Filters for:

- Date range.
- Event type.
- Medicine.
- Taken, skipped, or unresolved medication status.

#### Trends

Optional simple charts for blood pressure and blood glucose:

- Clear axes and units.
- Selectable 7-day, 30-day, and custom periods.
- Individual data points remain inspectable.
- No predictive claims, diagnostic labels, or colour-coded clinical zones by default.

### Record details

Every item has a detail view containing:

- Full date and time.
- Recorded values or action.
- Notes.
- Created time.
- Edited status and last edited time, if applicable.
- Edit and delete controls where safe.

### Acceptance criteria

- History is available without internet.
- Filters do not modify or delete records.
- Dates and units remain clear in all views.
- A corrected entry appears once with its updated data rather than as an unexplained duplicate.
- Large histories remain responsive through indexed queries and paginated or lazy-loaded lists.

---

## 14. Module 9 — Notifications and reminder management

### Goal

Deliver useful reminders while making notification health visible and understandable.

### Reminder types

- Morning medication reminder.
- Night medication reminder.
- Eye-drop due reminder.
- Optional measurement reminders for blood pressure and blood glucose.

### Notification content

Notifications should be concise and private on the lock screen. Example:

- `Morning medicines are due.`
- `Eye drops are due now.`
- `Blood pressure has not been recorded today.`

Avoid listing sensitive medicine names on the lock screen unless the user opts in.

### Permission and health checks

The app must detect and explain:

- Notification permission disabled.
- Exact alarm permission unavailable, where relevant.
- Battery optimisation likely to delay reminders.
- A scheduled reminder could not be registered.

The Today screen should show a small, actionable warning when reminders are impaired. Warnings should explain the effect and provide a path to settings.

### Scheduling rules

- Use stable identifiers for reminder schedules.
- Updating a schedule cancels obsolete notifications before creating replacements.
- Discontinuing a medicine cancels its future notifications.
- App startup performs a lightweight consistency check between active schedules and pending notifications.
- Reminder actions must be idempotent so repeated delivery or tapping does not duplicate events.

### Acceptance criteria

- Reminders can be configured and scheduled offline.
- Permission denial does not block logging features.
- The user can view all active reminder schedules in Settings.
- The app clearly reports degraded reminder reliability rather than pretending scheduling succeeded.

---

## 15. Module 10 — CSV export and local backup

### Goal

Allow the caregiver to share understandable records and protect against device loss without requiring cloud sync.

### CSV exports

Support separate export files:

- `blood_pressure.csv`
- `blood_glucose.csv`
- `medication_log.csv`
- `eye_drop_log.csv`
- `medicines.csv`

The user can select:

- Export type.
- Date range.
- Whether notes are included.
- Destination through the device share sheet.

### CSV requirements

- Use UTF-8 encoding.
- Include a header row.
- Use ISO 8601 timestamps with timezone offset.
- Include human-readable date/time fields where helpful.
- Include units in every relevant measurement row.
- Escape commas, quotation marks, and line breaks correctly.
- Never mix blood pressure and blood glucose into ambiguous value columns.
- Use stable, documented column names.

Suggested blood-pressure columns:

`record_id, measured_at, systolic_mmhg, diastolic_mmhg, pulse_bpm, notes, edited_at`

Suggested blood-glucose columns:

`record_id, measured_at, glucose_value, glucose_unit, context, notes, edited_at`

Suggested medication-log columns:

`record_id, scheduled_at, recorded_at, status, medicine_name, strength, instruction, notes, edited_at`

Suggested eye-drop columns:

`record_id, administered_at, eye_drop_name, interval_minutes, notes, edited_at`

### Local backup and restore

CSV is for sharing and analysis; it is not a complete application backup. A separate full backup should contain all app data and settings in a versioned format suitable for restoration.

Backup requirements:

- Manually create a local backup file.
- Restore only after previewing the patient name, backup date, and record counts.
- Validate file integrity and schema version before importing.
- Never overwrite current data without explicit confirmation.
- Prefer a merge-safe restore or create an automatic pre-restore backup.
- Report partial failures clearly.

### Acceptance criteria

- Export works entirely offline up to the point where the user chooses an external sharing destination.
- The generated CSV opens correctly in common spreadsheet applications.
- Exporting never modifies source records.
- Cancelling the share sheet leaves no misleading success state.
- Restore cannot silently erase the current database.

---

## 16. Module 11 — Settings, privacy, and accessibility

### Goal

Give the user control over schedules, display preferences, privacy, and data maintenance without cluttering daily screens.

### Settings sections

#### Patient

- Display name.
- Glucose unit.
- Time format.

#### Routine

- Morning time.
- Night time.
- Measurement reminders.
- Eye-drop interval and overnight behaviour.

#### Notifications

- Permission status.
- Active schedules.
- Sounds and vibration.
- Battery optimisation guidance.
- Test notification.

#### Appearance and accessibility

- System, light, or dark theme.
- Text scaling support.
- High-contrast option if needed.
- Reduce-motion preference.

#### Privacy and data

- App lock with device biometrics or PIN.
- Hide sensitive notification details.
- CSV export.
- Full backup and restore.
- Delete all data.

### Privacy requirements

- Store data only in the app's protected local storage.
- Do not write the database to publicly accessible folders.
- Temporary export files should be cleaned up when practical.
- Authentication secrets or PINs must not be stored as plain text.
- Biometric protection should use the operating system's secure authentication APIs.
- `Delete all data` requires clear confirmation and explains that the action cannot be undone unless a backup exists.

### Accessibility requirements

- Meet at least WCAG AA contrast for text and controls.
- Minimum touch target of approximately 48 × 48 logical pixels.
- Do not communicate status through colour alone.
- Provide semantic labels for screen readers.
- Support device text scaling without clipping critical actions.
- Use plain language and avoid abbreviations without labels.
- Keep destructive actions visually distinct from primary care actions.

---

## 17. Modern minimalistic design direction

### Visual character

The interface should feel calm, trustworthy, warm, and domestic—not like a hospital administration system. It should use generous spacing, a restrained palette, strong typography, rounded surfaces, and very little visual noise.

### Layout

- Use a consistent 8-point spacing system.
- Keep content in a single readable column on phones.
- Use cards only to group meaningful information, not around every label.
- Prioritise whitespace over divider-heavy layouts.
- Keep the primary action near the bottom or within easy thumb reach where appropriate.
- Place related value, unit, and timestamp information together.

### Typography

- Use one modern sans-serif family, preferably the platform default or a bundled font that works offline.
- Use a clear type hierarchy: page title, section title, body, supporting text, and label.
- Use tabular figures for measurements and countdowns where supported.
- Avoid very light font weights for health data.

### Colour

A suggested neutral palette:

- Warm off-white or very light grey background.
- Near-black primary text.
- Muted grey secondary text.
- Deep teal or green primary accent.
- Amber for due-soon status.
- Red reserved for overdue state, errors, and destructive actions.

Colour must not imply a clinical interpretation of a measurement. A blood pressure number should not become red simply because the app assumes it is medically abnormal.

### Components

- Rounded rectangular primary buttons with direct verbs: `Save reading`, `Drops given now`, `Mark as taken`.
- Compact status chips with an icon and text.
- Bottom sheets for quick recording choices.
- Large numeric inputs for measurements.
- Calm empty states that explain the next action.
- Skeleton or subtle progress states only for meaningful local work; most database actions should feel immediate.

### Motion

- Use short transitions to show state changes and navigation context.
- A completed task may animate into its completed state once, subtly.
- Avoid celebration effects, bouncing alarms, or animation that delays urgent actions.
- Respect the device's reduced-motion preference.

### Writing style

- Use direct, neutral labels.
- Prefer `Morning medicines are due` over `You forgot the medicines`.
- Prefer `No reading recorded today` over `Missing data!`.
- Prefer `Could not schedule reminder` over pretending the reminder is active.
- Never shame the caregiver for missed or overdue tasks.

---

## 18. Data model

The local data model should contain the following main entities.

### Patient

- ID
- Display name
- Preferred glucose unit
- Time format
- Created and updated timestamps

### Medicine

- ID
- Name
- Strength
- Form
- Instructions
- Start and end dates
- Active status
- Notes
- Created and updated timestamps

### Medication schedule

- ID
- Medicine ID
- Schedule type
- Local scheduled time
- Selected weekdays
- Active status
- Effective start and end dates

### Medication event

- ID
- Medicine ID
- Schedule ID or occurrence key
- Scheduled date and time
- Recorded date and time
- Status: taken or skipped
- Snapshot name, strength, and instructions
- Notes
- Created and edited timestamps

### Measurement

- ID
- Type: blood pressure or blood glucose
- Measured date and time
- Systolic
- Diastolic
- Pulse
- Glucose value
- Glucose unit
- Glucose context
- Notes
- Created and edited timestamps

### Eye-drop schedule

- ID
- Label
- Interval in minutes
- Reminder settings
- Overnight behaviour
- Active status
- Updated timestamp

### Eye-drop event

- ID
- Eye-drop schedule ID
- Administered date and time
- Interval snapshot
- Notes
- Created and edited timestamps

### App setting

- Key
- Value
- Updated timestamp

### Data integrity rules

- Use generated stable IDs, not list positions.
- Store timestamps in an unambiguous format and preserve timezone context.
- Use database transactions for bulk medication actions.
- Use unique occurrence keys to prevent duplicate medication events.
- Add indexes for timestamps, event types, medicine IDs, and active schedules.
- Use schema migrations; never destroy the local database during an app update.
- Keep historical snapshots when referenced directory data may later change.

---

## 19. Technical direction

### Recommended stack

- **Flutter** for the Android-first mobile application.
- **Drift with SQLite** for typed, durable local storage and migrations.
- **Riverpod** for state management and dependency boundaries.
- **flutter_local_notifications** for local notification delivery and actions.
- **timezone** for timezone-aware scheduling.
- **csv** for standards-compliant CSV generation.
- **share_plus** for the platform share sheet.
- **local_auth** for biometric or device-authentication protection.
- **fl_chart** only when trend charts are introduced.

### Architectural layers

#### Presentation

Screens, widgets, forms, interaction states, navigation, and accessibility semantics.

#### Application

Use cases such as record measurement, mark medicine taken, record eye drops, rebuild reminders, export data, and restore backup.

#### Domain

Models and rules for schedules, occurrences, timestamps, statuses, and validation.

#### Data

Drift database, repositories, migrations, export adapters, backup adapter, and notification scheduler implementation.

The UI must not write directly to database tables or schedule notifications itself. A single application action should coordinate the database transaction and notification update so the two do not drift apart.

---

## 20. Cross-cutting reliability requirements

### 20.1 Database durability

- Commit each user-confirmed action to SQLite before showing success.
- Use transactions for multi-record operations.
- Handle failed writes visibly and leave the form recoverable.
- Protect against duplicate submissions.
- Test migrations with realistic existing data.
- Never reset the database automatically after a migration error.

### 20.2 Reminder consistency

- Store reminder intent in the database.
- Treat operating-system notification schedules as a rebuildable projection of database state.
- Reconcile active database schedules with pending notifications on startup.
- Rebuild reminders after reboot, timezone change, permission restoration, and app update when supported.
- Cancel stale notifications after schedule edits or discontinuation.
- Surface failed scheduling instead of silently ignoring it.

### 20.3 Clock and calendar handling

- Store actual health-event times independently from daily schedule definitions.
- Correctly handle midnight, daylight-saving changes, timezone changes, and manual clock changes.
- Build day views from local calendar boundaries while retaining unambiguous timestamps.
- Never depend on a continuously running in-app timer for reminder correctness.

### 20.4 Idempotency

- Repeating the same notification action must not create a duplicate event.
- Bulk medication completion must be safe if the operation is retried.
- Exports may be repeated without altering records.
- Reminder reconciliation may run repeatedly without multiplying notifications.

### 20.5 Error recovery

- Preserve entered form values after a recoverable error.
- Explain what failed and what remains saved.
- Provide a retry action for exports, backups, and scheduling failures.
- Log technical errors locally without including unnecessary health content.
- Include a user-accessible diagnostics summary for reminder permission and scheduling status.

### 20.6 Device and operating-system behaviour

- Test app restart, force-stop, device reboot, low battery, battery optimisation, permission denial, and timezone change.
- Explain that some device manufacturers delay background notifications.
- Provide device-settings shortcuts only where supported and safe.
- The app remains fully usable for manual logging even when reminders are unavailable.

### 20.7 Backup safety

- Version the backup schema.
- Validate backups before changing current data.
- Create a safety backup before restore where practical.
- Never delete the only copy of a backup automatically.
- Display record counts after backup and restore.

### 20.8 Privacy and security

- Keep the production database in protected app storage.
- Do not transmit data by default.
- Do not include third-party advertising or behavioural analytics.
- Redact sensitive values from crash logs and notification previews where configured.
- Require device authentication before opening the app when app lock is enabled.

---

## 21. Empty, loading, success, and error states

Every module must deliberately support these states.

### Empty

Explain what is missing and offer one action. Example: `No medicines added yet` with `Add medicine`.

### Loading

Local queries should be quick. Use restrained loading indicators only when necessary and never replace the entire dashboard with a spinner for a small update.

### Success

Update the interface immediately after the committed write. Use a short confirmation such as `Blood pressure saved` without blocking the next action.

### Error

State what could not be completed and preserve user input. Example: `The reading could not be saved. Your values are still here—try again.`

### Destructive confirmation

Name the exact object being deleted and explain the consequence. Avoid vague prompts such as `Are you sure?`.

---

## 22. Testing requirements

### Unit tests

- Schedule occurrence generation.
- Eye-drop next-due calculation.
- Midnight and timezone cases.
- Medication completion state calculation.
- Duplicate-event prevention.
- CSV escaping and column generation.
- Input validation.
- Backup schema validation.

### Database tests

- Insert, update, delete, and history queries.
- Transaction rollback during bulk medication logging.
- Migrations from every released schema version.
- Medicine discontinuation with retained logs.
- Large history query performance.

### Notification tests

- Schedule, reschedule, cancel, snooze, and action handling.
- Reminder reconciliation after restart.
- Permission denial and later restoration.
- Device reboot recovery.
- Repeated notification action handling.

### Widget and accessibility tests

- Large text scaling.
- Screen-reader labels.
- Minimum touch targets.
- Colour-independent task states.
- Form error announcements.
- Light and dark themes.

### End-to-end scenarios

1. Complete onboarding offline, add medicines, and use the morning checklist.
2. Record blood pressure and glucose and verify both in History.
3. Record eye drops, restart the app, and verify the next due time.
4. Snooze eye drops and confirm that last-given time does not change.
5. Edit a medicine schedule and verify that history remains unchanged.
6. Reboot the device and verify active reminders are restored.
7. Export each CSV and open it in a spreadsheet application.
8. Create a backup, add new data, restore safely, and verify results.
9. Disable notifications and confirm manual logging remains functional.

---

## 23. MVP scope

The first releasable version includes:

- Offline onboarding for one patient.
- Today dashboard.
- Blood pressure recording and history.
- Blood glucose recording and history.
- Current and discontinued medicine directory.
- Morning and night medication checklists.
- Eye-drop interval timer and reminders.
- Local notification permission/status handling.
- Unified history with filters.
- CSV export.
- Full local backup and restore.
- Light and dark themes.
- Basic biometric or device-authentication app lock.
- Accessibility fundamentals.

---

## 24. Explicitly out of scope for the MVP

- Medical diagnosis or treatment advice.
- Automatic interpretation of measurements.
- Emergency detection or emergency-service contact.
- Dosage recommendations.
- Drug interaction checking.
- Automatic instructions for missed doses.
- Cloud accounts or multi-device sync.
- Remote clinician portal.
- Multiple patients.
- Medicine stock or pharmacy ordering.
- Appointment management.
- Insurance or billing features.
- AI-generated health guidance.

These may be evaluated later, but none should delay the reliable completion of the core daily routine.

---

## 25. Delivery milestones

### Milestone 1 — Foundation

- Establish project architecture and design tokens.
- Create the Drift database and migrations.
- Implement patient settings and onboarding.
- Build navigation and reusable form components.

### Milestone 2 — Measurements

- Implement blood pressure recording.
- Implement blood glucose recording.
- Build measurement history and correction flows.

### Milestone 3 — Medicines

- Build the medicine directory.
- Implement schedules and daily occurrence generation.
- Build morning and night checklists.
- Add medication history.

### Milestone 4 — Eye drops and reminders

- Implement interval-based eye-drop events.
- Schedule, snooze, cancel, and rebuild notifications.
- Add notification-health diagnostics.
- Test restart and reboot behaviour on a real device.

### Milestone 5 — Dashboard and unified history

- Assemble Today state from all modules.
- Add priority and status logic.
- Build unified history, filters, and optional simple charts.

### Milestone 6 — Data portability and hardening

- Add CSV export.
- Add full backup and safe restore.
- Add app lock and privacy settings.
- Complete accessibility, performance, migration, and reliability tests.

---

## 26. Final release checklist

The MVP is ready for daily use only when:

- All core actions work in airplane mode.
- No action is marked complete without explicit confirmation.
- Saved records survive app restart and device reboot.
- Eye-drop due time is restored correctly after the app is closed.
- Reminder limitations and disabled permissions are visible.
- Medication schedule changes do not corrupt historical records.
- Duplicate notification actions do not create duplicate logs.
- CSV files preserve dates, times, units, and special characters.
- Backup and restore have been tested with real sample data.
- The interface works with large text and screen readers.
- Destructive actions require specific confirmation.
- The app makes no unsupported medical decisions or treatment recommendations.
- The complete daily workflow has been tested on the actual phone that will be used.

---

## 27. Long-term direction

After the offline MVP proves dependable in daily use, future versions may consider encrypted device-to-device backup, multiple trusted caregivers, medication stock alerts, appointment notes, clinician-defined measurement ranges, and printable reports.

Any expansion must preserve the original character of the product: a small, calm, private, and reliable caregiver companion. New capabilities should be added only when they reduce real caregiving work without making the daily routine harder to understand.
