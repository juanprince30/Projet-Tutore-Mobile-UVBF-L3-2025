class Reservation {
  final int id;
  final String statutReservation;
  final String dateReservation;
  final int quantiteReservation;
  final int userId;
  final int stockId;

  Reservation({
    required this.id,
    required this.statutReservation,
    required this.dateReservation,
    required this.quantiteReservation,
    required this.userId,
    required this.stockId,
  });

  factory Reservation.fromJson(Map<String, dynamic> json) {
    return Reservation(
      id: json['id'],
      statutReservation: json['statut_reservation'],
      dateReservation: json['date_reservation'],
      quantiteReservation: json['quantite_reservation'],
      userId: json['user_id'],
      stockId: json['stock_id'],
    );
  }
}