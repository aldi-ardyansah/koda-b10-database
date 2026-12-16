# Koda Batch 10 - Weekly 9

Database project untuk aplikasi WargaReport menggunakan PostgreSQL.

## ERD Mermaid
```mermaid
erDiagram
    USERS {
        int id PK
        varchar name
        varchar email UK
        text password_hash
        varchar phone
        varchar nik
        text profile_image
        timestamp created_at
        timestamp updated_at
    }

    USER_SETTINGS {
        int id PK
        int user_id FK, UK
        boolean email_status_transitions
        boolean urgent_sms_alerts
        boolean weekly_ward_resolution_digest
        timestamp created_at
        timestamp updated_at
    }

    OFFICERS {
        int id PK
        int agency_id FK
        varchar name
        varchar email UK
        text password_hash
        varchar badge_id UK
        boolean status
        timestamp created_at
        timestamp updated_at
    }

    ADMINS {
        int id PK
        varchar name
        varchar email UK
        text password_hash
        timestamp created_at
        timestamp updated_at
    }

    AGENCIES {
        int id PK
        varchar name
        text description
        varchar email
        varchar phone
        text address
        timestamp created_at
        timestamp updated_at
    }

    CATEGORIES {
        int id PK
        varchar name
        text description
        timestamp created_at
        timestamp updated_at
    }

    AGENCY_CATEGORIES {
        int id PK
        int agency_id FK
        int category_id FK
    }

    REPORTS {
        bigint id PK
        int user_id FK
        int category_id FK
        int agency_id FK
        int officer_id FK
        varchar reference UK
        varchar title
        text description
        varchar district
        varchar place
        text address
        varchar coordinates
        boolean anonymous
        varchar reporter_name
        varchar reporter_email
        varchar reporter_phone
        boolean notification_email
        boolean notification_sms
        varchar status
        varchar priority
        int sla_hours
        timestamp due_at
        text rejection_reason
        timestamp created_at
        timestamp updated_at
    }

    REPORT_ATTACHMENTS {
        int id PK
        bigint report_id FK
        varchar file_name
        varchar file_type
        bigint file_size
        text file_data
        timestamp uploaded_at
    }

    REPORT_ASSIGNMENTS {
        int id PK
        bigint report_id FK
        int officer_id FK
        timestamp assigned_at
        timestamp ended_at
        text notes
    }

    ACTIVITY_HISTORY {
        int id PK
        bigint report_id FK
        varchar actor_type
        int actor_id
        varchar status
        text note
        timestamp created_at
    }

    REPORT_ESCALATIONS {
        int id PK
        bigint report_id FK
        varchar actor_type
        int actor_id
        varchar reason
        text description
        varchar status
        timestamp created_at
    }

    NOTIFICATIONS {
        int id PK
        varchar recipient_type
        int recipient_id
        bigint report_id FK
        varchar type
        boolean is_read
        timestamp created_at
    }

    REPORT_UPVOTES {
        int id PK
        bigint report_id FK
        int user_id FK
        timestamp created_at
    }

    REPORT_COMMENTS {
        int id PK
        bigint report_id FK
        varchar author_type
        int author_id
        text comment
        timestamp created_at
    }

    USERS ||--o| USER_SETTINGS : configures
    USERS ||--o{ REPORTS : submits
    USERS ||--o{ REPORT_UPVOTES : gives

    AGENCIES ||--o{ OFFICERS : employs
    AGENCIES ||--o{ REPORTS : handles
    AGENCIES ||--o{ AGENCY_CATEGORIES : manages

    CATEGORIES ||--o{ REPORTS : classifies
    CATEGORIES ||--o{ AGENCY_CATEGORIES : assigned_to

    OFFICERS ||--o{ REPORTS : handles
    OFFICERS ||--o{ REPORT_ASSIGNMENTS : receives

    REPORTS ||--o{ REPORT_ATTACHMENTS : contains
    REPORTS ||--o{ REPORT_ASSIGNMENTS : has
    REPORTS ||--o{ ACTIVITY_HISTORY : records
    REPORTS ||--o{ REPORT_ESCALATIONS : has
    REPORTS ||--o{ NOTIFICATIONS : generates
    REPORTS ||--o{ REPORT_UPVOTES : receives
    REPORTS ||--o{ REPORT_COMMENTS : contains
```

