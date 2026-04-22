class ItemAndPriceData {
  final Map<String, Map<String, dynamic>> data;
  ItemAndPriceData(this.data);
  factory ItemAndPriceData.fromJson(Map<String, dynamic> json) {
    return ItemAndPriceData(
      Map<String, Map<String, dynamic>>.from(
        json.map((key, value) => MapEntry(
              key,
              Map<String, dynamic>.from(value),
            )),
      ),
    );
  }
}
