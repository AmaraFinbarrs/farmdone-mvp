# User Stories

## Role: Farmer
> **System Rule:** Each farm can only have one farmer and many farm workers/employees/staff.

### Epic 1: Account & Farm Management
1. **Account & Profile Setup**
   * **Story:** As a Farmer, I want to create an account and automatically receive a profile, so that I can establish my identity on the platform.
   * **Acceptance Criteria:**
     * User can register with valid credentials.
     * A default profile is automatically generated upon successful account creation.
     * User can log in and log out securely.
     * User can read, update, and delete (RUD) their profile information and account.

2. **Farm Management**
   * **Story:** As a Farmer, I want to create, view, update, and delete one or more farms and their contents, so that I can manage all my agricultural properties in one place.
   * **Acceptance Criteria:**
     * Farmer can add multiple farms under a single account.
     * Farmer is assigned as the sole owner/head of each created farm.
     * Farmer can edit or delete farm details and associated contents.

3. **Farm Divisions & Sub-Divisions**
   * **Story:** As a Farmer, I want to view system-defined farm divisions and manage custom sub-divisions within them, so that I can organize my farm operations accurately.
   * **Acceptance Criteria:**
     * Farmer can read (view-only) the four fixed division types: **Plants**, **Animals**, **Inventory**, and **Others**.
     * Farmer cannot create, edit, or delete the top-level division types.
     * Farmer can create, read, update, and delete (CRUD) custom sub-divisions under any division (e.g., *maize* under Plants, *pigs* under Animals, *tractor* under Inventory).

4. **Platform Feedback**
   * **Story:** As a Farmer, I want to submit feedback and bug reports, so that the development team can improve the app and fix issues.
   * **Acceptance Criteria:**
     * Farmer can access a feedback/bug report form and submit text/details successfully.

---

### Epic 2: Worker & Task Management
1. **Worker Account Provisioning**
   * **Story:** As a Farmer, I want to create and manage accounts for my farm workers, so that I can control who has access to my farm's operations.
   * **Acceptance Criteria:**
     * Farmer can CRUD worker accounts and assign them to specific farms/hierarchies.

2. **Task Assignment**
   * **Story:** As a Farmer, I want to create and manage tasks under specific sub-divisions, so that workers know what daily activities need to be done.
   * **Acceptance Criteria:**
     * Farmer can CRUD tasks (e.g., *Morning Feed*, *Morning Bath*) linked to a sub-division.
     * Farmer can configure each engagement requirement (notes, images, short clips) as either **optional** or **compulsory** per task.

3. **Worker Engagement Review & Accountability**
   * **Story:** As a Farmer, I want to view worker task completions, tagged notes, and in-app media, so that I can verify work quality and ensure accountability.
   * **Acceptance Criteria:**
     * Farmer can view checked tasks, attached notes with tags, photos, and short video clips.
     * Media uploads are restricted strictly to in-app camera capture (no gallery uploads allowed) to prevent falsified reports.

4. **Remarks & Task Communication**
   * **Story:** As a Farmer, I want to post remarks and chat with workers under tasks, so that I can give feedback and clarify instructions.
   * **Acceptance Criteria:**
     * Farmer can CRUD remarks and chat messages within task threads.

---

## Role: Farm Worker
> **System Rule:** Each farm can have one or more farm workers.

### Epic 3: Onboarding & Profile
1. **First-Time Login & Password Reset**
   * **Story:** As a Farm Worker, I want to log in using credentials created by my farmer and set a new password, so that my account remains secure.
   * **Acceptance Criteria:**
     * Worker can log in with farmer-generated credentials.
     * System forces a mandatory password change upon first login before granting dashboard access.

2. **Profile Management**
   * **Story:** As a Farm Worker, I want to view and update permitted fields on my profile, so that my personal details stay up to date.
   * **Acceptance Criteria:**
     * Worker can read and update (RU) allowed profile fields, while restricted fields (e.g., role/hierarchy) remain read-only.

---

### Epic 4: Task Execution & Reporting
1. **Task Completion**
   * **Story:** As a Farm Worker, I want to view and check off tasks assigned by the farmer, so that my progress is recorded.
   * **Acceptance Criteria:**
     * Worker can view assigned tasks and mark them as completed/checked (provided all compulsory engagement items are attached).

2. **Notes & Tags**
   * **Story:** As a Farm Worker, I want to add and tag notes on tasks, so that I can document important observations.
   * **Acceptance Criteria:**
     * Worker can CRUD notes on checked tasks and attach descriptive tags to those notes.

3. **In-App Media Capture**
   * **Story:** As a Farm Worker, I want to capture and attach photos and short video clips to tasks, so that I can provide visual proof of work.
   * **Acceptance Criteria:**
     * Worker can CRUD photos and short clips captured directly through the in-app camera.
     * Selecting existing media from the device gallery is disabled.

4. **Remarks, Chats & Notifications**
   * **Story:** As a Farm Worker, I want to read farmer remarks, reply in note chats, and receive app notifications, so that I stay informed on updates and feedback.
   * **Acceptance Criteria:**
     * Worker can read remarks left by the farmer.
     * Worker can CRUD chat replies under notes once the farmer responds.
     * Worker receives push/in-app notifications for new tasks, remarks, and chat replies.
