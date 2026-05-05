User

- email_address
- password_digest
- created_at
- updated_at

Course

- title
- description (rich text)
- price
- image (active storage)
- created_at
- updated_at

Enrollment

- user_id
- course_id
- created_at
- updated_at

Lesson

- course_id
- title
- content (rich text)
- completed
- created_at
- updated_at

rails g scaffold User email_address:string password_digest:string
rails g scaffold Course title:string price:decimal image:attachment
rails g scaffold Enrollment user:references course:references
rails g scaffold Lesson course:references title:string completed:boolean
