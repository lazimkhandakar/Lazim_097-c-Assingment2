enum Gender {
  male,
  female,
  others
}

void main() {
  var person = Gender.male;

  switch (person) {
    case Gender.male:
      print("Gender is Male");
      break;

    case Gender.female:
      print("Gender is Female");
      break;

    case Gender.others:
      print("Gender is Others");
      break;
  }
}