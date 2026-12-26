# Рецепти — Лабораториска вежба 2

Flutter апликација за прикажување на рецепти со користење на API од
[TheMealDB](https://www.themealdb.com/api.php).

## Функционалности

1. **Листа од категории** (почетен екран) — картички со слика, име и краток
   опис на секоја категорија, со пребарување по име.
   `categories.php`
2. **Јадења по категорија** — grid со слика и име на секое јадење, со
   пребарување во рамки на избраната категорија.
   `filter.php?c={category}` и `search.php?s={query}`
3. **Детален рецепт** — слика, име, состојки со количини, инструкции и
   YouTube линк (ако постои).
   `lookup.php?i={id}`
4. **Рандом рецепт на денот** — копче во AppBar на почетниот екран што отвора
   целосен рандом рецепт, со можност за вчитување на друг.
   `random.php`

## Структура на кодот

```
lib/
├── main.dart
├── models/
│   ├── category.dart
│   ├── meal.dart
│   └── meal_detail.dart
├── services/
│   └── api_service.dart
├── screens/
│   ├── categories_screen.dart
│   ├── meals_screen.dart
│   └── meal_detail_screen.dart
└── widgets/
    ├── app_network_image.dart
    ├── category_card.dart
    ├── ingredients_list.dart
    ├── meal_grid_item.dart
    ├── search_field.dart
    └── status_views.dart
```

## Стартување

```
flutter pub get
flutter run
```

## Screenshots

| Категории | Пребарување категории | Јадења по категорија |
| --- | --- | --- |
| ![Категории](screenshots/01_categories.jpg) | ![Пребарување категории](screenshots/02_category_search.jpg) | ![Јадења](screenshots/03_meals_grid.jpg) |

| Пребарување јадења | Детален рецепт | Инструкции |
| --- | --- | --- |
| ![Пребарување јадења](screenshots/04_meal_search.jpg) | ![Рецепт](screenshots/05_recipe_detail.jpg) | ![Инструкции](screenshots/06_recipe_instructions.jpg) |

| Рандом рецепт на денот |
| --- |
| ![Рандом рецепт](screenshots/07_random_recipe.jpg) |
