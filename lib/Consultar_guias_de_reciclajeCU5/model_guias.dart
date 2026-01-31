import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Guia {
  final String id;
  final String titulo;
  final String descripcion;
  final String categoria;
  final String subcategoria;
  final String imagenUrl;
  final List<String> pasos;

  Guia({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.categoria,
    required this.subcategoria,
    required this.imagenUrl,
    required this.pasos,
  });

  factory Guia.fromMap(Map<String, dynamic> map) {
    return Guia(
      id: map['id'],
      titulo: map['titulo'] ?? '',
      descripcion: map['descripcion'] ?? '',
      categoria: map['categoria'] ?? '',
      subcategoria: map['subcategoria'] ?? '',
      imagenUrl: map['imagenUrl'] ?? '',
      pasos: List<String>.from(map['pasos'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'descripcion': descripcion,
      'categoria': categoria,
      'subcategoria': subcategoria,
      'imagenUrl': imagenUrl,
      'pasos': pasos,
    };
  }
}

class GuiaRepository {
  // Obtener la instancia de Firestore
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static Future<List<Guia>> getGuias() async {
    try {
      // obtener coleccion guias
      QuerySnapshot querySnapshot = await _db.collection('guias').get();

      // mapear
      return querySnapshot.docs.map((doc) {
        // Combinamos el ID del documento con los datos por si no vienen dentro del Map
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        
        // Si en Firestore el campo 'id' no existe, usamos el doc.id de Firebase
        if (data['id'] == null) {
          data['id'] = doc.id;
        }

        return Guia.fromMap(data);
      }).toList();
      
    } catch (e) {
      print('Error cargando guías desde Firebase: $e');
      return []; 
    }
  }
}

// Carga inicial de las guías
Future<List<Guia>> guiasDisponibles = GuiaRepository.getGuias();