json.extract! course, :id, :title, :price, :image, :created_at, :updated_at
json.url course_url(course, format: :json)
json.image url_for(course.image)
