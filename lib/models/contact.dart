class Contact {
  final int? id;
  final String name;
  final String phone;
  final String? email;
  final String? note;
  final String? photo;
  final bool isFavorite;

  Contact({
    this.id,
    required this.name,
    required this.phone,
    this.email,
    this.note,
    this.photo,
    this.isFavorite = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'note': note,
      'photo': photo,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      email: map['email'],
      note: map['note'],
      photo: map['photo'],
      isFavorite: map['isFavorite'] == 1,
    );
  }

  Contact copyWith({
    int? id,
    String? name,
    String? phone,
    String? email,
    String? note,
    String? photo,
    bool? isFavorite,
  }) {
    return Contact(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      note: note ?? this.note,
      photo: photo ?? this.photo,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
