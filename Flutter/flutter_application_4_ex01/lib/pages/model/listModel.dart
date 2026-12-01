class Listmodel {
  final String cityName;
  final String nationName;
  final double tripPrice;
  final String caption;
  final String longInfoCaption;
  final List<String> suggestedAttractions;
  final String suggestedTime;
  final String photo;

  Listmodel({
    required this.cityName,
    required this.nationName,
    required this.tripPrice,
    required this.caption,
    required this.longInfoCaption,
    required this.suggestedAttractions,
    required this.suggestedTime,
    required this.photo,
  });
}
