import 'package:scode_test_app/core/model/editor_choice_model.dart';
import 'package:scode_test_app/core/model/food_card_model.dart';
import 'package:scode_test_app/features/search/presentation/widgets/editor_choice_food_card.dart';

List<FoodCardModel> foodCardModelList = [
  FoodCardModel(
    foodName: "Avocado Toast",
    foodDescription:
        "Whole-grain toast topped with smashed avocado and a sprinkle of chili flakes.",
    foodImage:
        "https://images.unsplash.com/photo-1555939594-58d7cb561ad1?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=687",
    carbsAmount: "28g",
    proteinsAmount: "6g",
    kcalAmount: "250 kcal",
    fatsAmount: "12g",
    time: "08:00 AM",
  ),
  FoodCardModel(
    foodName: "Grilled Chicken Salad",
    foodDescription:
        "Fresh greens with grilled chicken, cherry tomatoes, and a light dressing.",
    foodImage:
        "https://images.unsplash.com/photo-1504674900247-0877df9cc836?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1470",
    carbsAmount: "10g",
    proteinsAmount: "35g",
    kcalAmount: "320 kcal",
    fatsAmount: "8g",
    time: "12:30 PM",
  ),
  FoodCardModel(
    foodName: "Berry Smoothie Bowl",
    foodDescription:
        "A blend of berries topped with granola, coconut flakes, and chia seeds.",
    foodImage:
        "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1470",
    carbsAmount: "42g",
    proteinsAmount: "7g",
    kcalAmount: "290 kcal",
    fatsAmount: "6g",
    time: "09:00 AM",
  ),
  FoodCardModel(
    foodName: "Omelette",
    foodDescription: "Fluffy omelette with spinach, mushrooms, and cheese.",
    foodImage:
        "https://plus.unsplash.com/premium_photo-1670601440146-3b33dfcd7e17?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1838",
    carbsAmount: "3g",
    proteinsAmount: "18g",
    kcalAmount: "210 kcal",
    fatsAmount: "14g",
    time: "07:30 AM",
  ),

  FoodCardModel(
    foodName: "Avocado Toast",
    foodDescription:
        "Whole-grain toast topped with smashed avocado and a sprinkle of chili flakes.",
    foodImage:
        "https://images.unsplash.com/photo-1555939594-58d7cb561ad1?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=687",
    carbsAmount: "28g",
    proteinsAmount: "6g",
    kcalAmount: "250 kcal",
    fatsAmount: "12g",
    time: "08:00 AM",
  ),
  FoodCardModel(
    foodName: "Grilled Chicken Salad",
    foodDescription:
        "Fresh greens with grilled chicken, cherry tomatoes, and a light dressing.",
    foodImage:
        "https://images.unsplash.com/photo-1504674900247-0877df9cc836?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1470",
    carbsAmount: "10g",
    proteinsAmount: "35g",
    kcalAmount: "320 kcal",
    fatsAmount: "8g",
    time: "12:30 PM",
  ),
  FoodCardModel(
    foodName: "Berry Smoothie Bowl",
    foodDescription:
        "A blend of berries topped with granola, coconut flakes, and chia seeds.",
    foodImage:
        "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1470",
    carbsAmount: "42g",
    proteinsAmount: "7g",
    kcalAmount: "290 kcal",
    fatsAmount: "6g",
    time: "09:00 AM",
  ),
  FoodCardModel(
    foodName: "Omelette",
    foodDescription: "Fluffy omelette with spinach, mushrooms, and cheese.",
    foodImage:
        "https://plus.unsplash.com/premium_photo-1670601440146-3b33dfcd7e17?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1838",
    carbsAmount: "3g",
    proteinsAmount: "18g",
    kcalAmount: "210 kcal",
    fatsAmount: "14g",
    time: "07:30 AM",
  ),
  FoodCardModel(
    foodName: "Avocado Toast",
    foodDescription:
        "Whole-grain toast topped with smashed avocado and a sprinkle of chili flakes.",
    foodImage:
        "https://images.unsplash.com/photo-1555939594-58d7cb561ad1?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=687",
    carbsAmount: "28g",
    proteinsAmount: "6g",
    kcalAmount: "250 kcal",
    fatsAmount: "12g",
    time: "08:00 AM",
  ),
  FoodCardModel(
    foodName: "Grilled Chicken Salad",
    foodDescription:
        "Fresh greens with grilled chicken, cherry tomatoes, and a light dressing.",
    foodImage:
        "https://images.unsplash.com/photo-1504674900247-0877df9cc836?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1470",
    carbsAmount: "10g",
    proteinsAmount: "35g",
    kcalAmount: "320 kcal",
    fatsAmount: "8g",
    time: "12:30 PM",
  ),
  FoodCardModel(
    foodName: "Berry Smoothie Bowl",
    foodDescription:
        "A blend of berries topped with granola, coconut flakes, and chia seeds.",
    foodImage:
        "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1470",
    carbsAmount: "42g",
    proteinsAmount: "7g",
    kcalAmount: "290 kcal",
    fatsAmount: "6g",
    time: "09:00 AM",
  ),
  FoodCardModel(
    foodName: "Omelette",
    foodDescription: "Fluffy omelette with spinach, mushrooms, and cheese.",
    foodImage:
        "https://plus.unsplash.com/premium_photo-1670601440146-3b33dfcd7e17?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1838",
    carbsAmount: "3g",
    proteinsAmount: "18g",
    kcalAmount: "210 kcal",
    fatsAmount: "14g",
    time: "07:30 AM",
  ),
];

