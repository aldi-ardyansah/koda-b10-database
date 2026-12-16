# Koda Batch 10 - Weekly 9

Database project untuk aplikasi WargaReport menggunakan PostgreSQL.

## ERD Mermaid

```mermaid
erDiagram
    USERS {
        int id PK
        varchar name
        varchar email UK
        varchar password_hash
        varchar phone
        varchar profile_picture
        timestamp created_at
        timestamp updated_at
    }

    OFFICERS {
        int id PK
        int agency_id FK
        varchar name
        varchar email UK
        varchar password_hash
        varchar phone
        boolean is_active
        timestamp created_at
        timestamp updated_at
    }

    ADMINS {
        int id PK
        varchar name
        varchar email UK
        varchar password_hash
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
        int id PK
        int user_id FK
        int category_id FK
        int agency_id FK "Nullable"
        varchar title
        text description
        text address
        decimal latitude
        decimal longitude
        varchar tracking_code UK
        varchar status
        timestamp created_at
        timestamp updated_at
        timestamp deleted_at
    }

    REPORT_ATTACHMENTS {
        int id PK
        int report_id FK
        varchar file_name
        varchar file_path
        varchar file_type
        bigint file_size
        timestamp uploaded_at
    }

    REPORT_ASSIGNMENTS {
        int id PK
        int report_id FK
        int officer_id FK
        varchar assigned_by_type
        int assigned_by_id
        timestamp assigned_at
        timestamp ended_at
        text notes
    }

    ACTIVITY_HISTORY {
        int id PK
        int report_id FK
        varchar actor_type
        int actor_id
        varchar activity_type
        text old_value
        text new_value
        text description
        timestamp created_at
    }

    REPORT_ESCALATIONS {
        int id PK
        int report_id FK
        varchar actor_type
        int actor_id
        text reason
        text description
        varchar status
        timestamp created_at
    }

    NOTIFICATIONS {
        int id PK
        varchar recipient_type
        int recipient_id
        int report_id FK "Nullable"
        varchar type
        varchar title
        text message
        boolean is_read
        timestamp created_at
    }

    REPORT_VOTES {
        int id PK
        int report_id FK
        int user_id FK
        timestamp created_at
    }

    REPORT_COMMENTS {
        int id PK
        int report_id FK
        varchar author_type
        int author_id
        text comment
        timestamp created_at
    }

    USERS ||--o{ REPORTS : creates
    USERS ||--o{ REPORT_VOTES : gives
    USERS ||--o{ NOTIFICATIONS : receives

    OFFICERS }o--|| AGENCIES : belongs_to
    OFFICERS ||--o{ REPORT_ASSIGNMENTS : receives
    OFFICERS ||--o{ NOTIFICATIONS : receives

    ADMINS ||--o{ NOTIFICATIONS : receives

    AGENCIES ||--o{ REPORTS : handles
    AGENCIES ||--o{ AGENCY_CATEGORIES : has

    CATEGORIES ||--o{ REPORTS : categorizes
    CATEGORIES ||--o{ AGENCY_CATEGORIES : assigned_to

    REPORTS ||--o{ REPORT_ATTACHMENTS : contains
    REPORTS ||--o{ REPORT_ASSIGNMENTS : has
    REPORTS ||--o{ ACTIVITY_HISTORY : records
    REPORTS ||--o{ REPORT_ESCALATIONS : has
    REPORTS ||--o{ NOTIFICATIONS : relates_to
    REPORTS ||--o{ REPORT_VOTES : receives
    REPORTS ||--o{ REPORT_COMMENTS : contains
```

## ERD dbDiagram
```
Table users {
  id int [pk, increment]
  name varchar(255) [not null]
  email varchar(255) [not null, unique]
  password_hash varchar(255) [not null]
  phone varchar(20)
  profile_picture varchar(255)
  created_at timestamp
  updated_at timestamp
}

Table officers {
  id int [pk, increment]
  agency_id int [not null]
  name varchar(255) [not null]
  email varchar(255) [not null, unique]
  password_hash varchar(255) [not null]
  phone varchar(20)
  is_active boolean [not null, default: true]
  created_at timestamp
  updated_at timestamp
}

Table admins {
  id int [pk, increment]
  name varchar(255) [not null]
  email varchar(255) [not null, unique]
  password_hash varchar(255) [not null]
  created_at timestamp
  updated_at timestamp
}

Table agencies {
  id int [pk, increment]
  name varchar(255) [not null]
  description text
  email varchar(255)
  phone varchar(20)
  address text
  created_at timestamp
  updated_at timestamp
}

Table categories {
  id int [pk, increment]
  name varchar(255) [not null]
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
  id int [pk, increment]
  user_id int [not null]
  category_id int [not null]
  agency_id int
  title varchar(255) [not null]
  description text [not null]
  address text
  latitude decimal(10,8)
  longitude decimal(11,8)
  tracking_code varchar(100) [not null, unique]
  status varchar(50) [not null]
  created_at timestamp
  updated_at timestamp
  deleted_at timestamp
}

Table report_attachments {
  id int [pk, increment]
  report_id int [not null]
  file_name varchar(255) [not null]
  file_path varchar(500) [not null]
  file_type varchar(100)
  file_size bigint
  uploaded_at timestamp
}

Table report_assignments {
  id int [pk, increment]
  report_id int [not null]
  officer_id int [not null]
  assigned_by_type varchar(50) [not null]
  assigned_by_id int
  assigned_at timestamp
  ended_at timestamp
  notes text
}

Table activity_history {
  id int [pk, increment]
  report_id int [not null]
  actor_type varchar(50) [not null]
  actor_id int [not null]
  activity_type varchar(100) [not null]
  old_value text
  new_value text
  description text
  created_at timestamp
}

Table report_escalations {
  id int [pk, increment]
  report_id int [not null]
  actor_type varchar(50) [not null]
  actor_id int [not null]
  reason text [not null]
  description text
  status varchar(50) [not null]
  created_at timestamp
}

Table notifications {
  id int [pk, increment]
  recipient_type varchar(50) [not null]
  recipient_id int [not null]
  report_id int
  type varchar(100) [not null]
  title varchar(255) [not null]
  message text [not null]
  is_read boolean [not null, default: false]
  created_at timestamp
}

Table report_votes {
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
  author_type varchar(50) [not null]
  author_id int [not null]
  comment text [not null]
  created_at timestamp
}

Ref: officers.agency_id > agencies.id

Ref: agency_categories.agency_id > agencies.id
Ref: agency_categories.category_id > categories.id

Ref: reports.user_id > users.id
Ref: reports.category_id > categories.id
Ref: reports.agency_id > agencies.id

Ref: report_attachments.report_id > reports.id

Ref: report_assignments.report_id > reports.id
Ref: report_assignments.officer_id > officers.id

Ref: activity_history.report_id > reports.id

Ref: report_escalations.report_id > reports.id

Ref: notifications.report_id > reports.id

Ref: report_votes.report_id > reports.id
Ref: report_votes.user_id > users.id

Ref: report_comments.report_id > reports.id
```