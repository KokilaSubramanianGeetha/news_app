
/// author model class to
/// map the authors as a list for the
/// given article
class AuthorModel{
  /// constructor for the author model
  AuthorModel({
    required this.name,
    this.socials
  });
  /// from Json model to read the data
  /// from json
  factory AuthorModel.fromJson(Map<String, dynamic> json)
  {


    /// convert the json file to
    /// author model
    return AuthorModel(
        name: json['name'],
        socials: json['socials']

    );
  }


  /// name of the author
  final String name;



  /// socials if any provided
  /// for the author
  final dynamic socials;

}