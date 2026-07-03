# Story 1.1: Đăng ký / đăng nhập bằng số điện thoại

Status: ready-for-dev

<!-- Note: Validation is optional. Run validate-create-story for quality check before dev-story. -->

## Story

As a new or returning local user,
I want to sign in with my phone number and OTP verification,
so that I can access ShareGanNha securely and quickly without creating a separate account.

## Acceptance Criteria

1. [AC-1] The user can enter a valid phone number and request an OTP code.
2. [AC-2] The system sends an OTP code to the provided phone number and shows a confirmation state.
3. [AC-3] The user can enter the OTP code and complete authentication successfully.
4. [AC-4] Invalid or expired OTP codes display a clear error message and allow retry.
5. [AC-5] Successful sign-in creates or resumes a user profile and navigates into the main app flow.
6. [AC-6] Authentication failures do not leak any sensitive information.

## Tasks / Subtasks

- [ ] Task 1 (AC-1, AC-2): Build the phone number entry screen and OTP request flow.
  - [ ] Design and implement input validation for phone number format.
  - [ ] Add UI states for phone entry, sending request, success, and error.
  - [ ] Call Supabase Auth phone OTP endpoint or equivalent service.
- [ ] Task 2 (AC-3, AC-4): Build the OTP code verification screen.
  - [ ] Implement a 4-6 digit OTP input UI with paste support.
  - [ ] Handle OTP submission and server response.
  - [ ] Show inline errors for invalid or expired codes.
- [ ] Task 3 (AC-5): Persist the authenticated user session and navigate to the app home.
  - [ ] Store auth session securely using Supabase client session management.
  - [ ] Create or load user metadata profile in Supabase if first sign-in.
  - [ ] On success, move user into the primary feed/discovery experience.
- [ ] Task 4 (AC-6): Harden error handling and privacy.
  - [ ] Do not expose whether the phone number is registered.
  - [ ] Rate-limit OTP requests to prevent abuse.
  - [ ] Provide retry guidance and support for OTP resend.

## Dev Notes

- Relevant architecture patterns and constraints:
  - Use Supabase Auth for phone + OTP authentication, consistent with backend architecture.
  - Keep auth flow lightweight and mobile-first, since onboarding speed is critical.
  - Ensure session state is integrated with the app's Supabase client and persisted across app restarts.
  - Do not require full profile completion before granting access; the first login should land on the main discovery/feed page and prompt profile completion later.

- Source tree components to touch:
  - Flutter auth module / screens: `auth/phone_sign_in.dart`, `auth/otp_verification.dart`
  - Supabase integration layer: `services/auth_service.dart` or similar.
  - App navigation: `routes.dart` or equivalent to transition into main app flow.
  - Session persistence: `auth/session_manager.dart` or Supabase client wrapper.

- Testing standards summary:
  - Validate phone format edge cases (local and international formats, empty input).
  - Verify OTP submission with both valid and invalid codes.
  - Test navigation flows for success, error, and resend scenarios.
  - Confirm session persistence across app restart.

### Project Structure Notes

- Alignment with unified project structure:
  - Put auth-specific screens and services inside `lib/auth/` or equivalent.
  - Keep Supabase client initialization centralized, not duplicated in auth screens.
  - Use consistent naming and state management patterns already present in the app (e.g. Provider, Riverpod, or Bloc).

- Detected conflicts or variances:
  - No existing story files currently exist in the repo, so this file will become the first ready-for-dev story.
  - If a `stories/` folder is not previously used, this structure is acceptable and aligns with the BMAD story convention.

### References

- [Source: docs/ShareGanNha-PRD.md#4.1-xac-thuc-va-quan-ly-tai-khoan]
- [Source: docs/ShareGanNha-architecture.md#2.1-Ứng-dụng-Flutter]
- [Source: docs/ShareGanNha-architecture.md#2.2-Supabase-Backend]

## Dev Agent Record

### Agent Model Used

Raptor mini

### Debug Log References

### Completion Notes List

### File List
