# FarmDone — Database Design

* **Author:** Amara Finbarrs-Ezema
* **ERD Diagram:** [FarmDone ERD Diagram](./images/erd-diagram.jpeg)
* **Related Spec:** [MVP Functional Specification](./mvp-functional-spec.md)

<!-- Optional: Save your diagram to docs/images/erd-diagram.png and uncomment below -->
<!-- ![FarmDone ERD Diagram](./images/erd-diagram.png) -->

---

## 1. Core MVP Models Overview

1. **Owner (Farmer)** — Primary account holder managing farms, divisions, and workers.
2. **Farm** — Operational farm entity belonging to an Owner.
3. **Address** — Polymorphic location record attachable to Farms or Users.
4. **Worker** — Staff accounts assigned to farm tasks.
5. **Division** — High-level farm categories (`Animals`, `Plants`, `Inventory` by default).
6. **Sub-Division** — Specific cohorts, plots, or batches within a Division.
7. **Task** — Actionable work items assigned to Workers within a Sub-Division.
8. **Tag & Tagging** — Reusable labels and a join table linking tags to tasks or engagements.
9. **Chat & ChatBubble** — Task-linked messaging threads and individual message entries.
10. **Engagement (Subtypes: Text, Photo, Video, VoiceNote)** — Rich media and geotagged updates attached to activity logs.

---

## 2. Core Account & Farm Models

### 2.1 Owner (Farmer)
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | Auto-incrementing ID |
| `first_name` | `string` | Required | |
| `middle_name` | `string` | Optional | |
| `last_name` | `string` | Required | |
| `dob` | `datetime` | Required | Date of birth |
| `avatar` | `attachment` | Optional | ActiveStorage / planned enhancement |
| `email` | `string` | Required, Unique | Devise authentication |
| `encrypted_password` | `string` | Required | Devise encrypted credential |
| `mobile_number` | `string` | Optional, Unique | Supported as alternate login identifier |

### 2.2 Farm
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `farm_name` | `string` | Required | |
| `owner_id` | `integer` | Foreign Key, Required | References `owners.id` |
| `about` | `text` | Optional | Farm description |
| `avatar` | `attachment` | Optional | Planned for a later version |

### 2.3 Address (Polymorphic)
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `addressable_type` | `string` | Required | Polymorphic model type (e.g., `Farm`) |
| `addressable_id` | `integer` | Required | Polymorphic record ID |
| `street_address_1` | `string` | Required | |
| `street_address_2` | `string` | Optional | |
| `city` | `string` | Required | City / Town |
| `state` | `string` | Required | State / Province / Region |
| `postal_code` | `string` | Required | |
| `country_code` | `string` | Optional | ISO country code |
| `latitude` | `decimal` | Optional | Geolocation coordinate |
| `longitude` | `decimal` | Optional | Geolocation coordinate |

### 2.4 Worker
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `first_name` | `string` | Required | |
| `middle_name` | `string` | Optional | |
| `last_name` | `string` | Required | |
| `avatar` | `attachment` | Optional | |
| `email` | `string` | Required, Unique | |
| `encrypted_password` | `string` | Required | |
| `mobile_number` | `string` | Optional | |

---

## 3. Operations & Task Management Models

### 3.1 Division
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `name` | `string` | Required | Defaults: `Animals`, `Plants`, `Inventory` |
| `default` | `boolean` | Required | Flags system-seeded default divisions |

### 3.2 Sub-Division
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `division_id` | `integer` | Foreign Key, Required | References `divisions.id` |
| `name` | `string` | Required | |
| `reference_no` | `string` | Optional | Batch, pen, or plot identifier |
| `quantity` | `integer` | Optional | Headcount or unit count |

### 3.3 Task
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `detail` | `text` | Required | Task instructions |
| `completed` | `boolean` | Required | Default: `false` |
| `sub_division_id` | `integer` | Foreign Key, Required | References `sub_divisions.id` |
| `worker_id` | `integer` | Foreign Key, Required | References `workers.id` |
| `created_at` | `datetime` | Required | Rails timestamp |
| `updated_at` | `datetime` | Required | Rails timestamp |
| `completed_at` | `datetime` | Optional | Populated upon task completion |

### 3.4 Tag
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `name` | `string` | Required, Unique | Reusable label name |
| `color` | `string` | Optional | Hex code or UI badge token |

### 3.5 Tagging (Join Table)
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `tag_id` | `integer` | Foreign Key, Required | References `tags.id` |
| `taggable_type` | `string` | Required | Polymorphic target (`Engagement` or `Task`) |
| `taggable_id` | `integer` | Required | Polymorphic record ID |

---

## 4. Communication & Engagement Models

### 4.1 Chat
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | Conversation container |
| `task_id` | `integer` | Foreign Key, Required, Unique | References `tasks.id` (1-to-1 thread per task) |

### 4.2 ChatBubble
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `chat_id` | `integer` | Foreign Key, Required | References `chats.id` |
| `sender` | `string` | Required | Sender role/identifier |
| `content_type` | `string` | Required | Payload discriminator |

### 4.3 Engagement Media Subtypes

#### Text
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `content` | `text` | Required | |
| `latitude` | `decimal` | Required | |
| `longitude` | `decimal` | Optional | |
| `horizontal_accuracy` | `float` | Optional | GPS accuracy in meters |

#### Photo
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `file_type` | `string` | Required | MIME type (e.g., `image/jpeg`) |
| `file_size` | `integer` | Required | Size in bytes |
| `latitude` | `decimal` | Optional | |
| `longitude` | `decimal` | Optional | |
| `horizontal_accuracy` | `float` | Optional | GPS accuracy in meters |

#### Video
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `file_type` | `string` | Required | MIME type (e.g., `video/mp4`) |
| `file_size` | `integer` | Required | Size in bytes |
| `duration_ms` | `integer` | Required | Clip length in milliseconds |
| `device_info` | `string` | Optional | Capture device metadata |
| `latitude` | `decimal` | Optional | |
| `longitude` | `decimal` | Optional | |
| `horizontal_accuracy` | `float` | Optional | GPS accuracy in meters |

#### VoiceNote
| Attribute | Type | Constraint | Notes |
| :--- | :--- | :--- | :--- |
| `id` | `integer` | Primary Key, Required | |
| `type` | `string` | Required | Audio format / MIME type |
| `content` | `string` | Required | Storage reference or transcript |
