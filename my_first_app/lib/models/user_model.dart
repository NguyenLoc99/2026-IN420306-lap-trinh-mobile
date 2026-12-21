class UserModel {
  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.age,
  });

  final String id;
  final String name;
  final String email;
  final int age;

  /// Chuyển đối tượng thành Map để ghi vào SQLite.
  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'email': email,
    'age': age,
  };

  /// Tạo đối tượng từ Map đọc ra từ SQLite hoặc từ JSON.
  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'] as String,
    name: json['name'] as String,
    email: json['email'] as String,
    age: json['age'] as int,
  );
}