List<EditorChoiceModel> editorChoiceList = [
  EditorChoiceModel(
    foodName: 'Margherita Pizza',
    foodImage:
        'https://plus.unsplash.com/premium_photo-1670601440146-3b33dfcd7e17?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1838',
    personName: 'Chef Marco Rossi',
    personImageUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2',
  ),
  EditorChoiceModel(
    foodName: 'Sushi Platter',
    foodImage:
        'https://images.unsplash.com/photo-1511690656952-34342bb7c2f2?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764',
    personName: 'Chef Aiko Tanaka',
    personImageUrl:
        'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e',
  ),
  EditorChoiceModel(
    foodName: 'Grilled Salmon',
    foodImage:
        'https://images.unsplash.com/photo-1484723091739-30a097e8f929?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=749',
    personName: 'Chef Liam Cooper',
    personImageUrl:
        'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde',
  ),
  EditorChoiceModel(
    foodName: 'Vegan Buddha Bowl',
    foodImage:
        'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1470',
    personName: 'Chef Maya Patel',
    personImageUrl:
        'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e',
  ),
  EditorChoiceModel(
    foodName: 'French Croissant',
    foodImage:
        'https://plus.unsplash.com/premium_photo-1673580742890-4af144293960?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764',
    personName: 'Chef Pierre Laurent',
    personImageUrl:
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb',
  ),
  EditorChoiceModel(
    foodName: 'Margherita Pizza',
    foodImage:
        'https://plus.unsplash.com/premium_photo-1670601440146-3b33dfcd7e17?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1838',
    personName: 'Chef Marco Rossi',
    personImageUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2',
  ),
  EditorChoiceModel(
    foodName: 'Sushi Platter',
    foodImage:
        'https://images.unsplash.com/photo-1511690656952-34342bb7c2f2?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764',
    personName: 'Chef Aiko Tanaka',
    personImageUrl:
        'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e',
  ),
  EditorChoiceModel(
    foodName: 'Grilled Salmon',
    foodImage:
        'https://images.unsplash.com/photo-1484723091739-30a097e8f929?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=749',
    personName: 'Chef Liam Cooper',
    personImageUrl:
        'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde',
  ),
  EditorChoiceModel(
    foodName: 'Vegan Buddha Bowl',
    foodImage:
        'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1470',
    personName: 'Chef Maya Patel',
    personImageUrl:
        'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e',
  ),
  EditorChoiceModel(
    foodName: 'French Croissant',
    foodImage:
        'https://plus.unsplash.com/premium_photo-1673580742890-4af144293960?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764',
    personName: 'Chef Pierre Laurent',
    personImageUrl:
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb',
  ),
  EditorChoiceModel(
    foodName: 'Margherita Pizza',
    foodImage:
        'https://plus.unsplash.com/premium_photo-1670601440146-3b33dfcd7e17?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1838',
    personName: 'Chef Marco Rossi',
    personImageUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2',
  ),
  EditorChoiceModel(
    foodName: 'Sushi Platter',
    foodImage:
        'https://images.unsplash.com/photo-1511690656952-34342bb7c2f2?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764',
    personName: 'Chef Aiko Tanaka',
    personImageUrl:
        'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e',
  ),
  EditorChoiceModel(
    foodName: 'Grilled Salmon',
    foodImage:
        'https://images.unsplash.com/photo-1484723091739-30a097e8f929?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=749',
    personName: 'Chef Liam Cooper',
    personImageUrl:
        'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde',
  ),
  EditorChoiceModel(
    foodName: 'Vegan Buddha Bowl',
    foodImage:
        'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1470',
    personName: 'Chef Maya Patel',
    personImageUrl:
        'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e',
  ),
  EditorChoiceModel(
    foodName: 'French Croissant',
    foodImage:
        'https://plus.unsplash.com/premium_photo-1673580742890-4af144293960?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764',
    personName: 'Chef Pierre Laurent',
    personImageUrl:
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb',
  ),
];
