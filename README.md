# Koda Batch 10 - Weekly 9

Database project untuk aplikasi WargaReport menggunakan PostgreSQL.

## ERD Mermaid
```mermaid
erDiagram
    CREDENTIALS {
        int id PK
        varchar email UK
        text password
        enum role
        timestamp created_at
        timestamp updated_at
    }

    USERS {
        int id PK
        int credential_id FK, UK
        varchar name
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
        int credential_id FK, UK
        int agency_id FK
        varchar name
        varchar badge_number UK
        enum division
        boolean status
        timestamp created_at
        timestamp updated_at
    }

    ADMINS {
        int id PK
        int credential_id FK, UK
        varchar name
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
        int agency_id FK
        varchar name
        text description
        timestamp created_at
        timestamp updated_at
    }

    REPORTS {
        int id PK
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
        point coordinates
        boolean anonymous
        boolean notification_email
        boolean notification_sms
        enum status
        varchar priority
        int sla_hours
        timestamp due_at
        text rejection_reason
        timestamp created_at
        timestamp updated_at
    }

    REPORT_ATTACHMENTS {
        int id PK
        int report_id FK
        varchar file_name
        varchar file_type
        int file_size
        text file_data
        timestamp uploaded_at
    }

    ACTIVITY_HISTORY {
        int id PK
        int report_id FK
        int actor_id FK
        enum status_before
        enum status_after
        text note
        timestamp created_at
    }

    NOTIFICATIONS {
        int id PK
        int recipient_id FK
        int report_id FK
        varchar type
        boolean is_read
        timestamp created_at
    }

    REPORT_UPVOTES {
        int id PK
        int report_id FK
        int user_id FK
        timestamp created_at
    }

    REPORT_COMMENTS {
        int id PK
        int report_id FK
        int author_id FK
        text comment
        timestamp created_at
    }

    CREDENTIALS ||--o| USERS : authenticates
    CREDENTIALS ||--o| OFFICERS : authenticates
    CREDENTIALS ||--o| ADMINS : authenticates

    USERS ||--o| USER_SETTINGS : configures
    USERS ||--o{ REPORTS : submits
    USERS ||--o{ REPORT_UPVOTES : gives

    AGENCIES ||--o{ OFFICERS : employs
    AGENCIES ||--o{ CATEGORIES : manages
    AGENCIES ||--o{ REPORTS : handles

    CATEGORIES ||--o{ REPORTS : classifies
    OFFICERS ||--o{ REPORTS : handles

    REPORTS ||--o{ REPORT_ATTACHMENTS : contains
    REPORTS ||--o{ ACTIVITY_HISTORY : records
    REPORTS ||--o{ NOTIFICATIONS : generates
    REPORTS ||--o{ REPORT_UPVOTES : receives
    REPORTS ||--o{ REPORT_COMMENTS : contains

    CREDENTIALS ||--o{ ACTIVITY_HISTORY : performs
    CREDENTIALS ||--o{ NOTIFICATIONS : receives
    CREDENTIALS ||--o{ REPORT_COMMENTS : writes
```

## ERD dbDiagram
```dbml
Enum credential_role {
  citizen
  officer
  admin
}

Enum officer_division {
  lead
  member
}

Enum report_status {
  submitted
  received
  in_review
  assigned
  awaiting_your_info
  resolved
  closed
}

Table credentials {
  id int [pk, increment]
  email varchar(255) [not null, unique]
  password text [not null]
  role credential_role [not null]
  created_at timestamp
  updated_at timestamp
}

Table users {
  id int [pk, increment]
  credential_id int [not null, unique]
  name varchar(100) [not null]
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
  credential_id int [not null, unique]
  agency_id int [not null]
  name varchar(100) [not null]
  badge_number varchar(50) [unique]
  division officer_division [not null]
  status boolean [not null]
  created_at timestamp
  updated_at timestamp
}

Table admins {
  id int [pk, increment]
  credential_id int [not null, unique]
  name varchar(100) [not null]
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
  agency_id int [not null]
  name varchar(100) [not null]
  description text
  created_at timestamp
  updated_at timestamp
}

Table reports {
  id int [pk, increment]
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
  coordinates point
  anonymous boolean [not null, default: false]
  notification_email boolean [not null, default: false]
  notification_sms boolean [not null, default: false]
  status report_status [not null]
  priority varchar(50) [not null]
  sla_hours int
  due_at timestamp
  rejection_reason text
  created_at timestamp
  updated_at timestamp
}

Table report_attachments {
  id int [pk, increment]
  report_id int [not null]
  file_name varchar(255) [not null]
  file_type varchar(100) [not null]
  file_size int [not null]
  file_data text [not null]
  uploaded_at timestamp
}

Table activity_history {
  id int [pk, increment]
  report_id int [not null]
  actor_id int
  status_before report_status
  status_after report_status [not null]
  note text
  created_at timestamp
}

Table notifications {
  id int [pk, increment]
  recipient_id int [not null]
  report_id int
  type varchar(100) [not null]
  is_read boolean [not null, default: false]
  created_at timestamp
}

Table report_upvotes {
  id int [pk, increment]
  report_id int [not null]
  user_id int [not null]
  created_at timestamp

  indexes {
    (report_id, user_id) [unique]
  }
}

Table report_comments {
  id int [pk, increment]
  report_id int [not null]
  author_id int [not null]
  comment text [not null]
  created_at timestamp
}

Ref: users.credential_id - credentials.id
Ref: officers.credential_id - credentials.id
Ref: admins.credential_id - credentials.id

Ref: user_settings.user_id - users.id

Ref: officers.agency_id > agencies.id

Ref: categories.agency_id > agencies.id

Ref: reports.user_id > users.id
Ref: reports.category_id > categories.id
Ref: reports.agency_id > agencies.id
Ref: reports.officer_id > officers.id

Ref: report_attachments.report_id > reports.id

Ref: activity_history.report_id > reports.id
Ref: activity_history.actor_id > credentials.id

Ref: notifications.recipient_id > credentials.id
Ref: notifications.report_id > reports.id

Ref: report_upvotes.report_id > reports.id
Ref: report_upvotes.user_id > users.id

Ref: report_comments.report_id > reports.id
Ref: report_comments.author_id > credentials.id
```