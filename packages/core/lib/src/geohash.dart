/// Standard base32 geohash encoding for Firestore radius-search queries
/// (docs/05-firestore-schema.md — `geohash` field on events/communities).
class Geohash {
  const Geohash._();

  static const String _base32 = '0123456789bcdefghjkmnpqrstuvwxyz';

  /// Encodes [latitude]/[longitude] into a geohash string of [precision]
  /// characters. Precision 9 (~4.8m) is the default used for event pins.
  static String encode(double latitude, double longitude, {int precision = 9}) {
    var latRange = (-90.0, 90.0);
    var lonRange = (-180.0, 180.0);
    final buffer = StringBuffer();
    var isEven = true;
    var bit = 0;
    var ch = 0;

    while (buffer.length < precision) {
      if (isEven) {
        final mid = (lonRange.$1 + lonRange.$2) / 2;
        if (longitude > mid) {
          ch |= (1 << (4 - bit));
          lonRange = (mid, lonRange.$2);
        } else {
          lonRange = (lonRange.$1, mid);
        }
      } else {
        final mid = (latRange.$1 + latRange.$2) / 2;
        if (latitude > mid) {
          ch |= (1 << (4 - bit));
          latRange = (mid, latRange.$2);
        } else {
          latRange = (latRange.$1, mid);
        }
      }

      isEven = !isEven;
      if (bit < 4) {
        bit++;
      } else {
        buffer.write(_base32[ch]);
        bit = 0;
        ch = 0;
      }
    }

    return buffer.toString();
  }
}
