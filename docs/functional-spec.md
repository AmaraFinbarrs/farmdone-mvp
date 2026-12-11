# FarmDone — Functional Specification

> **Status:** Living Document (updated iteratively alongside development)

## 1. Implementation Status Overview

| Feature Area | Status | Notes |
| :--- | :--- | :--- |
| **Authentication (Devise)** | ✅ Implemented | Custom registration & dual email/phone login flow |
| **Role-Based Dashboard** | 📝 Specified / In Progress | Core navigation & role separation defined below |
| **Payments (Stripe, Paystack, Flutterwave)** | 📋 Planned | Multi-gateway support for local & international billing |
| **Progressive Web App (PWA)** | 📋 Planned | Offline-first field usability |
| **Developer Analytics & Blog** | 💡 Exploratory | Basic usage telemetry; optional dev blog |

---

## 2. Core MVP Features

### 2.1 Authentication & Onboarding (Devise) — *Implemented*
Supports distinct user registration and flexible login identifiers suited for smallholder farmers.

* **Farm Owner Registration Fields:**
  * First Name, Middle Name, Last Name
  * Date of Birth
  * Avatar (Profile Picture)
  * Email Address & Phone Number
  * Preferred Login Identifier (`Email` or `Phone Number` for subsequent sign-ins)


### 2.2 Role-Based Dashboard & Navigation — *In Design*
The home dashboard provides an operational overview and quick access to role-specific workflows.

#### Shared Capabilities (Owners & Workers)
* **ToolShed (Developer Feedback Hub):** Direct channel for users to report bugs, flag usability issues, and submit feature suggestions to the development team.
* **Notifications:** Receive operational updates, task alerts, and responses to submitted ToolShed feedback.
* **Profile:** Manage personal details, avatar, and login preferences.

#### Farm Owner Capabilities
* **Farms:** Create and manage farm locations/divisions.
* **Workers:** Invite, assign, and manage farm staff.
* **Tasks:** Create, assign, and monitor farm activities.

#### Farm Worker Capabilities
* **My Tasks:** View and update assigned daily tasks.

## 3. Post-MVP & Future Enhancements
* **Multi-Gateway Payments:** Integration with Paystack, Flutterwave, and Stripe.
* **PWA Support:** Installable mobile experience with resilient connectivity.
* **Basic Telemetry:** Developer-facing analytics to monitor feature adoption.
* **Development Blog (Optional):** Public changelog and engineering notes.