## ERD dbDiagram
```
Table users {
  id int [pk, increment]
  name varchar(100) [not null]
  email varchar(255) [not null, unique]
  password_hash text [not null]
  phone varchar(20)
  nik varchar(16) [not null]
  profile_image text
  created_at timestamp
  updated_at timestamp
}

Table user_settings {
  id int [pk, increment]
  user_id int [not null, unique]
  email_status_transitions boolean [not null, default: true]
  urgent_sms_alerts boolean [not null, default: false]
  weekly_ward_resolution_digest boolean [not null, default: false]
  created_at timestamp
  updated_at timestamp
}

Table officers {
  id int [pk, increment]
  agency_id int [not null]
  name varchar(100) [not null]
  email varchar(255) [not null, unique]
  password_hash text [not null]
  badge_id varchar(50) [unique]
  status boolean [not null]
  created_at timestamp
  updated_at timestamp
}

Table admins {
  id int [pk, increment]
  name varchar(100) [not null]
  email varchar(255) [not null, unique]
  password_hash text [not null]
  created_at timestamp
  updated_at timestamp
}

Table agencies {
  id int [pk, increment]
  name varchar(150) [not null]
  description text
  email varchar(255)
  phone varchar(20)
  address text
  created_at timestamp
  updated_at timestamp
}

Table categories {
  id int [pk, increment]
  name varchar(100) [not null]
  description text
  created_at timestamp
  updated_at timestamp
}

Table agency_categories {
  id int [pk, increment]
  agency_id int [not null]
  category_id int [not null]

  indexes {
    (agency_id, category_id) [unique]
  }
}

Table reports {
  id bigint [pk, increment]
  user_id int [not null]
  category_id int [not null]
  agency_id int
  officer_id int
  reference varchar(50) [not null, unique]
  title varchar(255) [not null]
  description text [not null]
  district varchar(100)
  place varchar(255)
  address text [not null]
  coordinates varchar(100)
  anonymous boolean [not null, default: false]
  reporter_name varchar(100) [not null]
  reporter_email varchar(255) [not null]
  reporter_phone varchar(20)
  notification_email boolean [not null, default: false]
  notification_sms boolean [not null, default: false]
  status varchar(50) [not null]
  priority varchar(50) [not null]
  sla_hours int
  due_at timestamp
  rejection_reason text
  created_at timestamp
  updated_at timestamp
}

Table report_attachments {
  id int [pk, increment]
  report_id bigint [not null]
  file_name varchar(255) [not null]
  file_type varchar(100) [not null]
  file_size bigint [not null]
  file_data text [not null]
  uploaded_at timestamp
}

Table report_assignments {
  id int [pk, increment]
  report_id bigint [not null]
  officer_id int [not null]
  assigned_at timestamp
  ended_at timestamp
  notes text
}

Table activity_history {
  id int [pk, increment]
  report_id bigint [not null]
  actor_type varchar(50) [not null]
  actor_id int
  status varchar(50)
  note text
  created_at timestamp
}

Table report_escalations {
  id int [pk, increment]
  report_id bigint [not null]
  actor_type varchar(50) [not null]
  actor_id int
  reason varchar(255) [not null]
  description text
  status varchar(50) [not null]
  created_at timestamp
}

Table notifications {
  id int [pk, increment]
  recipient_type varchar(50) [not null]
  recipient_id int [not null]
  report_id bigint
  type varchar(100) [not null]
  is_read boolean [not null, default: false]
  created_at timestamp
}

Table report_upvotes {
  id int [pk, increment]
  report_id bigint [not null]
  user_id int [not null]
  created_at timestamp

  indexes {
    (report_id, user_id) [unique]
  }
}

Table report_comments {
  id int [pk, increment]
  report_id bigint [not null]
  author_type varchar(50) [not null]
  author_id int
  comment text [not null]
  created_at timestamp
}

Ref: user_settings.user_id - users.id

Ref: officers.agency_id > agencies.id

Ref: agency_categories.agency_id > agencies.id
Ref: agency_categories.category_id > categories.id

Ref: reports.user_id > users.id
Ref: reports.category_id > categories.id
Ref: reports.agency_id > agencies.id
Ref: reports.officer_id > officers.id

Ref: report_attachments.report_id > reports.id

Ref: report_assignments.report_id > reports.id
Ref: report_assignments.officer_id > officers.id

Ref: activity_history.report_id > reports.id

Ref: report_escalations.report_id > reports.id

Ref: notifications.report_id > reports.id

Ref: report_upvotes.report_id > reports.id
Ref: report_upvotes.user_id > users.id

Ref: report_comments.report_id > reports.id
```