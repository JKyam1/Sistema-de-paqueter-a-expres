class Paquete {
  final int id;
  final String idUnico;
  final String destinatario;
  final String direccion;
  final String? telefono;
  final String estado;

  Paquete({
    required this.id,
    required this.idUnico,
    required this.destinatario,
    required this.direccion,
    this.telefono,
    required this.estado,
  });

  // crear paquete desde JSON
  factory Paquete.fromJson(Map<String, dynamic> json) {
    return Paquete(
      id: json['id'],
      idUnico: json['id_unico'],
      destinatario: json['destinatario'],
      direccion: json['direccion'],
      telefono: json['telefono'],
      estado: json['estado'],
    );
  }

  // convertir paquete a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_unico': idUnico,
      'destinatario': destinatario,
      'direccion': direccion,
      'telefono': telefono,
      'estado': estado,
    };
  }
}