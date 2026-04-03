# Запуск проекта

```
rails db:create
```

```
rails db:migrate
```

```
rails db:seed
```
### Примечание:
loremflickr.com иногда выдает 500, поэтому seed может не сработать.
Чтобы seed прошел, нужно в seeds.rb закомментировать строки с 18 по 23:
```
  # file = URI.open(Faker::LoremFlickr.image(size: "300x300", search_terms: [ 'product' ]))
  # product.image.attach(
  #   io: file,
  #   filename: "#{product.name.parameterize}.jpg",
  #   content_type: 'image/jpeg'
  # )
``` 

```
rails s
```