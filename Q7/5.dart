int getValue(int? number) {
  return number ?? 0;
}
void main() {
  int? a;
  int? b = 5;

  print(getValue(a)); 
  print(getValue(b)); 
}